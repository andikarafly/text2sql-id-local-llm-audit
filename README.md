# Analisis Kinerja dan Pola Kesalahan LLM Lokal pada Text-to-SQL Berbahasa Indonesia

Repositori ini berisi skema basis data, dataset uji, skrip evaluasi, serta hasil klasifikasi kesalahan untuk makalah penelitian evaluasi LLM lokal (`qwen2.5-coder:7b`, `qwen2.5:7b`, dan `llama3.1:8b`) melalui Ollama pada basis data `db_audit_pengadaan` (MySQL/MariaDB).

## Struktur Berkas
- `db_audit_pengadaan.sql` — Skema 9 tabel utama, 5 view, dan data sintetis pengadaan.
- `dataset_150_pertanyaan.csv` — 150 pasangan pertanyaan berbahasa Indonesia (Formal, Informal, Ambigu) dan query SQL acuan pada 3 tingkat kesulitan (Mudah, Sedang, Sulit).
- `label_ollama.py` — Skrip pelabelan kesalahan otomatis dua penilai independen dan adjudikasi berbasis rubrik K1–K7.
- `daftar_kasus_gagal_baru_1121.csv` — Hasil lengkap 1.121 kasus gagal beserta kategori kesalahan, nilai kesepakatan antarpenilai ($\kappa = 0,479$), dan hasil adjudikasi.
