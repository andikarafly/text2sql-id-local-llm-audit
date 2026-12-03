# -*- coding: utf-8 -*-
"""Pelabelan Otomatis Taksonomi Kesalahan Text-to-SQL via Ollama Lokal.

Menjalankan Penilai 1 (bottom-up), Penilai 2 (top-down), perhitungan Cohen's kappa,
dan Adjudikasi kasus tidak sepakat secara otomatis pada seluruh 1.121 kasus gagal,
serta menyimpan hasil langsung ke format yang kompatibel dengan alat_label.py
dan analisis_lanjutan.py.

Contoh penggunaan di PowerShell:
  1. Uji coba cepat 5 baris pertama:
     python label_ollama.py --input daftar_kasus_gagal_baru_1121.csv --model qwen2.5-coder:7b --batas 5

  2. Jalankan seluruh tahapan (P1 -> P2 -> Kappa -> Adjudikasi) sampai tuntas:
     python label_ollama.py --input daftar_kasus_gagal_baru_1121.csv --model qwen2.5-coder:7b

  3. Pakai model berbeda antarpenilai (opsional):
     python label_ollama.py --input daftar_kasus_gagal_baru_1121.csv --model-p1 qwen2.5-coder:7b --model-p2 qwen2.5:7b --model-adj qwen2.5-coder:7b
"""

import argparse
import csv
import json
import os
import re
import sys
import time
import urllib.error
import urllib.request
import pandas as pd

NAMA_KATEGORI = {
    "K1": "Salah tabel/kolom",
    "K2": "Salah JOIN",
    "K3": "Salah agregasi",
    "K4": "Salah istilah bahasa Indonesia",
    "K5": "Salah kondisi filter",
    "K6": "Format/urutan/kolom keluaran",
    "K7": "Lainnya",
}

VALID_KODE = set(NAMA_KATEGORI.keys())
VALID_YAKIN = {"T", "S", "R"}

SKEMA_DB = """1. unit_kerja (id_unit PK, kode_unit, nama_unit, nama_kepala, pagu_tahunan)
2. vendor (id_vendor PK, npwp, nama_vendor, kota, alamat_kantor, telepon, nama_bank, nomor_rekening, status_blacklist)
3. pengurus_vendor (id_pengurus PK, id_vendor FK -> vendor.id_vendor, nik_ktp, nama_lengkap, jabatan, persentase_saham)
4. katalog_barang (id_barang PK, kode_barang, nama_barang, kategori, satuan, harga_acuan_standar)
5. paket_tender (id_paket PK, id_unit FK -> unit_kerja.id_unit, kode_tender, nama_paket, metode_pengadaan, total_hps, tanggal_buka, tanggal_tutup, status_tender)
6. item_paket_tender (id_item_paket PK, id_paket FK -> paket_tender.id_paket, id_barang FK -> katalog_barang.id_barang, kuantitas, harga_satuan_hps, spesifikasi_teknis)
7. penawaran_vendor (id_penawaran PK, id_paket FK -> paket_tender.id_paket, id_vendor FK -> vendor.id_vendor, waktu_submit, total_harga_penawaran, skor_teknis, skor_harga, status_evaluasi, is_pemenang)
8. detail_penawaran_item (id_detail_penawaran PK, id_penawaran FK -> penawaran_vendor.id_penawaran, id_paket FK -> paket_tender.id_paket, id_item_paket FK -> item_paket_tender.id_item_paket, harga_penawaran_satuan)
9. temuan_audit (id_temuan PK, id_paket FK -> paket_tender.id_paket, id_vendor_terlapor FK -> vendor.id_vendor, kode_red_flag, tingkat_risiko, uraian_temuan, tanggal_temuan, status_tindak_lanjut, dicatat_oleh)"""

