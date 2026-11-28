# Fixture Simulasi Penalaran

| File | Isi |
|---|---|
| [`kb/facts_simulate.pl`](../../kb/facts_simulate.pl) | Destinasi A–D, kategori, fasilitas, pembayaran, sesi, tarif, dan waktu perjalanan simulasi |
| `permintaan_simulasi.json` | Dua wisatawan umum, dua destinasi, anggaran Rp100.000, berangkat 08.30, deadline 13.00 |

Fakta simulasi disimpan di `kb/facts_simulate.pl`; folder ini menyimpan permintaan simulasi. Sumber awal data pengujian adalah `examples/kb-simulasi.json` dan `examples/permintaan.json`. Salinan ini sengaja disimpan tetap agar pengembangan contoh atau fakta aplikasi oleh anggota lain tidak mengubah hasil tes Hazza.

Urutan A → B memiliki biaya Rp60.000, waktu tunggu di A 10 menit, dan tiba titik akhir pada menit 695 (11.35). Semua angka adalah simulasi.

Jalankan melalui `tests/test_rules.pl`; pemuat tes memilih fixture secara otomatis. `contoh-query.pl` juga memakai fixture ini untuk demo mandiri. Data aplikasi dimuat terpisah melalui `kb/muat_kb.pl`.
