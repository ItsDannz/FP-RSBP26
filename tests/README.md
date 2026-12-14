# Pengujian aturan dan integrasi

Jalankan dari folder utama dengan Python 3.10+ dan SWI-Prolog.

```bash
python -B -m unittest discover -s tests -v
swipl -q -s tests/test_rules.pl -g run_tests -t halt
python -m scripts.evaluate_cq --output output/evaluasi-cq.json
```

Tersedia 114 metode tes Python dan 50 tes Prolog:

| Bagian | Cakupan |
|---|---|
| `test_project.py` | Konversi fakta, kandidat, dan contoh dasar |
| `test_integration.py` | 16 kasus acuan melalui bridge aktual, pencarian, peringkat null, status `layak_bersyarat`, skor/tie-break fasilitas diinginkan, batas kumulatif per orang, CQ4 hujan/malam data nyata, alternatif tarif yang gagal/pending/konflik, catatan pendaftaran, query destinasi tunggal mode jadwal/kunjungan/auto, peringatan permintaan (termasuk tanggal di luar snapshot), batas tarif per orang, prefilter pencarian terbatas, CLI ringkas/rinci, saran yang diuji ulang, validasi, sinkronisasi JSON–fakta, dan pemilihan permintaan nyata |
| `test_portal_catalog.py` | 23 tes cakupan 14 kartu, penggabungan Jamboree, sesi/unknown, harga hari dan kewarganegaraan, identitas pin Jamboree dan koordinat pada tautan tempat, matriks lengkap tanpa unknown, profil satu dewasa/satu anak dan subtotalnya, harga Senin Siola, sumber akses kursi roda, catatan penjualan, pelaporan durasi bersama jadwal unknown, pemeriksaan ulang API, pelestarian ketentuan saat catatan diringkas, pemisahan prioritas data menurut status, serta pencarian 870 kandidat melalui Prolog |
| `test_real_sources.py` | 16 tes snapshot sumber, SHA-256 CSV Kaggle, jadwal API bertanggal, konflik tarif, koreksi koordinat, fasilitas unknown, estimasi baru, audit snapshot 13 Desember 2026, dan keputusan nyata melalui Prolog |
| `test_travel_times.py` | Matriks berarah, pembulatan, nol/null, kegagalan refresh, pelestarian data dan moda, respons rusak, serta ID sumber |
| `test_api.py` | Kontrak FastAPI: health, metadata, preset, detail destinasi, plan terbatas, filter, evaluasi rute, dan PDF itinerary |
| `test_rules.pl` | Perhitungan, tiga status, 16 kasus acuan, rentang tanggal beserta prioritas/batasnya, penjelasan, peringkat, ringkasan pencarian, pelaporan jadwal/durasi yang sama-sama kosong, dan prioritas penutupan yang sudah terbukti |

Tes integrasi menjalankan SWI-Prolog; jika runtime tidak tersedia, unittest menandainya sebagai skip. Tes OSRM memakai respons tiruan dan tidak membutuhkan jaringan. Tes Prolog memuat `kb/facts_simulate.pl` dan `fixtures/permintaan_simulasi.json`, tanpa mengganti `kb/facts.pl`. Pengujian integrasi juga memeriksa bahwa sumber KB tidak ditimpa.

Skrip evaluasi menghasilkan 8 skenario kemampuan CQ pada simulasi serta ringkasan kesiapan data nyata. CQ1/CQ2 menyaring destinasi tunggal. Skenario hujan memeriksa alternatif indoor, skenario malam memastikan jadwal yang sudah tutup ditolak, dan usulan anggaran diterapkan pada salinan permintaan lalu dievaluasi ulang. Hasil lulus tersebut bukan klaim bahwa seluruh pertanyaan proposal telah dijawab pada data nyata, semua kemungkinan cuaca telah diuji, atau usulan otomatis menjadi paket layak.

Pertahankan fixture dan hitungan manual sebagai pembanding. Setelah mengubah aturan atau format, jalankan tes yang relevan dan seluruh suite sebelum integrasi.

Tes sumber memakai salinan yang diperoleh 1 Desember 2026 dalam `data/raw/`, tanpa menghubungi jaringan. Data nyata adalah snapshot dengan masa cakupan tertentu; perbarui bukti, laporan verifikasi, dan ekspektasi tes bersama jika pengelola mengubah jadwal atau harga.

Regresi tiga destinasi awal tetap diperiksa sebagai subset. Tes matriks respons tiruan 4×4 menggunakan arsip `data/raw/kb-sebelum-perluasan-portal-2026-12-01.json`, agar jumlah destinasi aktif tidak mengubah makna fixture. Tes katalog menguji dataset aktif 13 destinasi.