PROMPT_UMUM = f"""Anda adalah penilai kesalahan untuk penelitian Text-to-SQL berbahasa Indonesia.
Tugas: tentukan SATU kategori penyebab utama mengapa `SQL_MODEL` tidak menghasilkan hasil yang sama dengan `SQL_ACUAN`.
Server basis data: MariaDB. Basis data sintetis `db_audit_pengadaan` (9 tabel).

Skema basis data:
{SKEMA_DB}

Seluruh kasus yang diberikan SUDAH dipastikan gagal oleh skrip penilai (hasil eksekusi berbeda atau query galat). Jangan menilai ulang apakah kasus benar atau salah; tugas Anda hanya mengklasifikasikan PENYEBAB UTAMA.

Daftar Kategori (gunakan kode persis K1..K7):
- K1 (Salah tabel/kolom): Query merujuk tabel/kolom yang tidak ada di skema (mis. galat 1054/1146), atau memakai kolom yang ada tetapi bukan yang tepat untuk kebutuhan pertanyaan (kolom diambil dari tabel salah atau kolom turunan salah dipilih, mis. total_hps vs total_harga_penawaran).
- K2 (Salah JOIN): Tabel sudah tepat, tetapi relasinya keliru/tidak lengkap: kondisi ON salah/hilang, tabel perantara hilang, jenis join salah (INNER vs LEFT) yang mengubah himpunan baris, join berlebih yang menggandakan baris, anti-join diwujudkan keliru, atau galat 1052/1066.
- K3 (Salah agregasi): Fungsi agregat atau pengelompokan tidak sesuai maksud: COUNT vs COUNT DISTINCT, SUM vs AVG, GROUP BY salah/hilang/kurang kolom, rumus rasio/persentase/perkalian kuantitas salah, agregat di WHERE, atau galat 1111/1247.
- K4 (Salah istilah bahasa Indonesia): Model keliru menafsirkan KATA/FRASA dalam pertanyaan (singkatan seperti 'yg'/'brp', bahasa tidak baku, istilah domain pengadaan, atau frasa samar/ambigu seperti 'berlokasi di Jawa Timur' -> kota='Jawa Timur', 'terbaru', 'paling dominan', 'tokoh pengendali utama') sehingga dipetakan ke kolom/nilai/operasi yang salah.
- K5 (Salah kondisi filter): Pemilihan baris keliru: WHERE/HAVING (non-agregat) salah, operator salah (> vs >=), nilai literal/konversi satuan salah (mis. 15 miliar -> 1500000000), rentang tanggal tanpa ABS, LIMIT/top-N salah (LIMIT 1 vs 5), kondisi filter hilang atau berlebih.
- K6 (Format/urutan/kolom keluaran): Logika query pada dasarnya setara dengan acuan, tetapi hasil dinilai berbeda karena BENTUK keluaran: urutan baris (acuan memuat ORDER BY dengan tie-break), kolom berlebih/kurang/urutan berbeda (mis. SELECT *), atau teks non-SQL ikut terbawa (label 'SQL:', penjelasan, markdown) sehingga galat sintaks.
- K7 (Lainnya): Tidak dapat dimasukkan ke K1-K6: keterbatasan dialek MariaDB (galat 1235 LIMIT dalam subquery IN), galat fungsi (1582), atau SQL rusak berat/acuan janggal. Gunakan SEDIKIT dan jelaskan.

Aturan Keputusan Wajib:
1. Satu label per kasus: pilih penyebab UTAMA (akar), bukan semua kesalahan.
2. Uji K6 lebih dulu: "Jika urutan baris, kolom, atau teks tambahan diperbaiki, apakah SQL_MODEL menghasilkan himpunan data yang sama dengan acuan?" Bila YA -> K6. Bila ada perbedaan logika sedikit pun (filter, join, agregat) -> bukan K6.
3. Urutan prioritas bila beberapa penyebab bersamaan (pilih yang paling awal): K4 > K1 > K2 > K3 > K5 > K7.
4. Syarat K4 (ketat): K4 hanya boleh dipilih bila Anda dapat MENGUTIP kata/frasa spesifik dari `pertanyaan` yang ditafsirkan keliru dan terlihat di SQL_MODEL. Pada ragam `formal`, K4 hanya bila ada istilah domain yang dipetakan salah.
5. Petunjuk pesan galat:
   - 1054/1146 -> biasanya K1.
   - 1052/1066 -> biasanya K2.
   - 1111/1247 -> biasanya K3.
   - 1064 dengan teks non-SQL di awal/akhir -> K6; galat sintaks SQL rusak -> K7.
   - 1242 (subquery > 1 baris) -> K5 jika pembanding skalar, K3 jika seharusnya agregat.
   - 1235, 1582 -> K7.
6. Silent error (`valid_sql = 1`): bandingkan klausa berurutan: SELECT -> FROM/JOIN -> WHERE -> GROUP BY/HAVING -> ORDER BY/LIMIT. Perbedaan PERTAMA yang mengubah isi hasil menentukan kandidat kategori, lalu terapkan Aturan 3 dan 4.
7. Jangan bias berdasarkan tingkat atau ragam semata. Jika ragu antara dua kategori, pilih sesuai Aturan 3 dan beri keyakinan "R".

Format keluaran WAJIB berupa objek JSON valid dengan tepat 3 kunci:
{{"kode": "K1..K7", "keyakinan": "T|S|R", "alasan": "penjelasan singkat maks 25 kata; untuk K4 wajib mengutip frasa pertanyaan dengan tanda petik tunggal"}}"""

