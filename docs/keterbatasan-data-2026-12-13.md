# Keterbatasan Data per 13 Desember 2026

Dokumen ini merinci fasilitas yang masih `null` dan metode pembayaran yang belum lengkap. Nilai `null` berarti belum diketahui, bukan `false`.

## Kebijakan titik akses dan travel time

- **Titik akses:** koordinat tetap berupa POI/pusat bangunan. `access_point_verified` tetap `false` atau `null`; tidak diubah menjadi pintu masuk kendaraan terverifikasi tanpa bukti lapangan.
- **Travel time:** seluruh 10.100 pasangan perjalanan tetap berstatus `estimated` dari OSRM; LOC097 dihitung ulang setelah koordinat diperbarui ke Terminal 1 Bandara Juanda.

## Jadwal

- Jadwal portal bertanggal mencakup **1–7 Desember 2026** (snapshot awal) dan **16–22 Desember 2026** (hasil crawler 15 Desember 2026).
- Total ada **51 status jadwal null**: 20 dari snapshot awal dan 31 dari crawler (termasuk tanggal 22 Desember yang belum tersedia saat crawl).
- 575 jadwal DEST031–DEST080 tanpa date/day_of_week diperlakukan sebagai slot harian berdasarkan jam buka entitas; lihat metadata `schedule_interpretation`.
- Status null tidak diubah menjadi buka atau tutup. Hari libur, last entry, dan kunjungan multi-hari belum dimodelkan.

## Biaya makan

- Ada **163 tarif bernilai Rp0** (termasuk tiket masuk gratis dan kuliner).
- Biaya makan/konsumsi tidak dimodelkan; anggaran paket hanya menghitung tiket.

## Durasi aktivitas transportasi

| Destinasi | Estimasi | Dasar |
|---|---:|---|
| DEST010 Bus SSCT | 120 menit | Portal/berita November 2026 menyebut tur sekitar dua jam; belum dikonfirmasi untuk Desember |
| DEST011 Perahu Kalimas | 15 menit | Radar Surabaya 2026 dan arsip 2019 menyebut rute sekitar 15 menit; bergantung debit air dan cuaca |

18 destinasi DEST031–DEST080 memakai estimasi awal 90 menit tanpa sumber; dilabeli `estimasi_awal_90_menit_tanpa_sumber_perlu_ditinjau`.

## Fasilitas null (120 dari 318)

### DEST005 — Museum Dr. Soetomo
- `akses_kursi_roda` — Tetap null (cek Google Maps 2026-12-05): hanya tercantum toilet kursi roda tanpa bukti pintu masuk/parkir kursi roda.
- `tempat_ibadah` — Tetap null (cek Google Maps 2026-12-05): tidak tercantum di tab About dan 0 temuan pada ulasan untuk mushola/masjid/sholat.

### DEST007 — Museum H.O.S Tjokroaminoto
- `akses_kursi_roda` — Tidak ditemukan bukti akses kursi roda penuh (cek ulang Google Maps 2026-12-05: hanya Wheelchair-accessible toilet, parkir kursi roda bertanda silang, lokasi di gang kecil, 0 ulasan kursi roda).

### DEST008 — Museum W.R. Soepratman
- `akses_kursi_roda` — Tetap null (cek Google Maps 2026-12-05): tab About menandai tidak ada parkir/toilet kursi roda; pintu masuk tidak tercantum, 0 ulasan kursi roda.

### DEST009 — Museum Olahraga
- `tempat_ibadah` — Konflik dua profil Sisparnas (Ada vs Tidak Ada). Cek ulang Google Maps 2026-12-05 (tab About & 191 ulasan untuk mushola/musholla/masjid/sholat/ibadah/wudhu) menghasilkan 0 temuan; nilai tetap null.

### DEST011 — Wisata Perahu Kalimas Rute Taman Prestasi - MONKASEL
- `tempat_ibadah` — Tidak ada mushala di perahu Kalimas. Taman Prestasi memiliki mushola, tetapi itu bukan fasilitas perahu; nilai destinasi dipertahankan null agar tidak mengklaim fasilitas yang tidak tersedia di seluruh rute.

### DEST012 — Rumah Kelahiran Bung Karno
- `akses_kursi_roda` — Tetap null (cek Google Maps 2026-12-05): tab About menandai tidak ada parkir kursi roda (gang kecil), sementara ulasan menyebut pintu masuk hanya sebagian dapat diakses.
- `tempat_ibadah` — Tetap null (cek Google Maps 2026-12-05): tidak tercantum di tab About dan 0 temuan pada 361 ulasan untuk mushola/masjid/sholat.

