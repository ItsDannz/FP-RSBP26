# Pengerjaan Pengujian

Hazza mengisi test_rules.pl untuk aturan dan hasil penalaran. Pemilik modul Python menambahkan pengujian pada test_project.py jika perilaku modul berubah; Azhar menggabungkan pemeriksaan integrasi setelah bridge tersedia.

1. Pilih kasus pada examples/kasus-uji.json dan baca hasil manualnya.
2. Siapkan salinan data dasar beserta perubahan kasus, kemudian panggil mesin penalaran.
3. Bandingkan status, biaya, jadwal, ID aturan, dan fakta yang perlu diverifikasi.
4. Catat ketidaksesuaian sebelum memperbaiki aturan atau data. Ubah jawaban acuan hanya setelah hitungan manualnya ditinjau.

Pemeriksaan komponen Python yang sudah tersedia:

```bash
python -m unittest discover -s tests -v
```

Setelah test_rules.pl berisi pengujian dan SWI-Prolog terpasang:

```bash
swipl -q -s tests/test_rules.pl -g run_tests -t halt
```

test_rules.pl saat ini baru kerangka; 16 kasus JSON adalah rancangan acuan. Tambahkan pengujian CQ dan pencarian lengkap, termasuk kasus layak, gagal, belum pasti, batas tepat, serta alternatif permintaan.