PROMPT_PERAN = {
    "p1": """Anda adalah **Penilai 1**. Metode kerja Anda (bottom-up):
1. Periksa `pesan_error` (bila ada) dan terapkan Aturan 5.
2. Bandingkan `SQL_MODEL` dengan `SQL_ACUAN` klausa demi klausa (Aturan 6) dan temukan perbedaan pertama yang mengubah hasil.
3. Baru setelah itu baca `pertanyaan` untuk memeriksa apakah perbedaan itu bersumber dari salah tafsir istilah (Aturan 4).
4. Terapkan Aturan 2 dan 3, lalu keluarkan objek JSON sesuai format.""",
    "p2": """Anda adalah **Penilai 2**. Metode kerja Anda (top-down):
1. Baca `pertanyaan` dan susun daftar kebutuhan: entitas/tabel, kolom keluaran, filter, agregasi, pengurutan, istilah khusus.
2. Periksa satu per satu apakah `SQL_MODEL` memenuhi tiap kebutuhan; catat kebutuhan yang tidak terpenuhi.
3. Gunakan `SQL_ACUAN` dan `pesan_error` sebagai pembanding/penguat, bukan titik awal.
4. Terapkan Aturan 2-4, lalu keluarkan objek JSON sesuai format.""",
    "adj": """Anda adalah **Adjudikator**. Anda menerima kasus beserta dua label dari Penilai 1 dan Penilai 2 (kode, keyakinan, alasan).
Tinjau SQL secara mandiri, uji setiap label terhadap definisi dan Aturan 1-7, lalu tetapkan SATU label akhir.
Jangan memilih label hanya karena keyakinan lebih tinggi atau dipilih lebih dulu; boleh memilih kode ketiga bila kedua label keliru.
Keluarkan objek JSON sesuai format; `alasan` harus menyebut secara ringkas mengapa label lain ditolak.""",
}


def rapi(val):
    if pd.isna(val):
        return ""
    return str(val).replace("\\n", "\n").strip()


def format_kasus(row, dengan_label=False):
    lines = [
        f"no: {row['no']}",
        f"tingkat: {row['tingkat']} | ragam: {row['ragam']} | valid_sql: {row['valid_sql']}",
        f"pesan_error: {rapi(row.get('pesan_error')) or '-'}",
        f"pertanyaan: {rapi(row['pertanyaan'])}",
        f"SQL_MODEL:\n{rapi(row['sql_model'])}",
        f"SQL_ACUAN:\n{rapi(row['sql_acuan'])}",
    ]
    if dengan_label:
        lines.append(
            f"label_penilai_1: {rapi(row.get('kode_p1'))} ({rapi(row.get('yakin_p1'))}) - {rapi(row.get('alasan_p1'))}"
        )
        lines.append(
            f"label_penilai_2: {rapi(row.get('kode_p2'))} ({rapi(row.get('yakin_p2'))}) - {rapi(row.get('alasan_p2'))}"
        )
    return "\n".join(lines)