### DEST013 — Jamboree Playland
- `tempat_ibadah` — Belum ada informasi terverifikasi tentang mushola; nilai dipertahankan null.

### DEST015 — Nasi Cumi Pasar Atom Ibu Atun
- `tempat_ibadah` — Tidak tercantum di tab Tentang dan 0 hasil pada pencarian ulasan mushola/musholla.
- `ramah_anak` — Tidak tercantum di tab Tentang; lokasi berupa warung PKL pinggir jalan.

### DEST018 — Sego Sambel Mak Yeye
- `ramah_anak` — Tidak tercantum bagian Anak-anak pada tab Tentang Google Maps.

### DEST019 — Bebek Sinjay Kaza Mall
- `akses_kursi_roda` — Listing Google Maps Bebek Sinjay Kaza Mall tidak menyediakan tab Tentang; 0 ulasan menyebut kursi roda.
- `ramah_anak` — Tidak tercantum pada listing Google Maps gerai ini.

### DEST021 — LONTONG BALAP PAK GENDUT PKL SURABAYA
- `tempat_ibadah` — Tidak tercantum di tab About dan 0 hasil pada pencarian ulasan mushola/musholla.

### DEST022 — Rujak Cingur Delta (Kayoon)
- `tempat_ibadah` — Tidak tercantum di tab About dan 0 ulasan untuk mushola/musholla.

### DEST023 — Depot Bu Rudy Dharmahusada
- `akses_kursi_roda` — Konflik sumber komunitas: tab About menandai tidak ada akses kursi roda, sementara ulasan terbaru (Farhan Muhammad Andria, diedit 1 tahun lalu) menyebut gedung baru memiliki lift untuk pengguna kursi roda; tetap null sampai verifikasi fisik.

### DEST025 — Bebek Goreng Purnama "Asli"
- `tempat_ibadah` — Tidak tercantum di tab About dan 0 ulasan untuk mushola/musholla.
- `ramah_anak` — Tidak tercantum di tab About (konsep warung kaki lima tenda di pinggir jalan).

### DEST026 — Tahu Telor "Pak Jayen"
- `tempat_ibadah` — Tidak tercantum di tab Tentang dan 0 hasil pada pencarian ulasan mushola/musholla.
- `ramah_anak` — Tidak tercantum di tab Tentang Google Maps.

### DEST027 — Tahu Campur H. ABD. Mahfud Asli Kalasan
- `tempat_ibadah` — Tidak tercantum di tab Tentang dan 0 hasil pada pencarian ulasan mushola/musholla.
- `ramah_anak` — Tidak tercantum di tab Tentang Google Maps.

### DEST028 — Lontong Kupang Bu Wito
- `tempat_ibadah` — Tidak tercantum di tab Tentang dan 0 hasil pada pencarian ulasan mushola/musholla.
- `ramah_anak` — Tidak tercantum di tab Tentang Google Maps.

### DEST029 — Semanggi Dempo
- `tempat_ibadah` — Tidak tercantum di tab Tentang dan 0 hasil pada pencarian ulasan mushola/musholla.

### DEST030 — Sop Buntut Gelora Pancasila & Ayam Bebek Rindu
- `akses_kursi_roda` — Tidak tercantum di tab Tentang dan 0 hasil pada pencarian ulasan kursi roda.
- `tempat_ibadah` — Tidak tercantum di tab Tentang dan 0 hasil pada pencarian ulasan mushola/musholla.
- `ramah_anak` — Tidak tercantum di tab Tentang dan 0 hasil pada pencarian ulasan anak.

### DEST031 — Ekowisata Mangrove Wonorejo
- `toilet_disabilitas` — Belum ada bukti.

### DEST032 — Taman Harmoni Keputih
- `akses_kursi_roda` — Belum ada bukti.
- `toilet_disabilitas` — Belum ada bukti.

### DEST033 — Taman Air Mancur Menari Kenjeran
- `akses_kursi_roda` — Belum ada bukti.
- `tempat_ibadah` — Belum ada bukti.
- `toilet_disabilitas` — Belum ada bukti.

### DEST034 — Taman Prestasi Surabaya
- `toilet_disabilitas` — Belum ada bukti.

### DEST035 — Monumen Kapal Selam Surabaya
- `toilet_disabilitas` — Belum ada bukti.

### DEST036 — Taman Kunang-Kunang
- `akses_kursi_roda` — Belum ada bukti.
- `toilet_disabilitas` — Belum ada bukti.

### DEST037 — Taman Buah Surabaya (Sutorejo)
- `tempat_ibadah` — Belum ada bukti.
- `ramah_anak` — Belum ada bukti.
- `toilet_disabilitas` — Belum ada bukti.

