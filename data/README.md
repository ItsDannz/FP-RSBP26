# Pengerjaan Data KB

Faqih mengumpulkan dan memeriksa fakta destinasi. Azhar menyiapkan rekaman perjalanan; Hazza meninjau apakah kondisi domain dapat dipakai oleh aturan.

1. Simpan bahan asli di raw dan catat URL serta tanggal pengambilan.
2. Tambahkan sumber pada sources di kb-nyata.json, lalu gunakan ID tersebut pada source_ids fakta.
3. Isi locations dan destinations menggunakan ID yang stabil.
4. Tambahkan schedules dan tariffs dengan kategori pengunjung serta kondisi berlakunya.
5. Gabungkan travel_times berarah yang disiapkan Azhar.
6. Periksa model-data.md sebelum menambah atau mengubah atribut.

Gunakan null untuk informasi belum diketahui, false untuk bukti negatif, dan 0 untuk nilai nol yang diketahui. kb-nyata.template.json tetap kosong sebagai contoh struktur. Jangan menimpa data yang sudah dikumpulkan dengan templat.

Dari folder utama, konversikan data yang siap:

```bash
python -m scripts.convert_facts --input data/kb-nyata.json --output kb/facts.pl
```

Periksa apakah ID, kondisi tarif, jadwal, serta sumber tercermin dalam fakta hasil konversi. Pemuatan JSON saat ini baru memeriksa struktur dasar dan keunikan ID; pemeriksaan sumber serta referensi tetap perlu dilakukan.
