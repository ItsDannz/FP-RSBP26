# Uji manual CQ1–CQ8

Panduan ini memakai data nyata `data/kb-nyata.json` dan `data/permintaan-portal.json`, kecuali CQ3 yang memakai simulasi karena paket tiga destinasi nyata belum terbukti lengkap.

Jalankan dari akar proyek:

```bash
cd /home/zdann/Documents/rsbp/fpt
```

Berkas request manual ada di `examples/manual-cq/`.

## CQ1 — destinasi dengan kursi roda dan tempat ibadah

```bash
python3 -m src.main --filter-destinations \
  --kb data/kb-nyata.json \
  --request examples/manual-cq/cq1-fasilitas.json \
  --categories budaya alam rekreasi kuliner \
  --filter-mode schedule --format text
```

Yang diperiksa:

- `DEST004` masuk **cocok** karena `akses_kursi_roda=true` dan `tempat_ibadah=true`.
- `DEST007` masuk **layak bersyarat** karena `tempat_ibadah=true`, tetapi `akses_kursi_roda=null`.
- `DEST009` tidak dibuktikan karena `tempat_ibadah` masih konflik.

Hasil acuan:

```text
Cocok            : 1
Layak bersyarat  : 1
Belum pasti      : 3
Tidak cocok      : 8
```

## CQ2 — keluarga dengan anak

```bash
python3 -m src.main --filter-destinations \
  --kb data/kb-nyata.json \
  --request examples/manual-cq/cq2-keluarga.json \
  --categories budaya alam rekreasi kuliner \
  --filter-mode visit --format text
```

Yang diperiksa:

- `DEST004` dan `DEST007` **cocok** karena `ramah_anak=true`.
- `DEST013` belum pasti karena jadwal 7 Desember belum diketahui.
- `DEST009` punya `ramah_anak=true`, tetapi tutup pada 7 Desember.

Hasil acuan:

```text
Cocok            : 2
Layak bersyarat  : 0
Belum pasti      : 3
Tidak cocok      : 8
```

## CQ3 — tiga destinasi dan batas tiket

Data nyata:

```bash
python3 -m src.main --plan \
  --kb data/kb-nyata.json \
  --request examples/manual-cq/cq3-tiga-destinasi.json \
  --format text
```

Hasil nyata saat ini: `belum_dapat_dipastikan`, 0 layak, 30 belum pasti. Ini bukan kegagalan aturan; jadwal/durasi tiga destinasi nyata belum lengkap.

Simulasi yang membuktikan aturan CQ3:

```bash
python3 -m src.main --plan \
  --kb examples/kb-simulasi.json \
  --request examples/manual-cq/cq3-tiga-destinasi-sim.json \
  --format text --top 5
```

Hasil acuan: dua paket layak, total tiket `Rp45.000` untuk satu orang, mis. `SIM_A → SIM_B → SIM_C`.

## CQ4 — hujan dan malam

Hujan:

```bash
python3 -m src.main --plan \
  --kb data/kb-nyata.json \
  --request examples/manual-cq/cq4-hujan.json \
  --format text --top 3
```

Hasil acuan: 20 paket layak, semuanya indoor (`DEST006`, `DEST007`, `DEST012`, dan kombinasi indoor lain).

Malam:

```bash
python3 -m src.main --plan \
  --kb data/kb-nyata.json \
  --request examples/manual-cq/cq4-malam.json \
  --format text
```

Hasil acuan: 0 layak, 16 belum pasti. Status bukan “tidak ada solusi”, karena jadwal malam sebagian belum diketahui.

## CQ5 — alasan peringkat

```bash
python3 -m src.main --plan \
  --kb data/kb-nyata.json \
  --request data/permintaan-portal.json \
  --format text
```

Periksa bagian:

```text
Perbandingan:
  [R10] ...
```

Untuk JSON:

```bash
python3 -m src.main --plan --kb data/kb-nyata.json \
  --request data/permintaan-portal.json --format json \
  | python3 -c "import json,sys;d=json.load(sys.stdin);print(d['ranking_explanations'])"
```

## CQ6 — jadwal kunjungan

```bash
python3 -m src.main --plan \
  --kb data/kb-nyata.json \
  --request data/permintaan-portal.json \
  --format text
```

Periksa bagian `PAKET TERATAS`: jam mulai/selesai setiap destinasi, waktu tunggu, dan waktu tiba akhir. JSON memuat `visits` dan `legs`.

## CQ7 — informasi yang belum lengkap

```bash
python3 -m src.main --plan \
  --kb data/kb-nyata.json \
  --request data/permintaan-portal.json \
  --format text
```

Periksa:

- `Informasi yang perlu dilengkapi pada kandidat belum pasti:`
- `Kekurangan tambahan pada kandidat yang sudah gugur:`
- `Data yang perlu ditinjau:`

Contoh kekurangan yang masih nyata: jadwal `DEST010`, `DEST011`, `DEST013`; konfirmasi durasi bus/perahu; fasilitas `null`.

## CQ8 — usulan saat tidak ada paket

```bash
python3 -m src.main --plan \
  --kb data/kb-nyata.json \
  --request examples/manual-cq/cq8-anggaran.json \
  --format text
```

Hasil acuan: `tidak_ada_paket_layak`, lalu bagian:

```text
Langkah berikutnya / usulan ...
```

Usulan hanya saran. Ubah request dan jalankan ulang untuk membuktikan usulan; mesin tidak menerapkannya otomatis.

## Uji otomatis pendamping

```bash
python3 -m unittest discover -s tests -v
swipl -q -s tests/test_rules.pl -g run_tests -t halt
python3 -m scripts.evaluate_cq --output output/evaluasi-cq.json
```

Acuan saat ini: **109 tes Python**, **50 tes Prolog**, **8/8 CQ simulasi**, CQ4 data nyata lulus.

## Kekurangan yang masih terlihat saat uji manual

1. **CQ1** hanya punya satu destinasi cocok (`DEST004`). `DEST007` bergantung pada akses kursi roda yang tidak ditemukan; `DEST009` punya konflik tempat ibadah.
2. **CQ2** punya dua destinasi cocok (`DEST004`, `DEST007`), tetapi `DEST009` tutup 7 Desember dan `DEST013` jadwalnya belum diketahui.
3. **CQ3 data nyata** belum menemukan paket tiga destinasi yang terbukti; aturan CQ3 baru terbukti pada simulasi.
4. **CQ4 malam** sekarang menemukan paket kuliner yang buka malam; yang diuji adalah pencarian lengkap dan hasil hujan yang tetap indoor.
5. **Fasilitas**: 29 dari 118 atribut masih `null`.
6. **Data**: snapshot hanya 1–7 Desember; DEST010/DEST011/DEST013 jadwal belum lengkap; titik akses belum diverifikasi.
7. **CQ8**: usulan belum dievaluasi ulang otomatis.
8. Perubahan ada pada branch `revisi/snapshot-2026-12-13`.