def cek_ollama(host):
    url = f"{host.rstrip('/')}/api/tags"
    req = urllib.request.Request(url, method="GET")
    try:
        with urllib.request.urlopen(req, timeout=10) as resp:
            data = json.loads(resp.read().decode("utf-8"))
            models = [m.get("name", "") for m in data.get("models", [])]
            return True, models
    except Exception as exc:
        return False, str(exc)


def parse_respons_llm(raw_text):
    txt = (raw_text or "").strip()
    txt = re.sub(r"^```(?:json|csv)?\s*", "", txt, flags=re.IGNORECASE)
    txt = re.sub(r"\s*```$", "", txt).strip()

    kode, yakin, alasan = None, "S", ""

    # 1. Coba parse JSON langsung atau ekstrak blok {...}
    json_candidate = txt
    m_obj = re.search(r"\{[^{}]*\}", txt, flags=re.DOTALL)
    if m_obj:
        json_candidate = m_obj.group(0)
    try:
        obj = json.loads(json_candidate)
        if isinstance(obj, dict):
            kode = str(obj.get("kode", "")).strip().upper()
            yakin = str(obj.get("keyakinan", "S")).strip().upper()
            alasan = str(obj.get("alasan", "")).strip()
    except Exception:
        # 2. Fallback regex apabila JSON sedikit cacat
        m_k = re.search(r"\b(K[1-7])\b", txt.upper())
        if m_k:
            kode = m_k.group(1)
        m_y = re.search(r'"keyakinan"\s*:\s*"([TSR])"', txt.upper())
        if m_y:
            yakin = m_y.group(1)
        m_a = re.search(r'"alasan"\s*:\s*"(.*?)"\s*\}', txt, flags=re.DOTALL)
        if m_a:
            alasan = m_a.group(1).strip()
        else:
            alasan = re.sub(r"\s+", " ", txt)[:140]

    # Normalisasi kode (ambil K1..K7 bila model menulis 'K1 - Salah tabel/kolom')
    if kode:
        m_code = re.search(r"\b(K[1-7])\b", kode)
        kode = m_code.group(1) if m_code else kode

    if yakin not in VALID_YAKIN:
        if yakin.startswith("T"):
            yakin = "T"
        elif yakin.startswith("R"):
            yakin = "R"
        else:
            yakin = "S"

    alasan = alasan.replace('"', "'").replace("\n", " ").replace("\r", " ")
    alasan = re.sub(r"\s+", " ", alasan).strip()
    kata = alasan.split()
    if len(kata) > 25:
        alasan = " ".join(kata[:25])
    if not alasan:
        alasan = "Perbedaan logika/struktur query terhadap acuan"

    return kode, yakin, alasan


def panggil_ollama(host, model, system_prompt, user_prompt, temperature=0.0, num_ctx=4096, timeout=120, max_retry=3):
    url = f"{host.rstrip('/')}/api/chat"
    payload = {
        "model": model,
        "messages": [
            {"role": "system", "content": system_prompt},
            {"role": "user", "content": user_prompt},
        ],
        "format": "json",
        "stream": False,
        "options": {
            "temperature": temperature,
            "num_ctx": num_ctx,
            "num_predict": 180,
        },
    }
    body = json.dumps(payload).encode("utf-8")

    last_err = ""
    for attempt in range(1, max_retry + 1):
        try:
            req = urllib.request.Request(
                url,
                data=body,
                headers={"Content-Type": "application/json"},
                method="POST",
            )
            with urllib.request.urlopen(req, timeout=timeout) as resp:
                res = json.loads(resp.read().decode("utf-8"))
            content = res.get("message", {}).get("content", "")
            kode, yakin, alasan = parse_respons_llm(content)
            if kode in VALID_KODE:
                return kode, yakin, alasan
            last_err = f"Kode tidak valid ({kode}) dari output: {content[:80]}"
        except urllib.error.HTTPError as e:
            err_body = e.read().decode("utf-8", errors="ignore")
            # Jika versi Ollama lama belum mendukung format='json', coba ulang tanpa format='json'
            if e.code == 400 and "format" in payload:
                payload.pop("format", None)
                body = json.dumps(payload).encode("utf-8")
            last_err = f"HTTP {e.code}: {err_body[:100]}"
        except Exception as e:
            last_err = str(e)
        time.sleep(0.5 * attempt)

    return "K7", "R", f"Gagal parse keluaran model setelah {max_retry}x percobaan ({last_err[:60]})"


