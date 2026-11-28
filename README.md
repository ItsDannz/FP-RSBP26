# Persiapan Model dan Build Tourism Knowledge Recommender

Dokumen ini merupakan rancangan kerja awal yang disusun dari proposal kelompok. Pilihan teknologi dan angka cakupan berikut adalah usulan implementasi, bukan persyaratan tambahan dari dosen. Aturan penalaran Prolog sudah tersedia dengan fixture simulasi terpisah. Integrasi Python–Prolog dan pengambilan OSRM masih perlu dilanjutkan.

## Petunjuk pengerjaan

Mulai dari [petunjuk setiap file dan folder](docs/petunjuk-pengerjaan.md) untuk melihat penanggung jawab, bagian yang harus diisi, urutan kerja, dan tanda siap integrasi. Setiap folder kerja memiliki README singkat yang dapat dibuka langsung di Explorer VS Code.

- Hazza mulai dari [panduan aturan](docs/mulai-aturan.md), kb/rules.pl, kb/perhitungan.pl, kb/mesin.pl, dan tests/test_rules.pl.
- Faqih mulai dari [panduan data](data/README.md), data/raw, dan data/kb-nyata.json.
- Azhar mulai dari [panduan program](src/README.md), src/prolog_bridge.py, dan scripts/collect_travel_times.py.

## Membuka dan menjalankan starter

Buka folder proyek di VS Code melalui File → Open Folder, atau buka FP-RSBP26.code-workspace. Python 3.10+ cukup untuk demo acuan, pembentukan kandidat, konversi, dan pemeriksaan komponen; starter belum membutuhkan paket pip tambahan. SWI-Prolog diperlukan ketika mengerjakan dan menjalankan berkas .pl.

Jalankan dari terminal pada folder proyek:

```bash
python -m src.main --demo
python -m src.main --list-candidates
python -m unittest discover -s tests -v
```

Pada sistem yang menggunakan nama python3, ganti python dengan python3. --demo hanya menampilkan hitungan acuan, dan --list-candidates belum memeriksa kelayakan. evaluate_candidate/3 di Prolog sudah tersedia. Bridge Python–Prolog serta pengambilan OSRM masih berupa kerangka; --evaluate pada program Python belum tersambung ke aturan. Pemeriksaan komponen Python tidak sama dengan evaluasi mesin KBS.

Aturan Prolog dan fixture simulasi dapat dijalankan langsung dengan SWI-Prolog:

```bash
swipl -q -s tests/test_rules.pl -g run_tests -t halt
swipl -q -s contoh-query.pl
```

Di prompt contoh, jalankan `contoh_hasil(Status, Biaya, Selesai).` Hasil simulasi adalah layak, Rp60.000, dan menit 695 (11.35). Tes memakai `kb/facts_simulate.pl` serta `tests/fixtures/permintaan_simulasi.json`, sehingga tidak bergantung pada perubahan `kb/facts.pl`. Untuk dataset aplikasi, gunakan `swipl -s kb/muat_kb.pl`.

Panduan struktur berada di docs/struktur-proyek.md. Hazza dapat mulai dari docs/mulai-aturan.md dan kb/rules.pl; Faqih mengisi data/kb-nyata.json; Azhar mengembangkan src/ serta integrasi matriks perjalanan. `kb/facts.pl` dikosongkan untuk pekerjaan Faqih. Fakta simulasi berada di `kb/facts_simulate.pl`. Setelah data nyata siap, hasilkan fakta aplikasi dengan:

```bash
python -m scripts.convert_facts --input data/kb-nyata.json --output kb/facts.pl
```

Saat ini data nyata masih kosong. Perbarui JSON sumber dan hasilkan kembali facts.pl agar dua versi fakta tidak berbeda. Hasil --demo Python tetap hitungan acuan; contoh-query.pl menjalankan penalaran Prolog pada fixture simulasi.

## Cakupan yang dibahas pertama

| Aspek | Rancangan versi awal |
|---|---|
| Tujuan | Menyusun paket wisata yang memenuhi batasan wisatawan dan menjelaskan alasannya |
| Wilayah data nyata | Kota Surabaya |
| Jumlah destinasi dalam paket | 2 atau 3 destinasi berbeda, sesuai permintaan |
| Rentang perjalanan | Satu hari dengan titik awal dan akhir yang ditentukan |
| Wisatawan | Individu atau kelompok, dengan jumlah berdasarkan kategori tarif yang berlaku |
| Anggaran | Total tiket seluruh wisatawan; transportasi, parkir, dan konsumsi belum dihitung |
| Moda | Mobil untuk versi awal |
| Waktu tempuh | Estimasi tersimpan, berdasarkan arah asal ke tujuan |
| Durasi kunjungan | Masukan rencana atau asumsi yang diberi label; bukan otomatis fakta resmi |
| Cuaca | Masukan kondisi cerah, hujan, atau belum diketahui; tanpa kebutuhan API cuaca |
| Keluaran | Urutan, jadwal, total tiket, status, fakta dan aturan yang mendukung kesimpulan |
| Bentuk program | Terminal terlebih dahulu |
| Target akuisisi awal | 10–15 destinasi nyata dengan kelengkapan data yang diperiksa |
| Data untuk mulai integrasi | Empat destinasi simulasi pada folder examples |

