"""
Skrip Evaluasi Otomatis Text-to-SQL (EX, VSR, Latensi) & Uji Signifikansi McNemar
Penelitian: Analisis Kinerja dan Pola Kesalahan LLM Lokal pada Text-to-SQL Berbahasa Indonesia
Basis Data: db_audit_pengadaan (MySQL / MariaDB)
Model: qwen2.5-coder:7b, qwen2.5:7b, llama3.1:8b (via Ollama)
Strategi Prompting: P1 (Zero-shot), P2 (Few-shot), P3 (Chain-of-Thought), P4 (Self-correction)
"""

import os
import re
import time
import requests
import pandas as pd
import numpy as np
import mysql.connector
from scipy.stats import chi2

OLLAMA_URL = "http://localhost:11434/api/generate"
DB_CONFIG = {
    "host": "127.0.0.1",
    "user": "readonly_user",
    "password": "readonly_pass",
    "database": "db_audit_pengadaan",
    "connection_timeout": 10,
}

MODELS = ["qwen2.5-coder:7b", "qwen2.5:7b", "llama3.1:8b"]
STRATEGIES = ["P1", "P2", "P3", "P4"]

FEW_SHOT_EXAMPLES = """Contoh 1:
Pertanyaan: Tampilkan semua vendor yang berada di kota Bandung.
SQL: SELECT id_vendor, nama_vendor, kota FROM vendor WHERE kota = 'Bandung' ORDER BY id_vendor ASC;

Contoh 2:
Pertanyaan: Hitung jumlah paket tender berdasarkan status tendernya.
SQL: SELECT status_tender, COUNT(*) AS jumlah_paket FROM paket_tender GROUP BY status_tender ORDER BY jumlah_paket DESC;

Contoh 3:
Pertanyaan: Tampilkan nama unit kerja dan total nilai HPS seluruh paket tendernya.
SQL: SELECT uk.nama_unit, SUM(pt.total_hps) AS total_hps FROM unit_kerja uk INNER JOIN paket_tender pt ON uk.id_unit = pt.id_unit GROUP BY uk.id_unit, uk.nama_unit ORDER BY total_hps DESC;

Contoh 4:
Pertanyaan: Tampilkan vendor yang memiliki nilai penawaran di atas rata-rata seluruh penawaran.
SQL: SELECT DISTINCT v.id_vendor, v.nama_vendor FROM vendor v INNER JOIN penawaran_vendor pv ON v.id_vendor = pv.id_vendor WHERE pv.total_harga_penawaran > (SELECT AVG(total_harga_penawaran) FROM penawaran_vendor) ORDER BY v.id_vendor ASC;
"""


def build_prompt(strategy: str, schema_sql: str, question: str) -> str:
    base = (
        "Anda adalah asisten basis data MySQL.\n"
        "Berdasarkan skema berikut, tulis SATU query SELECT yang menjawab pertanyaan.\n"
        "Keluarkan hanya query SQL.\n\n"
        f"Skema:\n{schema_sql}\n\n"
    )
    if strategy == "P1":
        return f"{base}Pertanyaan: {question}\nSQL:"
    elif strategy in ("P2", "P4"):
        return f"{base}{FEW_SHOT_EXAMPLES}\nPertanyaan: {question}\nSQL:"
    elif strategy == "P3":
        return (
            f"{base}{FEW_SHOT_EXAMPLES}\n"
            "Lakukan penalaran singkat 3 langkah (identifikasi tabel & kunci JOIN, "
            "tentukan filter/agregasi/pengurutan, lalu tulis SATU query SELECT setelah label SQL:).\n"
            f"Pertanyaan: {question}\nPenalaran dan SQL:"
        )
    raise ValueError(f"Strategi tidak dikenal: {strategy}")


def extract_sql(raw_output: str) -> str:
    text = raw_output.strip()
    if "SQL:" in text:
        text = text.split("SQL:")[-1].strip()
    code_match = re.search(r"```(?:sql)?\s*(.*?)```", text, flags=re.DOTALL | re.IGNORECASE)
    if code_match:
        text = code_match.group(1).strip()
    return text


def call_ollama(model: str, prompt: str) -> tuple[str, float]:
    payload = {
        "model": model,
        "prompt": prompt,
        "stream": False,
        "options": {"temperature": 0},
    }
    t0 = time.perf_counter()
    resp = requests.post(OLLAMA_URL, json=payload, timeout=120)
    resp.raise_for_status()
    latency = time.perf_counter() - t0
    raw = resp.json().get("response", "")
    return extract_sql(raw), latency


