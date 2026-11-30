# Fakta dan aturan Prolog

Faqih mengelola JSON sumber dan fakta aplikasi. Hazza mengelola penalaran; Azhar memakai bridge untuk integrasi.

| File | Fungsi |
|---|---|
| `facts.pl` | Fakta aplikasi yang dihasilkan dari `data/kb-nyata.json` |
| `facts_simulate.pl` | Fakta simulasi untuk tes dan contoh query, terpisah dari aplikasi |
| `rules.pl` | Enam kelompok syarat kelayakan dan tiga status keputusan |
| `perhitungan.pl` | Tarif, bukti syarat, biaya, jadwal, perjalanan, dan kebutuhan |
| `mesin.pl` | Penyiapan hasil, peringkat R10, ringkasan pencarian, dan usulan R12 |
| `bridge_cli.pl` | Pertukaran JSON dengan Python dan evaluasi kandidat secara batch |
| `query_destinasi.pl` | Penyaringan destinasi tunggal CQ1/CQ2 memakai pemeriksaan tarif, jadwal, fasilitas, dan cuaca yang sama |
| `muat_kb.pl` | Memuat fakta aplikasi beserta aturan untuk query interaktif |

Dari folder utama:

```bash
swipl -s kb/muat_kb.pl
```

Contoh query fakta: `destination(Id, Nama, Lokasi, Setting).` `rules.pl` tidak memilih dataset otomatis. Bridge membuat fakta sementara dari JSON yang dipilih tanpa mengubah facts.pl.

```bash
swipl -q -s contoh-query.pl
swipl -q -s tests/test_rules.pl -g run_tests -t halt
```

Pada prompt contoh, `contoh_hasil(Status, Biaya, Selesai).` menghasilkan layak, 60000, dan menit 695 (11.35).

Tarif mengikuti tanggal, hari, dan rentang berlaku. Nama hari menerima huruf besar maupun kecil. Syarat tarif dinilai dari `visitor_counts[].condition_evidence`: true berarti sudah diperiksa untuk seluruh wisatawan dalam kelompok tersebut; false menggugurkan penggunaan tarif; bukti kosong/null tetap belum pasti. Pemetaan kategori per destinasi memakai `tariff_categories`. Rincian ada di [model data](../model-data.md).

Skor preferensi yang belum diketahui tetap null. R10 hanya membandingkan paket layak dengan skor diketahui; sisanya ditampilkan tanpa peringkat. R12 membedakan destinasi tutup dengan sesi yang tidak cukup dan tidak mengubah batasan otomatis.
