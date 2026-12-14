# Keterbatasan Data per 13 Desember 2026

Dokumen ini merinci fasilitas yang masih `null` dan metode pembayaran yang belum lengkap. Nilai `null` berarti belum diketahui, bukan `false`.

## Kebijakan titik akses dan travel time

- **Titik akses:** koordinat tetap berupa POI/pusat bangunan. `access_point_verified` tetap `false` atau `null`; tidak diubah menjadi pintu masuk kendaraan terverifikasi tanpa bukti lapangan.
- **Travel time:** seluruh 930 pasangan perjalanan tetap berstatus `estimated` dari OSRM; tidak diubah menjadi terverifikasi lapangan.

## Fasilitas null (29 dari 118)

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

## Jadwal

- Cakupan jadwal hanya **1–7 Desember 2026**.
- Ada **20 status jadwal null**: DEST004 (1), DEST010 (6), DEST011 (6), DEST013 (7).
- Status null tidak diubah menjadi buka atau tutup.
- Hari libur, last entry, dan kunjungan di luar periode belum dimodelkan.

## Biaya makan

- **51 tarif kuliner bernilai Rp0** berarti tidak ada tiket masuk.
- Biaya makan/konsumsi tidak dimodelkan; anggaran paket hanya menghitung tiket.

## Durasi aktivitas transportasi

| Destinasi | Estimasi | Dasar |
|---|---:|---|
| DEST010 Bus SSCT | 120 menit | Portal/berita November 2026 menyebut tur sekitar dua jam; belum dikonfirmasi untuk Desember |
| DEST011 Perahu Kalimas | 15 menit | Radar Surabaya 2026 dan arsip 2019 menyebut rute sekitar 15 menit; bergantung debit air dan cuaca |

Durasi ini dipakai sebagai input rencana, bukan fakta resmi jadwal Desember.

## Metode pembayaran belum lengkap (9 destinasi)

| ID | Destinasi | Metode tercatat | Catatan |
|---|---|---|---|
| DEST014 | Soto Ayam Lamongan CAK HAR | `tunai`, `kartu_debit` | Daftar metode belum lengkap; baru sebagian metode tercatat. |
| DEST017 | Rawon Setan - Embong Malang | `tunai`, `kartu_debit` | Daftar metode belum lengkap; baru sebagian metode tercatat. |
| DEST018 | Sego Sambel Mak Yeye | `tunai`, `qris` | Daftar metode belum lengkap; baru sebagian metode tercatat. |
| DEST019 | Bebek Sinjay Kaza Mall | `tunai` | Daftar metode belum lengkap; baru sebagian metode tercatat. |
| DEST022 | Rujak Cingur Delta (Kayoon) | `tunai` | Daftar metode belum lengkap; baru sebagian metode tercatat. |
| DEST023 | Depot Bu Rudy Dharmahusada | `tunai`, `kartu_kredit`, `kartu_debit`, `qris`, `nfc` | Daftar metode belum lengkap; baru sebagian metode tercatat. |
| DEST024 | Zangrandi Ice Cream - Yos Sudarso | `tunai`, `kartu_kredit`, `kartu_debit`, `qris`, `nfc` | Daftar metode belum lengkap; baru sebagian metode tercatat. |
| DEST027 | Tahu Campur H. ABD. Mahfud Asli Kalasan | `tunai`, `qris`, `nfc` | Daftar metode belum lengkap; baru sebagian metode tercatat. |
| DEST030 | Sop Buntut Gelora Pancasila & Ayam Bebek Rindu | `tunai` | Daftar metode belum lengkap; baru sebagian metode tercatat. |

Rujukan mesin: `data/verification/kualitas-data-2026-12-13.json`.
