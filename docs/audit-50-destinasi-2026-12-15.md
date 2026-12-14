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
| Pembayaran belum lengkap/tidak berlaku (baru) | 4 |
| Destinasi tutup permanen | 4 |
| Travel time total | 10100 |
| Duplikat source_ids jadwal tersisa | 0 |

## Bukti koordinat 20 hub

Bukti OSM Nominatim: `data/raw/hub-lokasi-2026-12-15/SRC_HUB_LOKASI_SURABAYA_20261215.json` (hash `d4c464e57dbf9b855696b1344678cec0aa399913822f4233b20ea211291a2124`).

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
| LOC097 | 0.000 |
| LOC098 | 0.037 |
| LOC099 | 0.101 |
| LOC100 | 0.031 |
| LOC101 | 0.113 |

LOC097 sudah diperbarui ke koordinat OSM Terminal 1 Bandara Juanda (-7.3746748, 112.7941457); 200 travel time terkait dihitung ulang dengan sumber `SRC_OSRM_HUB_LOC097_20261215`.

## Keputusan dan status temuan

- **RESOLVED** — Bukti 20 lokasi hub sudah diambil dari OSM Nominatim dan LOC097 diperbarui ke koordinat Terminal 1 OSM. 200 travel time terkait LOC097 dihitung ulang via OSRM; sumber baru SRC_HUB_LOKASI_SURABAYA_20261215 dan SRC_OSRM_HUB_LOC097_20261215.
- **RESOLVED** — Status pembayaran 4 destinasi tutup permanen diset payment_methods_complete=null. Daftar kosong tidak lagi diklaim lengkap.
- **RESOLVED** — Path arsip laporan CSV/Jadesta sudah ditandai null dengan catatan file tidak tersedia. Tidak ada lagi path menggantung yang terlihat seperti file ada.
- **RESOLVED** — Durasi laporan CSV sudah dilengkapi active_request_duration_min/basis. Perbedaan DEST004/010/011/013 terdokumentasi eksplisit.
- **MITIGATED** — 18 destinasi tetap memakai estimasi awal 90 menit, tetapi sudah dilabeli estimasi_awal_90_menit_tanpa_sumber_perlu_ditinjau. Bukan fakta terverifikasi; perlu sumber bila ingin diangkat.
- **MITIGATED** — 575 jadwal harian dan 50 tarif generik didokumentasikan lewat metadata schedule_interpretation dan tariff_interval_interpretation. Asumsi harian/umum tercatat; bukan jadwal/tarif resmi per hari.
- **RESOLVED** — 1.640 duplicate source_ids pada jadwal sudah dideduplikasi. Tidak ada duplikat source_ids tersisa.
- **OPEN-LOW** — Dua pasangan travel time LOC057-LOC064 tetap 0 menit. Nilai dibiarkan sebagai hasil OSRM; perlu dicek bila ingin presisi lebih tinggi.
- **OPEN-LOW** — 16 source dengan local_file belum punya .metadata.json. Metadata capture belum lengkap untuk sebagian bukti.
- **OPEN-LOW** — LOC096 Terminal Purabaya dan LOC097 Bandara Juanda berada di luar batas administratif Kota Surabaya. Dipertahankan sebagai hub transportasi luar kota; perlu disebut dalam laporan.
- **OPEN-MEDIUM** — 91 dari 200 field fasilitas DEST031-DEST080 masih null. Tetap unknown; bukan false.

## Destinasi tutup permanen

| ID | Nama | Payment methods | Complete | Tarif |
|---|---|---|---|---|
| DEST049 | Ciputra Waterpark Surabaya | — | None | [None] |
| DEST057 | Museum Kesehatan Dr. Adhyatma, MPH | — | None | [None] |
| DEST065 | House of Sampoerna | — | None | [None] |
| DEST067 | Taman Hiburan Rakyat | — | None | [None] |

## Sebaran fasilitas null

| Fasilitas | Jumlah null |
|---|---:|
| `toilet_disabilitas` | 41 |
| `akses_kursi_roda` | 24 |
| `tempat_ibadah` | 16 |
| `ramah_anak` | 10 |

## Jadwal dan tarif

- Jadwal baru: {'open': 1364, 'closed': 14}
- Jadwal tanpa date dan day_of_week: 575 (ditafsirkan sebagai slot harian; lihat `schedule_interpretation` di metadata KB)
- Tarif amount null: 4
- Tarif amount 0: 37
- Tarif tanpa date/day_of_week: 50

## Perbaikan yang diterapkan

- Menghapus 1.640 `source_ids` duplikat pada jadwal.
- Mengambil bukti 20 hub dari OSM Nominatim dan menautkannya ke LOC082–LOC101.
- Memperbarui koordinat LOC097 ke Terminal 1 Bandara Juanda dan menghitung ulang 200 travel time terkait.
- Menyetel `payment_methods_complete=null` untuk 4 destinasi tutup permanen.
- Menandai path arsip yang hilang sebagai null dengan catatan.
- Melengkapi laporan CSV dengan `active_request_duration_min`/`basis`.
- Melabeli 18 durasi default sebagai estimasi awal yang perlu ditinjau.
- Menambahkan metadata interpretasi jadwal harian dan tarif umum.


Rujukan mesin: `data/verification/audit-50-destinasi-2026-12-15.json`.