### DEST038 — Taman Pelangi Surabaya
- `toilet_disabilitas` — Belum ada bukti.

### DEST039 — Hutan Bambu Keputih Surabaya
- `toilet_disabilitas` — Belum ada bukti.

### DEST040 — Taman Keputran
- `akses_kursi_roda` — Belum ada bukti.
- `tempat_ibadah` — Belum ada bukti.
- `toilet_disabilitas` — Belum ada bukti.

### DEST042 — Taman Barunawati
- `akses_kursi_roda` — Belum ada bukti.
- `tempat_ibadah` — Belum ada bukti.
- `toilet_disabilitas` — Belum ada bukti.

### DEST043 — Kenjeran Park
- `akses_kursi_roda` — Belum ada bukti.
- `toilet_disabilitas` — Belum ada bukti.

### DEST045 — Kebun Bibit Wonorejo
- `toilet_disabilitas` — Belum ada bukti.

### DEST046 — Taman Ekspresi Dan Perpustakaan
- `toilet_disabilitas` — Belum ada bukti.

### DEST047 — Kebun Binatang Surabaya
- `toilet_disabilitas` — Belum ada bukti.

### DEST048 — Rumah Batik Surabaya (Kampung Batik Putat Jaya)
- `toilet_disabilitas` — Belum ada bukti.

### DEST049 — Ciputra Waterpark Surabaya
- `akses_kursi_roda` — Belum ada bukti.
- `tempat_ibadah` — Belum ada bukti.
- `ramah_anak` — Belum ada bukti.
- `toilet_disabilitas` — Belum ada bukti.

### DEST052 — Museum TNI AL Loka Jala Crana
- `tempat_ibadah` — Belum ada bukti.

### DEST053 — Jembatan Merah Surabaya
- `akses_kursi_roda` — Belum ada bukti.
- `tempat_ibadah` — Belum ada bukti.
- `ramah_anak` — Belum ada bukti.
- `toilet_disabilitas` — Belum ada bukti.

### DEST054 — Museum De Javasche Bank (Museum Bank Indonesia Surabaya)
- `tempat_ibadah` — Belum ada bukti.

### DEST055 — Kampung Keraton Surabaya (Gapura Kraton Surabaya)
- `akses_kursi_roda` — Belum ada bukti.
- `tempat_ibadah` — Belum ada bukti.
- `ramah_anak` — Belum ada bukti.
- `toilet_disabilitas` — Belum ada bukti.

### DEST056 — Klenteng Sanggar Agung
- `akses_kursi_roda` — Belum ada bukti.
- `ramah_anak` — Belum ada bukti.
- `toilet_disabilitas` — Belum ada bukti.

### DEST057 — Museum Kesehatan Dr. Adhyatma, MPH
- `akses_kursi_roda` — Belum ada bukti.
- `ramah_anak` — Belum ada bukti.
- `toilet_disabilitas` — Belum ada bukti.

### DEST058 — Monumen Jalesveva Jayamahe
- `akses_kursi_roda` — Belum ada bukti.
- `tempat_ibadah` — Belum ada bukti.
- `toilet_disabilitas` — Belum ada bukti.

### DEST059 — Patung Sura dan Buaya
- `akses_kursi_roda` — Belum ada bukti.
- `tempat_ibadah` — Belum ada bukti.
- `ramah_anak` — Belum ada bukti.
- `toilet_disabilitas` — Belum ada bukti.

### DEST060 — Pantai Ria Kenjeran
- `toilet_disabilitas` — Belum ada bukti.

### DEST061 — Waterpark Kenjeran Surabaya
- `akses_kursi_roda` — Belum ada bukti.
- `toilet_disabilitas` — Belum ada bukti.

### DEST062 — Balai Kota Surabaya (Taman Surya)
- `tempat_ibadah` — Belum ada bukti.

### DEST063 — Patung Buddha Empat Rupa
- `akses_kursi_roda` — Belum ada bukti.
- `toilet_disabilitas` — Belum ada bukti.

### DEST064 — Monumen Bambu Runcing Surabaya
- `tempat_ibadah` — Belum ada bukti.
- `toilet_disabilitas` — Belum ada bukti.

### DEST065 — House of Sampoerna
- `akses_kursi_roda` — Belum ada bukti.
- `tempat_ibadah` — Belum ada bukti.
- `ramah_anak` — Belum ada bukti.
- `toilet_disabilitas` — Belum ada bukti.

### DEST067 — Taman Hiburan Rakyat
- `akses_kursi_roda` — Belum ada bukti.
- `ramah_anak` — Belum ada bukti.
- `toilet_disabilitas` — Belum ada bukti.

### DEST068 — Taman Mundu
- `toilet_disabilitas` — Belum ada bukti.