def baca_df(path):
    df = pd.read_csv(path, encoding="utf-8-sig")
    kolom_teks = [
        "kategori_penilai_1", "kode_p1", "yakin_p1", "alasan_p1",
        "kategori_penilai_2", "kode_p2", "yakin_p2", "alasan_p2",
        "kategori_kesalahan", "kode_adj", "yakin_adj", "alasan_adj",
    ]
    for c in kolom_teks:
        if c not in df.columns:
            df[c] = pd.Series(dtype="object")
        else:
            df[c] = df[c].astype("object")
    return df


def simpan_df(df, path):
    df.to_csv(path, index=False, encoding="utf-8-sig")


def ekspor_log_csv(df, peran, folder="log_ollama"):
    os.makedirs(folder, exist_ok=True)
    if peran == "p1":
        sub = df[df["kode_p1"].notna() & (df["kode_p1"].astype(str).str.strip() != "")]
        cols = ["no", "kode_p1", "yakin_p1", "alasan_p1"]
        out_path = os.path.join(folder, "hasil_p1_ollama.csv")
    elif peran == "p2":
        sub = df[df["kode_p2"].notna() & (df["kode_p2"].astype(str).str.strip() != "")]
        cols = ["no", "kode_p2", "yakin_p2", "alasan_p2"]
        out_path = os.path.join(folder, "hasil_p2_ollama.csv")
    else:
        sub = df[df["kode_adj"].notna() & (df["kode_adj"].astype(str).str.strip() != "")]
        cols = ["no", "kode_adj", "yakin_adj", "alasan_adj"]
        out_path = os.path.join(folder, "hasil_adj_ollama.csv")

    with open(out_path, "w", newline="", encoding="utf-8-sig") as f:
        w = csv.writer(f)
        w.writerow(["no", "kode", "keyakinan", "alasan"])
        for _, r in sub.iterrows():
            w.writerow([int(r["no"]), r[cols[1]], r[cols[2]], r[cols[3]]])


def jalankan_peran(df, path_csv, peran, model, args):
    assert peran in ("p1", "p2", "adj")
    sys_prompt = PROMPT_UMUM + "\n\n---\n\n" + PROMPT_PERAN[peran]

    if peran == "p1":
        kol_kat, kol_kode, kol_yakin, kol_alasan = "kategori_penilai_1", "kode_p1", "yakin_p1", "alasan_p1"
        judul = "TAHAP 1: PENILAI 1 (Bottom-Up: SQL -> Pertanyaan)"
    elif peran == "p2":
        kol_kat, kol_kode, kol_yakin, kol_alasan = "kategori_penilai_2", "kode_p2", "yakin_p2", "alasan_p2"
        judul = "TAHAP 2: PENILAI 2 (Top-Down: Pertanyaan -> SQL)"
    else:
        kol_kat, kol_kode, kol_yakin, kol_alasan = "kategori_kesalahan", "kode_adj", "yakin_adj", "alasan_adj"
        judul = "TAHAP 4: ADJUDIKASI (Khusus Kasus Tidak Sepakat)"

    # Tentukan baris kandidat
    if args.batas > 0:
        kandidat_idx = df.index[: args.batas].tolist()
    else:
        kandidat_idx = df.index.tolist()

    if peran == "adj":
        kandidat_idx = [i for i in kandidat_idx if int(df.at[i, "selisih"]) == 1]

    belum_idx = [
        i for i in kandidat_idx
        if pd.isna(df.at[i, kol_kat]) or str(df.at[i, kol_kat]).strip() == ""
    ]

    print(f"\n=================================================================")
    print(f"{judul}")
    print(f"Model: {model} | Total target: {len(kandidat_idx)} | Tersisa: {len(belum_idx)}")
    print(f"=================================================================")

    if not belum_idx:
        print("Semua baris pada tahap ini sudah terisi. Melanjutkan...")
        return df

    t0 = time.time()
    selesai_sesi = 0

    try:
        for idx in belum_idx:
            row = df.loc[idx]
            user_msg = format_kasus(row, dengan_label=(peran == "adj"))
            kode, yakin, alasan = panggil_ollama(
                host=args.host,
                model=model,
                system_prompt=sys_prompt,
                user_prompt=user_msg,
                temperature=args.temperature,
                num_ctx=args.num_ctx,
                timeout=args.timeout,
            )
            df.at[idx, kol_kat] = NAMA_KATEGORI[kode]
            df.at[idx, kol_kode] = kode
            df.at[idx, kol_yakin] = yakin
            df.at[idx, kol_alasan] = alasan

            selesai_sesi += 1
            elapsed = time.time() - t0
            avg_sec = elapsed / selesai_sesi
            sisa_baris = len(belum_idx) - selesai_sesi
            eta_min = (sisa_baris * avg_sec) / 60.0

            print(
                f"[{selesai_sesi:4d}/{len(belum_idx):4d}] no={int(row['no']):4d} -> {kode} ({yakin}) | "
                f"{avg_sec:.2f} dtk/kasus | sisa ~{eta_min:.1f} mnt"
            )

            if selesai_sesi % args.simpan_tiap == 0:
                simpan_df(df, path_csv)
                ekspor_log_csv(df, peran)

    except KeyboardInterrupt:
        print("\n[DIHENTIKAN PENGGUNA] Menyimpan progres terakhir ke CSV...")
        simpan_df(df, path_csv)
        ekspor_log_csv(df, peran)
        sys.exit(0)

    simpan_df(df, path_csv)
    ekspor_log_csv(df, peran)
    print(f"Selesai {judul} dalam {(time.time() - t0)/60.0:.2f} menit.")
    return df


