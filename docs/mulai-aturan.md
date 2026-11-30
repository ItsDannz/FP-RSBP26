# Aturan dan Penalaran Bagian Hazza

Implementasi Prolog dapat dijalankan tanpa menunggu data wisata nyata. Gunakan fakta simulasi pada `kb/facts_simulate.pl` dan permintaan pada `tests/fixtures/permintaan_simulasi.json`. `kb/facts.pl` berisi fakta aplikasi hasil konversi JSON milik Faqih; pengujian memakai fakta simulasi tersendiri.

## Mulai dari aturan utama

Baca `kb/rules.pl` terlebih dahulu. Aturan utamanya adalah:

```prolog
paket_layak(Paket) :-
    struktur_sesuai(Paket),
    anggaran_cukup(Paket),
    jadwal_sesuai(Paket),
    waktu_cukup(Paket),
    kebutuhan_terpenuhi(Paket),
    kondisi_sesuai(Paket).
```

| Kelompok | Pemeriksaan |
|---|---|
| Struktur | Jumlah, pengulangan destinasi, kategori wajib, dan penugasan kategori berbeda jika diminta |
| Anggaran | Tarif kategori wisatawan, total tiket kelompok, dan batas tiket individu per destinasi jika diminta |
| Jadwal | Seluruh kunjungan berada dalam satu sesi operasional |
| Waktu | Perjalanan berarah, batas durasi, dan deadline termasuk kembali ke titik akhir |
| Kebutuhan | Fasilitas wajib dan metode pembayaran |
| Kondisi | Pilihan menghindari outdoor saat hujan |

`siapkan_paket/3` menghitung nilai serta bukti dari fakta dan permintaan. `Paket` adalah hasil perhitungan itu, bukan fakta kelayakan yang dimasukkan manual. Rincian hitungan ada di `kb/perhitungan.pl`; penyusunan hasil serta antarmuka ada di `kb/mesin.pl`.

## Rumus perhitungan

```text
Biaya destinasi = jumlah seluruh (jumlah wisatawan kategori × tarif kategori)
Biaya paket     = jumlah biaya tiket seluruh destinasi
Tiba            = selesai sebelumnya + durasi perjalanan
Mulai           = maksimum(tiba, jam buka sesi)
Selesai         = mulai + durasi kunjungan
Kembali         = selesai destinasi terakhir + perjalanan ke titik akhir
```

Anggaran hanya tiket seluruh wisatawan. Waktu berupa menit sejak 00.00 pada tanggal yang sama. Tarif nol berarti gratis yang diketahui; tarif `unknown` berarti belum diketahui. Jumlah wisatawan nol tidak membutuhkan tarif kategori tersebut.

## Keputusan dan penjelasan

Ada pelanggaran terbukti menghasilkan `tidak_layak`. Tanpa pelanggaran, data wajib yang belum pasti menghasilkan `belum_dapat_dipastikan`. Semua syarat terbukti terpenuhi menghasilkan `layak`. Kegagalan query `paket_layak/1` saja tidak membuktikan paket tidak layak; gunakan `status_paket/2` beserta buktinya.

`nilai_kandidat/3` dan alias `evaluate_candidate/3` menghasilkan biaya, jadwal, status, pelanggaran, kebutuhan verifikasi, dan jejak aturan sesuai `kontrak-modul.md`. `rank_feasible/2` serta `summarize_search/4` tetap tersedia untuk integrasi Azhar. Pembangkit kandidat menentukan kelengkapan pencarian.

## Menjalankan contoh dan pengujian

Dengan SWI-Prolog terpasang, dari folder utama:

```bash
swipl -q -s contoh-query.pl
```

Di prompt Prolog:

```prolog
contoh_hasil(Status, Biaya, Selesai).
```

Hasil: `Status = layak`, `Biaya = 60000`, dan `Selesai = 695` atau 11.35. Untuk memeriksa satu syarat, jalankan `contoh_anggaran(Biaya).`

Tes otomatis memakai fixture tersendiri dan tidak memuat KB aplikasi:

```bash
swipl -q -s tests/test_rules.pl -g run_tests -t halt
```

Untuk menjalankan aturan dengan dataset aplikasi milik Faqih:

```bash
swipl -s kb/muat_kb.pl
```

## Batasan implementasi saat ini

Tarif bersyarat diperiksa melalui `condition_evidence` pada kelompok wisatawan: true berarti bukti sudah diperiksa untuk semua anggotanya, false membuktikan syarat gagal, dan null/tidak diisi tetap belum pasti. Pemetaan nama kategori tarif per destinasi memakai `tariff_categories`; pemetaan tidak menggantikan bukti kelayakan.

Kategori tidak kosong dianggap daftar kurasi lengkap. KB harus lolos validasi struktur tim. Estimasi perjalanan tetap, tanpa kemacetan langsung atau perjalanan lintas hari. Integrasi Python–Prolog sudah diuji bersama; 8 skenario CQ memakai simulasi dan kesiapan data nyata dilaporkan terpisah. Lihat [panduan integrasi](mulai-integrasi.md) untuk kebutuhan fakta yang belum lengkap.
