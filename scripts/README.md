# Pengerjaan Skrip Penyiapan Data

convert_facts.py sudah dapat menghasilkan fakta Prolog dari format JSON. Faqih dan Hazza meninjau pemetaannya ketika model atau kebutuhan predikat berubah. Skrip mempertahankan perbedaan null, false, dan 0 serta hubungan fakta ke sumber.

Dari folder utama:

```bash
python -m scripts.convert_facts --input examples/kb-simulasi.json --output kb/facts.pl
```

Ganti masukan menjadi data/kb-nyata.json ketika data nyata siap dipakai. Konversi mengganti isi berkas keluaran, sehingga dataset aktif harus disepakati tim.

collect_travel_times.py adalah kerangka milik Azhar. Lengkapi verifikasi koordinat, pengambilan OSRM, penanganan hasil gagal atau tidak diketahui, pembulatan durasi, dan pencatatan sumber. Simpan arah A→B secara terpisah dari B→A. Skrip ini belum mengambil data rute saat ini.

__init__.py mempertahankan folder sebagai paket agar perintah python -m scripts.nama_modul berjalan dari folder utama.
