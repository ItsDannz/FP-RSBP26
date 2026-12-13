# Struktur Proyek di VS Code

Buka folder utama FP-RSBP26, atau berkas FP-RSBP26.code-workspace di dalamnya. Struktur ini menambahkan kode dan contoh pada dokumen rancangan yang sudah ada di root repo.

```text
FP-RSBP26/
├── README.md
├── FP-RSBP26.code-workspace
├── .vscode/
├── .github/
│   └── workflows/
│       └── ci.yml
├── pembagian-tugas.md
├── model-data.md
├── aturan-dan-cq.md
├── kontrak-modul.md
├── docs/
│   ├── README.md
│   ├── struktur-proyek.md
│   ├── petunjuk-pengerjaan.md
│   ├── mulai-aturan.md
│   ├── mulai-integrasi.md
│   ├── verifikasi-data.md
│   ├── katalog-portal.md
│   ├── data-belum-lengkap.md
│   ├── uji-manual-cq.md
│   ├── laporan-proyek-2026-12-13.pdf
│   └── laporan-progres-2026-12-13.pdf
├── data/
│   ├── raw/
│   ├── verification/
│   │   ├── 2026-12-01.json
│   │   ├── facility-2026-12-03.json
│   │   ├── jamboree-2026-12-01.json
│   │   ├── kuliner-dan-fasilitas-2026-12-13.json
│   │   ├── pelengkapan-2026-12-01.json
│   │   ├── pemeriksaan-jadwal-2026-12-01.json
│   │   ├── portal-2026-12-01.json
│   │   ├── snapshot-2026-12-13.json
│   │   └── snapshot-reverifikasi-2026-12-13.json
│   ├── katalog-portal.json
│   ├── permintaan-portal.json
│   ├── kb-nyata.json
│   ├── kb-nyata.template.json
│   └── permintaan-nyata.json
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
│   ├── muat_kb.pl
│   ├── bridge_cli.pl
│   └── query_destinasi.pl
├── src/
│   ├── main.py
│   ├── presentation.py
│   ├── data_loader.py
│   ├── planner.py
│   └── prolog_bridge.py
├── scripts/
│   ├── benchmark_plan.py
│   ├── convert_facts.py
│   ├── collect_travel_times.py
│   └── evaluate_cq.py
├── tests/
│   ├── test_project.py
│   ├── test_integration.py
│   ├── test_travel_times.py
│   ├── test_real_sources.py
│   ├── test_portal_catalog.py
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

data/kb-nyata.json menjadi sumber pengumpulan data nyata. kb/facts.pl dihasilkan dari JSON menggunakan konversi; jangan mengubah dua salinan fakta secara manual. facts.pl sudah berisi fakta aplikasi hasil konversi. Fakta simulasi Hazza tersimpan terpisah di kb/facts_simulate.pl dan digunakan tes serta contoh query.

## Status implementasi

Program memvalidasi masukan, membentuk kandidat, menilai dan memeringkat paket melalui Prolog, menampilkan penjelasan, serta menyimpan JSON. Bridge menilai kumpulan kandidat dalam satu proses; pengambilan OSRM dan ekspor bundle perjalanan sudah tersedia. CI menjalankan tes Python, tes Prolog, evaluasi CQ, dan smoke test CLI; benchmark pencarian tersedia melalui `scripts/benchmark_plan.py`. kb/muat_kb.pl memuat dataset aplikasi, sedangkan contoh-query.pl memakai fixture simulasi. Menampilkan hasil-diharapkan.json hanya hitungan acuan; inferensi dijalankan melalui --evaluate atau --recommend. Keterbatasan data nyata dicatat dalam [panduan integrasi](mulai-integrasi.md).