### DEST069 — Taman Bungkul
- `toilet_disabilitas` — Belum ada bukti.

### DEST070 — Taman Flora Bratang Surabaya
- `toilet_disabilitas` — Belum ada bukti.

### DEST071 — Gereja Katolik Kelahiran Santa Perawan Maria (Kepanjen)
- `toilet_disabilitas` — Belum ada bukti.

### DEST073 — Kampung Jelita (Jepang Bali Kita)
- `akses_kursi_roda` — Belum ada bukti.
- `toilet_disabilitas` — Belum ada bukti.

### DEST074 — Kampung Lawas Maspati
- `toilet_disabilitas` — Belum ada bukti.

### DEST075 — Kampung Wisata Pecinan Kapasan Dalam (Kampung Kungfu)
- `akses_kursi_roda` — Belum ada bukti.
- `toilet_disabilitas` — Belum ada bukti.

### DEST076 — Desa Wisata Peneleh Heritage (Kampung Lawang Seketeng)
- `akses_kursi_roda` — Belum ada bukti.
- `toilet_disabilitas` — Belum ada bukti.

### DEST077 — Masjid Jami' Peneleh
- `akses_kursi_roda` — Belum ada bukti.
- `toilet_disabilitas` — Belum ada bukti.

### DEST078 — Makam Belanda Peneleh (Makam Eropa Peneleh)
- `akses_kursi_roda` — Belum ada bukti.
- `tempat_ibadah` — Belum ada bukti.
- `ramah_anak` — Belum ada bukti.
- `toilet_disabilitas` — Belum ada bukti.

### DEST079 — Langgar Dukur Kayu 1893 (Langgar Dukur Peneleh)
- `akses_kursi_roda` — Belum ada bukti.
- `toilet_disabilitas` — Belum ada bukti.

### DEST080 — Sumur Jobong (Sumur Majapahit Peneleh)
- `akses_kursi_roda` — Belum ada bukti.
- `tempat_ibadah` — Belum ada bukti.
- `toilet_disabilitas` — Belum ada bukti.

## Metode pembayaran belum lengkap / tidak berlaku (13 destinasi)

| ID | Destinasi | Metode tercatat | Status | Catatan |
|---|---|---|---|---|
| DEST014 | Soto Ayam Lamongan CAK HAR | `tunai`, `kartu_debit` | False | Daftar metode belum lengkap; baru sebagian metode tercatat. |
| DEST017 | Rawon Setan - Embong Malang | `tunai`, `kartu_debit` | False | Daftar metode belum lengkap; baru sebagian metode tercatat. |
| DEST018 | Sego Sambel Mak Yeye | `tunai`, `qris` | False | Daftar metode belum lengkap; baru sebagian metode tercatat. |
| DEST019 | Bebek Sinjay Kaza Mall | `tunai` | False | Daftar metode belum lengkap; baru sebagian metode tercatat. |
| DEST022 | Rujak Cingur Delta (Kayoon) | `tunai` | False | Daftar metode belum lengkap; baru sebagian metode tercatat. |
| DEST023 | Depot Bu Rudy Dharmahusada | `tunai`, `kartu_kredit`, `kartu_debit`, `qris`, `nfc` | False | Daftar metode belum lengkap; baru sebagian metode tercatat. |
| DEST024 | Zangrandi Ice Cream - Yos Sudarso | `tunai`, `kartu_kredit`, `kartu_debit`, `qris`, `nfc` | False | Daftar metode belum lengkap; baru sebagian metode tercatat. |
| DEST027 | Tahu Campur H. ABD. Mahfud Asli Kalasan | `tunai`, `qris`, `nfc` | False | Daftar metode belum lengkap; baru sebagian metode tercatat. |
| DEST030 | Sop Buntut Gelora Pancasila & Ayam Bebek Rindu | `tunai` | False | Daftar metode belum lengkap; baru sebagian metode tercatat. |
| DEST049 | Ciputra Waterpark Surabaya | — | None | Destinasi tutup permanen; payment_methods_complete=null karena pembayaran tidak berlaku. |
| DEST057 | Museum Kesehatan Dr. Adhyatma, MPH | — | None | Destinasi tutup permanen; payment_methods_complete=null karena pembayaran tidak berlaku. |
| DEST065 | House of Sampoerna | — | None | Destinasi tutup permanen; payment_methods_complete=null karena pembayaran tidak berlaku. |
| DEST067 | Taman Hiburan Rakyat | — | None | Destinasi tutup permanen; payment_methods_complete=null karena pembayaran tidak berlaku. |

Rujukan mesin: `data/verification/kualitas-data-2026-12-13.json`.
