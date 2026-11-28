# Fakta dan Aturan Prolog

Faqih mengelola data aplikasi pada `facts.pl` melalui konversi JSON. Hazza mengelola aturan dan perhitungannya. Fakta simulasi untuk pengujian tersimpan terpisah di `kb/facts_simulate.pl`.

| File | Fungsi |
|---|---|
| `facts.pl` | Kosong untuk pekerjaan Faqih; nantinya berisi fakta aplikasi |
| `facts_simulate.pl` | Fakta simulasi khusus pengujian dan contoh query |
| `rules.pl` | Enam kelompok syarat kelayakan serta tiga status keputusan |
| `perhitungan.pl` | Tarif, biaya, jadwal, perjalanan, fasilitas, pembayaran, dan cuaca |
| `mesin.pl` | Menyiapkan paket, menyusun hasil, pemeringkatan, dan ringkasan pencarian |
| `muat_kb.pl` | Memuat `facts.pl` bersama aturan untuk penggunaan aplikasi |

Dari folder utama, jalankan dengan SWI-Prolog:

```bash
swipl -s kb/muat_kb.pl
```

Contoh query fakta aplikasi:

```prolog
destination(Id, Nama, Lokasi, Setting).
```

`rules.pl` tidak memilih dataset secara otomatis. Untuk integrasi Azhar, muat `muat_kb.pl` atau muat fakta yang dipilih sebelum `rules.pl`, kemudian panggil `evaluate_candidate/3`. Alias Indonesia adalah `nilai_kandidat/3`.

Untuk belajar tanpa menunggu data nyata:

```bash
swipl -q -s contoh-query.pl
```

Di prompt, jalankan `contoh_hasil(Status, Biaya, Selesai).` Hasil simulasi adalah `layak`, `60000`, dan `695` (pukul 11.35).

Pengujian memakai fixture sendiri:

```bash
swipl -q -s tests/test_rules.pl -g run_tests -t halt
```

Panduan aturan berada di [docs/mulai-aturan.md](../docs/mulai-aturan.md).
