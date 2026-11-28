# Pengujian Aturan dan Komponen

Hazza mengelola `test_rules.pl` dan data simulasi penalaran. Pengujian ini memuat `../kb/facts_simulate.pl` dan `fixtures/permintaan_simulasi.json`, kemudian aturan dari `kb/rules.pl`. Pengujian tidak memuat atau mengubah `kb/facts.pl`.

Pada Fedora, pasang SWI-Prolog jika perintah `swipl` belum tersedia:

```bash
sudo dnf install swi-prolog
swipl --version
```

Paket tersedia pada [Fedora Packages](https://packages.fedoraproject.org/pkgs/pl/swi-prolog/). Instalasi dilakukan sekali melalui terminal pengguna.

Jalankan tes pada proses Prolog tersendiri dari folder utama:

```bash
swipl -q -s tests/test_rules.pl -g run_tests -t halt
```

Tersedia 37 tes: 16 kasus acuan tim, pemeringkatan, pencarian, usulan perubahan, jadwal khusus dan mingguan, konflik serta data belum diketahui, enam kelompok aturan sederhana, dan pemisahan fixture dari fakta aplikasi. Perubahan fakta sementara pada kasus uji dipulihkan setelah kasus selesai.

Fixture disimpan tetap supaya perubahan data wisata nyata tidak mengubah jawaban acuan. Bila mengubah fixture, tinjau kembali hitungan manual dan hasil yang diharapkan. Jangan mengganti `kb/facts.pl` untuk menjalankan tes.

Pemeriksaan komponen Python tetap dijalankan terpisah:

```bash
python -B -m unittest discover -s tests -v
```

Pengujian ini belum mencakup seluruh delapan CQ, data wisata nyata, pencarian lengkap melalui aplikasi, atau integrasi Python–Prolog. Azhar menambahkan pengujian alur penuh setelah bridge tersedia.