def is_safe_select(sql: str) -> bool:
    cleaned = re.sub(r"^--.*$", "", sql, flags=re.MULTILINE).strip().upper()
    return cleaned.startswith("SELECT") or cleaned.startswith("WITH")


def execute_query(conn, sql: str):
    if not is_safe_select(sql):
        return False, None, "Query bukan perintah SELECT/WITH."
    cursor = conn.cursor()
    try:
        cursor.execute(sql)
        rows = cursor.fetchall()
        return True, rows, None
    except mysql.connector.Error as err:
        return False, None, str(err)
    finally:
        cursor.close()


def compare_results(rows_model, rows_gold, sql_gold: str) -> bool:
    if rows_model is None or rows_gold is None:
        return False
    norm_model = [tuple(str(v) for v in r) for r in rows_model]
    norm_gold = [tuple(str(v) for v in r) for r in rows_gold]
    if "ORDER BY" in sql_gold.upper():
        return norm_model == norm_gold
    return sorted(norm_model) == sorted(norm_gold)


def mcnemar_test(df_results: pd.DataFrame, model: str, s1: str, s2: str) -> dict:
    sub1 = df_results[(df_results["model"] == model) & (df_results["strategi"] == s1)].set_index("id")["benar"]
    sub2 = df_results[(df_results["model"] == model) & (df_results["strategi"] == s2)].set_index("id")["benar"]
    b = int(((sub1 == 1) & (sub2 == 0)).sum())
    c = int(((sub1 == 0) & (sub2 == 1)).sum())
    diff_pp = (sub2.mean() - sub1.mean()) * 100
    if (b + c) > 0:
        chi2_stat = (max(0, abs(b - c) - 1) ** 2) / (b + c)
        p_val = float(1 - chi2.cdf(chi2_stat, df=1))
    else:
        chi2_stat, p_val = 0.0, 1.0
    return {"model": model, "pair": f"{s1} vs {s2}", "b": b, "c": c, "diff_pp": round(diff_pp, 2), "chi2": round(chi2_stat, 2), "p_value": round(p_val, 4)}


def analyze_from_failed_csv(failed_csv_path: str, total_questions: int = 150):
    """Rekapitulasi EX, VSR, Uji McNemar, dan Distribusi Kesalahan dari berkas kasus gagal."""
    df_fail = pd.read_csv(failed_csv_path)
    all_ids = set(range(1, total_questions + 1))

    print("=== REKAPITULASI EXECUTION ACCURACY (EX) & VALID SQL RATE (VSR) ===")
    records = []
    for m in MODELS:
        for s in STRATEGIES:
            sub = df_fail[(df_fail["model"] == m) & (df_fail["strategi"] == s)]
            ex = (total_questions - len(sub)) / total_questions * 100
            vsr = (total_questions - (sub["valid_sql"] == 0).sum()) / total_questions * 100
            records.append({"Model": m, "Strategi": s, "EX (%)": round(ex, 2), "VSR (%)": round(vsr, 2)})
    print(pd.DataFrame(records).to_string(index=False))

    print("\n=== UJI MCNEMAR ANTARSTRATEGI (alpha = 0.05) ===")
    for m in MODELS:
        passed = {s: all_ids - set(df_fail[(df_fail["model"] == m) & (df_fail["strategi"] == s)]["id"]) for s in STRATEGIES}
        for s1, s2 in [("P1", "P2"), ("P1", "P3"), ("P1", "P4"), ("P2", "P3"), ("P2", "P4"), ("P3", "P4")]:
            b = len(passed[s1] - passed[s2])
            c = len(passed[s2] - passed[s1])
            diff_pp = (len(passed[s2]) - len(passed[s1])) / total_questions * 100
            chi2_stat = (max(0, abs(b - c) - 1) ** 2) / (b + c) if (b + c) > 0 else 0.0
            p_val = float(1 - chi2.cdf(chi2_stat, df=1)) if (b + c) > 0 else 1.0
            print(f"{m:18s} | {s1} vs {s2}: diff={diff_pp:+6.2f} pp | chi2={chi2_stat:6.2f} | p={p_val:.4f}")

    if "kategori_kesalahan" in df_fail.columns:
        print("\n=== DISTRIBUSI KATEGORI KESALAHAN (K1-K7) ===")
        vc = df_fail["kategori_kesalahan"].value_counts()
        for kat, cnt in vc.items():
            print(f"{kat:35s}: {cnt:4d} ({cnt / len(df_fail) * 100:5.2f}%)")


if __name__ == "__main__":
    if os.path.exists("daftar_kasus_gagal_baru_1121.csv"):
        analyze_from_failed_csv("daftar_kasus_gagal_baru_1121.csv")
