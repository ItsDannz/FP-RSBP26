# Mulai Mengerjakan Aturan dan Penalaran

Hazza mengimplementasikan penilaian kandidat berdasarkan aturan R01–R12. Mulai dari satu urutan yang sudah ditentukan agar pekerjaan dapat berjalan tanpa menunggu pengumpulan data nyata.

## Bahan awal

- Baca aturan-dan-cq.md dan bentuk keluaran pada kontrak-modul.md.
- Pakai examples/kb-simulasi.json serta examples/permintaan.json.
- Fakta Prolog awal pada kb/facts.pl berasal dari data simulasi tersebut.
- Gunakan examples/hasil-diharapkan.json untuk mengecek hitungan SIM_A → SIM_B.
- examples/kasus-uji.json memuat 16 kasus acuan; ini belum hasil evaluasi mesin KBS.

## Target pertama

Implementasikan biaya tiket, jadwal kunjungan, dan batas waktu untuk urutan SIM_A → SIM_B. Dua wisatawan umum menghasilkan total tiket Rp60.000, waktu tunggu di A sepuluh menit, dan waktu tiba akhir 11.35. Lengkapi hasil dengan referensi fakta dan aturan yang dipakai, lalu uji anggaran yang diperkecil serta urutan terbalik.

Jangan mengisi hasil tersebut secara tetap dalam evaluate_candidate. Hasil harus berubah mengikuti fakta dan permintaan. Ketika modul belum tersedia, pertahankan kesalahan not_implemented agar kekurangan kode tidak disamakan dengan ketidaklengkapan pengetahuan domain.

## Fakta formal yang tersedia

| Predikat | Makna |
|---|---|
| destination/4 | ID, nama, lokasi, setting |
| category/2 | Destinasi dan kategori |
| facility/3 | Destinasi, fasilitas, true/false/unknown |
| schedule/8 | ID jadwal, destinasi, tanggal, hari, awal/akhir berlaku, status, kelengkapan |
| visit_window/3 | ID jadwal, buka, tutup dalam menit |
| tariff/8 | ID tarif, destinasi, kategori wisatawan, tanggal, hari, awal/akhir berlaku, nominal |
| tariff_conditions/2 | Syarat tarif sebagai daftar; objek JSON direpresentasikan dengan json dan kv |
| travel_time/6 | ID fakta, asal, tujuan, moda, status, durasi menit |
| payment_method/2 | Destinasi dan metode |
| payment_list_complete/2 | Kelengkapan daftar metode |
| fact_source/2 | ID fakta/objek dan sumber |
| field_source/3 | Sumber khusus suatu atribut |

Koordinat serta sumber tersedia melalui location/4 dan source/5. Nilai null JSON dipetakan ke atom unknown, berbeda dari false dan angka 0. Saat bridge ditulis, sepakati konversi string ke atom bersama Azhar agar ID permintaan cocok dengan fakta. Rancangan Request untuk evaluate_candidate/3 belum dikunci pada kode starter.

## Menjalankan

Dari folder proyek, hasilkan ulang fakta simulasi dengan:

```bash
python -m scripts.convert_facts --input examples/kb-simulasi.json --output kb/facts.pl
```

Dengan SWI-Prolog terpasang, buka fakta dan kerangka aturan:

```bash
swipl -s kb/rules.pl
```

Di prompt Prolog, query fakta yang sudah tersedia:

```prolog
destination('SIM_A', Nama, Lokasi, Setting).
visit_window('SCH_A', Buka, Tutup).
tariff(Id, 'SIM_A', 'umum', Tanggal, Hari, MulaiBerlaku, AkhirBerlaku, Harga).
```

evaluate_candidate/3 dan tests/test_rules.pl masih perlu diisi. Pengujian Python pada starter memeriksa komponen penyiapan data dan kandidat; pengujian tersebut tidak menggantikan evaluasi penalaran.
