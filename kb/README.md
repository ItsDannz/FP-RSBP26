# Pengerjaan Fakta dan Aturan Prolog

facts.pl adalah hasil konversi JSON. Faqih memperbaiki data sumber, lalu mengonversikannya ulang; Hazza memakai predikat yang tersedia untuk menyusun aturan. Isi awal menggunakan simulasi, dan dapat diperiksa melalui kb_dataset_kind/1.

rules.pl adalah pekerjaan utama Hazza. Ganti kerangka evaluate_candidate/3 dengan penerapan aturan pada aturan-dan-cq.md. Mulai dari biaya dan jadwal satu urutan, kemudian fasilitas, pembayaran, informasi belum diketahui, preferensi, dan alternatif. Keluaran mengikuti kontrak-modul.md.

Dari folder utama, dengan SWI-Prolog terpasang:

```bash
swipl -s kb/rules.pl
```

Query fakta awal di prompt Prolog:

```prolog
destination('SIM_A', Nama, Lokasi, Setting).
visit_window('SCH_A', Buka, Tutup).
```

Panduan langkah awal Hazza tersedia pada docs/mulai-aturan.md. Selesai untuk integrasi pertama ketika satu kandidat menghasilkan biaya, jadwal, status, dan jejak aturan yang sesuai hitungan manual. Jangan mengembalikan nilai acuan secara tetap di kode.