def hitung_kappa_dan_sepakat(df, path_csv):
    print("\n=================================================================")
    print("TAHAP 3: REKONSILIASI & PERHITUNGAN COHEN'S KAPPA")
    print("=================================================================")
    valid = df.dropna(subset=["kategori_penilai_1", "kategori_penilai_2"])
    valid = valid[
        (valid["kategori_penilai_1"].astype(str).str.strip() != "")
        & (valid["kategori_penilai_2"].astype(str).str.strip() != "")
    ]
    if valid.empty:
        print("Label Penilai 1 dan Penilai 2 belum lengkap.")
        return df

    x = valid["kategori_penilai_1"].astype(str)
    y = valid["kategori_penilai_2"].astype(str)
    po = (x == y).mean()
    px = x.value_counts(normalize=True)
    py = y.value_counts(normalize=True)
    pe = sum(px.get(k, 0.0) * py.get(k, 0.0) for k in set(px.index) | set(py.index))
    k = (po - pe) / (1.0 - pe) if pe < 1.0 else float("nan")

    print(f"Jumlah kasus dinilai kedua penilai : n = {len(valid)}")
    print(f"Kesesuaian mentah (Po)            : {po * 100:.2f}%")
    print(f"Cohen's kappa                     : {k:.4f}")
    print("\nTabulasi Silang (Baris = Penilai 1, Kolom = Penilai 2):")
    print(pd.crosstab(x, y, margins=True).to_string())

    p1_ada = df["kategori_penilai_1"].notna() & (df["kategori_penilai_1"].astype(str).str.strip() != "")
    p2_ada = df["kategori_penilai_2"].notna() & (df["kategori_penilai_2"].astype(str).str.strip() != "")
    kedua_ada = p1_ada & p2_ada

    df["selisih"] = 0
    df.loc[kedua_ada & (df["kategori_penilai_1"] != df["kategori_penilai_2"]), "selisih"] = 1

    sepakat = kedua_ada & (df["selisih"] == 0)
    kosong_final = df["kategori_kesalahan"].isna() | (df["kategori_kesalahan"].astype(str).str.strip() == "")
    df.loc[sepakat & kosong_final, "kategori_kesalahan"] = df.loc[sepakat & kosong_final, "kategori_penilai_1"]

    simpan_df(df, path_csv)
    jml_sepakat = int(sepakat.sum())
    jml_selisih = int(df["selisih"].sum())
    print(f"\nKasus sepakat (otomatis mengisi kategori_kesalahan) : {jml_sepakat}")
    print(f"Kasus tidak sepakat (perlu adjudikasi)             : {jml_selisih}")
    return df


