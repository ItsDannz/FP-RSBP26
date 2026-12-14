# Audit 50 Destinasi Tambahan (DEST031–DEST080)

Tanggal audit: **15 Desember 2026**  
Branch: `integrasi/main-80`

## Ringkasan

| Metrik | Nilai |
|---|---:|
| Destinasi diaudit | 50 |
| Total destinasi KB | 80 |
| Jadwal baru | 1378 |
| Tarif baru | 57 |
| Fasilitas null (baru) | 91 / 200 |
| Pembayaran belum lengkap (baru) | 0 |
| Destinasi tutup permanen | 4 |
| Travel time total | 10100 |
| Duplikat source_ids jadwal tersisa | 0 |

## Bukti koordinat 20 hub

Bukti OSM Nominatim sudah disimpan di `data/raw/hub-lokasi-2026-12-15/SRC_HUB_LOKASI_SURABAYA_20261215.json` (hash `d4c464e57dbf9b855696b1344678cec0aa399913822f4233b20ea211291a2124`).

| ID | Distance OSM vs koordinat lama (km) |
|---|---:|
| LOC082 | 0.091 |
| LOC083 | 0.033 |
| LOC084 | 0.154 |
| LOC085 | 0.033 |
| LOC086 | 0.147 |
| LOC087 | 0.068 |
| LOC088 | 0.131 |
| LOC089 | 0.270 |
| LOC090 | 0.342 |
| LOC091 | 0.363 |
| LOC092 | 0.141 |
| LOC093 | 0.132 |
| LOC094 | 0.143 |
| LOC095 | 0.020 |
| LOC096 | 0.040 |
| LOC097 | 0.988 |
| LOC098 | 0.037 |
| LOC099 | 0.101 |
| LOC100 | 0.031 |
| LOC101 | 0.113 |

Maksimum selisih: **0.988 km**. Selisih > 0,5 km:
- LOC097 Terminal 1 Bandara Juanda (0,988 km) — koordinat lama belum diubah, perlu ditinjau.

## Temuan utama

- **RESOLVED** — Bukti 20 lokasi hub sudah diambil dari OSM Nominatim pada 15 Desember 2026 (SRC_HUB_LOKASI_SURABAYA_20261215). Semua 20 query berhasil; koordinat lama dipertahankan dan selisih terhadap OSM dicatat.
- **HIGH** — 18 destinasi menggunakan estimasi durasi default 90 menit tanpa sumber. Durasi kunjungan bukan fakta terverifikasi; perlu ditinjau atau diganti null.
- **MEDIUM** — 575 jadwal tidak memiliki date maupun day_of_week (slot harian generik) dan 50 tarif tidak memiliki date/day_of_week. Granularitas hari tidak terdokumentasi; perlu konfirmasi apakah berlaku harian atau perlu dipisah per hari.
- **MEDIUM** — 4 destinasi tutup permanen masih memiliki tarif (amount null) dan payment_methods_complete=true dengan payment_methods kosong. Status pembayaran destinasi tutup tidak konsisten; pertimbangkan null/false atau penanda khusus.
- **MEDIUM** — 2 pasangan travel time bernilai 0 menit antara LOC057 (Klenteng Sanggar Agung) dan LOC064 (Patung Buddha Empat Rupa). Lokasi berdekatan; perlu dicek apakah 0 menit memang hasil OSRM atau pembulatan.
- **MEDIUM** — Laporan verifikasi CSV/Jadesta merujuk folder/berkas arsip yang tidak ada. Jejak arsip lama tidak dapat dibuka dari path yang tercatat.
- **LOW** — 16 source dengan local_file belum memiliki .metadata.json. Metadata capture tidak tersedia untuk sebagian bukti.
- **LOW** — Terdapat 1.640 duplicate source_ids pada jadwal; sudah dideduplikasi. Data menjadi lebih bersih setelah perbaikan.
- **LOW** — Laporan destinasi-csv mencatat durasi berbeda untuk DEST004, DEST010, DEST011, dan DEST013 dibanding data/permintaan-portal.json yang aktif. Laporan audit historis perlu dibaca bersama request aktif atau disinkronkan.
- **MEDIUM** — LOC097 Terminal 1 Bandara Juanda memiliki selisih 0,988 km antara koordinat lama dan kandidat OSM Terminal 1. Perlu ditinjau apakah koordinat lama menunjuk terminal/area lain; koordinat belum diubah.

## Destinasi tutup permanen

| ID | Nama | Payment methods | Complete | Tarif |
|---|---|---|---|---|
| DEST049 | Ciputra Waterpark Surabaya | — | True | [None] |
| DEST057 | Museum Kesehatan Dr. Adhyatma, MPH | — | True | [None] |
| DEST065 | House of Sampoerna | — | True | [None] |
| DEST067 | Taman Hiburan Rakyat | — | True | [None] |

## Sebaran fasilitas null

| Fasilitas | Jumlah null |
|---|---:|
| `toilet_disabilitas` | 41 |
| `akses_kursi_roda` | 24 |
| `tempat_ibadah` | 16 |
| `ramah_anak` | 10 |

## Jadwal dan tarif

- Jadwal baru: {'open': 1364, 'closed': 14}
- Jadwal tanpa date dan day_of_week: 575
- Tarif amount null: 4
- Tarif amount 0: 37
- Tarif tanpa date/day_of_week: 50

## Perbaikan yang diterapkan

- Menghapus 1.640 `source_ids` duplikat pada jadwal.
- Mengambil bukti 20 hub dari OSM Nominatim dan menautkannya ke LOC082–LOC101.
- Menandai sumber hub lama sebagai `superseded_by` sumber baru.

## Rekomendasi

1. Tinjau koordinat LOC097 karena selisih 0,988 km terhadap OSM Terminal 1.
2. Tinjau 18 durasi default 90 menit tanpa sumber.
3. Konfirmasi apakah 575 jadwal tanpa hari/tanggal berlaku harian.
4. Putuskan status pembayaran untuk 4 destinasi tutup permanen.
5. Periksa dua pasangan travel time 0 menit.
6. Sinkronkan laporan `destinasi-csv-2026-12-13.json` dengan request aktif.

Rujukan mesin: `data/verification/audit-50-destinasi-2026-12-15.json`.