Kebutuhan fasilitas, pembayaran, dan penghindaran kegiatan luar ruangan diperiksa ketika relevan dengan permintaan. Minat kategori adalah preferensi; kategori yang secara eksplisit diwajibkan pengguna menjadi batasan. Data yang belum diketahui tidak dianggap tidak tersedia atau bernilai nol.

## Pilihan teknologi untuk dibahas

Usulan awal: fakta dan aturan menggunakan SWI-Prolog; Python digunakan bila diperlukan untuk pengambilan dan penyiapan data serta antarmuka terminal. Contoh JSON di paket ini adalah format pertukaran data dan kasus acuan, belum merupakan implementasi KB formal yang selesai.

Tim boleh memilih pendekatan lain, tetapi representasi formal, inferensi, penjelasan, dan penanganan informasi belum diketahui harus tetap eksplisit. Jangan membuat dua implementasi aturan kelayakan yang terpisah pada program tampilan dan mesin penalaran.

## Pembagian peran terbaru

| Anggota | Tanggung jawab |
|---|---|
| Hazza | Aturan, penilaian kandidat, perhitungan biaya dan jadwal, serta penjelasan |
| Faqih | Akuisisi data, fakta KB, sumber, dan model pengetahuan |
| Azhar | Pembentukan kandidat, matriks perjalanan, dan integrasi program |

## Urutan meninjau persiapan

1. Tinjau cakupan di atas dan tulis perubahan di bagian keputusan tim.
2. Sepakati [model dan kamus data](model-data.md), terutama ID, kategori tarif, sumber, satuan, dan nilai belum diketahui.
3. Baca [aturan serta pemetaan CQ](aturan-dan-cq.md) dan periksa apakah delapan CQ proposal sudah terwakili.
4. Sepakati [masukan dan keluaran modul](kontrak-modul.md). Setiap anggota memakai format yang sama.
5. Buka [data simulasi](examples/kb-simulasi.json), [permintaan contoh](examples/permintaan.json), dan [hasil yang diharapkan](examples/hasil-diharapkan.json).
6. Gunakan [pembagian tugas](pembagian-tugas.md) untuk menentukan hasil kerja pertama setiap anggota.

## Keputusan tim

Catat hasil pembahasan di sini agar setiap anggota memakai keputusan yang sama saat implementasi dikerjakan terpisah.

| Hal yang disepakati | Rancangan awal | Keputusan tim |
|---|---|---|
| Cakupan | Tabel cakupan di atas | Belum dicatat |
| Representasi formal | Prolog | Belum dicatat |
| Integrasi dan antarmuka | Terminal, Python jika diperlukan | Belum dicatat |
| Format pertukaran | JSON UTF-8, versi 0.1 | Belum dicatat |
| Batasan versus preferensi | Mengikuti dokumen aturan | Belum dicatat |
| Penanggung jawab | Hazza aturan; Faqih fakta; Azhar integrasi | Mengikuti perubahan peran dalam diskusi |
| Pertemuan integrasi pertama | Setelah satu alur contoh dapat dinilai | Tanggal belum ditentukan |

## Hasil pertama sebelum pekerjaan dipisah

- Cakupan dan teknologi tercatat.
- Seluruh anggota dapat menjelaskan satu permintaan serta hasil hitungan contoh.
- ID dan nama atribut tidak berbeda antarmodul.
- Setiap anggota mengetahui masukan yang diterima dan keluaran yang harus diserahkan.
- Kasus data belum diketahui dibedakan dari kasus pelanggaran yang sudah terbukti.

## Acuan tugas

Proposal kelompok memuat tujuh entitas dan delapan competency questions. Instruksi Opsi A memberikan acuan keseluruhan proyek: lebih dari lima CQ, lebih dari tiga skenario inferensi, lebih dari sepuluh kasus uji, serta minimal 50 fakta/instance bermakna. Acuan tersebut bukan kewajiban mempunyai 50 destinasi, dan bukan klaim bahwa target tersebut sudah terpenuhi oleh data simulasi ini.

- Proposal kelompok Tourism Knowledge Recommender (dokumen terpisah milik tim).
- Instruksi final project EF234505 Rekayasa Sistem Berbasis Pengetahuan (dokumen mata kuliah, tidak disertakan dalam repo).
- [Dokumentasi SWI-Prolog tentang constraint](https://www.swi-prolog.org/pldoc/man?section=clpfd)