def ringkasan_akhir(df):
    terisi = df[df["kategori_kesalahan"].notna() & (df["kategori_kesalahan"].astype(str).str.strip() != "")]
    print("\n=================================================================")
    print(f"REKAPITULASI FINAL KATEGORI KESALAHAN (Terisi: {len(terisi)}/{len(df)})")
    print("=================================================================")
    if terisi.empty:
        return
    vc = terisi["kategori_kesalahan"].value_counts()
    for kode, nama in NAMA_KATEGORI.items():
        cnt = int(vc.get(nama, 0))
        pct = (cnt / len(terisi)) * 100.0
        print(f"  {kode} | {nama:<32} : {cnt:4d} ({pct:5.2f}%)")
    print(f"  Total                                  : {len(terisi):4d} (100.00%)")


def main():
    ap = argparse.ArgumentParser(description="Pelabelan otomatis taksonomi kesalahan Text-to-SQL via Ollama.")
    ap.add_argument("--input", default="daftar_kasus_gagal_baru_1121.csv", help="Path file CSV daftar kasus gagal")
    ap.add_argument("--host", default="http://localhost:11434", help="URL server Ollama lokal")
    ap.add_argument("--model", default="qwen2.5-coder:7b", help="Model default untuk semua peran")
    ap.add_argument("--model-p1", default="", help="Model khusus Penilai 1 (opsional)")
    ap.add_argument("--model-p2", default="", help="Model khusus Penilai 2 (opsional)")
    ap.add_argument("--model-adj", default="", help="Model khusus Adjudikator (opsional)")
    ap.add_argument(
        "--tahap",
        choices=["semua", "p1", "p2", "kappa", "adj"],
        default="semua",
        help="Tahap yang dijalankan (default: semua)",
    )
    ap.add_argument("--batas", type=int, default=0, help="Batasi N baris pertama (0 = seluruh 1.121 baris)")
    ap.add_argument("--simpan-tiap", type=int, default=10, help="Simpan checkpoint CSV setiap N kasus")
    ap.add_argument("--temperature", type=float, default=0.0, help="Suhu sampling Ollama (default: 0.0)")
    ap.add_argument("--num-ctx", type=int, default=4096, help="Ukuran jendela konteks Ollama (default: 4096)")
    ap.add_argument("--timeout", type=int, default=120, help="Timeout per panggilan dalam detik (default: 120)")
    args = ap.parse_args()

    if not os.path.exists(args.input):
        sys.exit(f"Berkas tidak ditemukan: {args.input}")

    m_p1 = args.model_p1.strip() or args.model
    m_p2 = args.model_p2.strip() or args.model
    m_adj = args.model_adj.strip() or args.model

    if args.tahap != "kappa":
        ok, info = cek_ollama(args.host)
        if not ok:
            sys.exit(
                f"Tidak dapat terhubung ke Ollama di {args.host} ({info}).\n"
                "Pastikan aplikasi Ollama sudah berjalan (atau jalankan 'ollama serve' di terminal lain)."
            )
        print(f"Terhubung ke Ollama ({args.host}). Model tersedia: {', '.join(info) or '(kosong)'}")
        for m in {m_p1, m_p2, m_adj}:
            if info and m not in info:
                print(f"PERINGATAN: Model '{m}' belum terlihat di daftar 'ollama list'. Pastikan nama model benar.")

    df = baca_df(args.input)

    if args.tahap in ("semua", "p1"):
        df = jalankan_peran(df, args.input, "p1", m_p1, args)

    if args.tahap in ("semua", "p2"):
        df = jalankan_peran(df, args.input, "p2", m_p2, args)

    if args.tahap in ("semua", "kappa", "adj"):
        df = hitung_kappa_dan_sepakat(df, args.input)

    if args.tahap in ("semua", "adj"):
        df = jalankan_peran(df, args.input, "adj", m_adj, args)
        ringkasan_akhir(df)


if __name__ == "__main__":
    main()
