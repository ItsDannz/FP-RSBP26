# Persiapan Model dan Build Tourism Knowledge Recommender

Dokumen ini merupakan rancangan kerja awal yang disusun dari proposal kelompok. Pilihan teknologi dan angka cakupan berikut adalah usulan implementasi, bukan persyaratan tambahan dari dosen. Paket ini berisi rancangan dan data contoh; mesin rekomendasi belum diimplementasikan.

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
2. Sepakati [model dan kamus data](/home/zdann/Documents/ChatGPT/rsbp/tourism-kbs/docs/model-data.md), terutama ID, kategori tarif, sumber, satuan, dan nilai belum diketahui.
3. Baca [aturan serta pemetaan CQ](/home/zdann/Documents/ChatGPT/rsbp/tourism-kbs/docs/aturan-dan-cq.md) dan periksa apakah delapan CQ proposal sudah terwakili.
4. Sepakati [masukan dan keluaran modul](/home/zdann/Documents/ChatGPT/rsbp/tourism-kbs/docs/kontrak-modul.md). Setiap anggota memakai format yang sama.
5. Buka [data simulasi](/home/zdann/Documents/ChatGPT/rsbp/tourism-kbs/examples/kb-simulasi.json), [permintaan contoh](/home/zdann/Documents/ChatGPT/rsbp/tourism-kbs/examples/permintaan.json), dan [hasil yang diharapkan](/home/zdann/Documents/ChatGPT/rsbp/tourism-kbs/examples/hasil-diharapkan.json).
6. Gunakan [pembagian tugas](/home/zdann/Documents/ChatGPT/rsbp/tourism-kbs/docs/pembagian-tugas.md) untuk menentukan hasil kerja pertama setiap anggota.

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

- [Proposal kelompok](</home/zdann/Downloads/Proposal FP_5025241117_Hazza Danta Hermandanu_5025241255_Faqih Ali Rabbani_Azhar Abiyu R. H_5025211177.pdf>)
- [Instruksi final project](/home/zdann/Documents/rsbp/materi/EF234505-RSBP-FP.pdf)
- [Dokumentasi SWI-Prolog tentang constraint](https://www.swi-prolog.org/pldoc/man?section=clpfd)

