# Struktur Proyek di VS Code

Buka folder utama FP-RSBP26, atau berkas FP-RSBP26.code-workspace di dalamnya. Struktur ini menambahkan kode dan contoh pada dokumen rancangan yang sudah ada di root repo.

```text
FP-RSBP26/
├── README.md
├── FP-RSBP26.code-workspace
├── .vscode/
├── pembagian-tugas.md
├── model-data.md
├── aturan-dan-cq.md
├── kontrak-modul.md
├── docs/
│   ├── README.md
│   ├── struktur-proyek.md
│   ├── petunjuk-pengerjaan.md
│   └── mulai-aturan.md
├── data/
│   ├── raw/
│   ├── kb-nyata.json
│   └── kb-nyata.template.json
├── examples/
│   ├── kb-simulasi.json
│   ├── contoh-satu-destinasi.json
│   ├── permintaan.json
│   ├── hasil-diharapkan.json
│   └── kasus-uji.json
├── kb/
│   ├── facts.pl
│   ├── facts_simulate.pl
│   ├── rules.pl
│   ├── perhitungan.pl
│   ├── mesin.pl
│   └── muat_kb.pl
├── src/
│   ├── main.py
│   ├── data_loader.py
│   ├── planner.py
│   └── prolog_bridge.py
├── scripts/
│   ├── convert_facts.py
│   └── collect_travel_times.py
├── tests/
│   ├── test_project.py
│   ├── test_rules.pl
│   └── fixtures/
│       └── permintaan_simulasi.json
├── contoh-query.pl
├── requirements.txt
└── output/
```

Setiap folder kerja memiliki README yang menjelaskan cara mengisinya. Panduan lengkap berada di docs/petunjuk-pengerjaan.md.

## Tanggung jawab

| Anggota | Bagian utama |
|---|---|
| Hazza | kb/rules.pl, kb/perhitungan.pl, kb/mesin.pl, pengujian, fixture, dan spesifikasi penalaran |
| Faqih | data/kb-nyata.json, sumber, model, serta pemeriksaan konversi fakta |
| Azhar | src/, pengambilan matriks perjalanan, dan integrasi terminal |

data/kb-nyata.json menjadi sumber pengumpulan data nyata. kb/facts.pl dihasilkan dari JSON menggunakan konversi; jangan mengubah dua salinan fakta secara manual. facts.pl saat ini kosong untuk pekerjaan Faqih. Fakta simulasi Hazza tersimpan terpisah di kb/facts_simulate.pl dan digunakan tes serta contoh query.

## Status implementasi

Starter sudah dapat membaca format dasar, membentuk kandidat urutan, menampilkan contoh hasil, dan mengonversi fakta. Mesin penalaran Prolog tersedia dengan pengujian menggunakan kb/facts_simulate.pl dan permintaan pada tests/fixtures. Bridge Python–Prolog dan pengambilan OSRM masih berupa kerangka. kb/muat_kb.pl memuat dataset aplikasi, sedangkan contoh-query.pl memakai fixture simulasi. Menampilkan hasil-diharapkan.json bukan demonstrasi inferensi.
