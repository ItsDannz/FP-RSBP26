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
│   └── rules.pl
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
│   └── test_rules.pl
├── requirements.txt
└── output/
```

Setiap folder kerja memiliki README yang menjelaskan cara mengisinya. Panduan lengkap berada di docs/petunjuk-pengerjaan.md.

## Tanggung jawab

| Anggota | Bagian utama |
|---|---|
| Hazza | kb/rules.pl, tests/test_rules.pl, dan spesifikasi penalaran |
| Faqih | data/kb-nyata.json, sumber, model, serta pemeriksaan konversi fakta |
| Azhar | src/, pengambilan matriks perjalanan, dan integrasi terminal |

data/kb-nyata.json menjadi sumber pengumpulan data nyata. kb/facts.pl dihasilkan dari JSON menggunakan konversi; jangan mengubah dua salinan fakta secara manual. Isi awal facts.pl berasal dari simulasi untuk membantu Hazza mulai bekerja, dan dapat dihasilkan ulang dari data nyata setelah siap.

## Status implementasi

Starter sudah dapat membaca format dasar, membentuk kandidat urutan, menampilkan contoh hasil, dan mengonversi fakta. Mesin penalaran, bridge Python–Prolog, dan pengambilan OSRM masih berupa kerangka dengan pesan belum diimplementasikan. Menampilkan hasil-diharapkan.json bukan demonstrasi inferensi.
