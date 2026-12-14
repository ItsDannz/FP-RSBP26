# Skrip penyiapan dan evaluasi

Jalankan dari folder utama. Semua skrip memakai standard library Python.

## Konversi fakta

```bash
python -m scripts.convert_facts --input data/kb-nyata.json --output kb/facts.pl
```

Konversi mempertahankan sumber serta perbedaan null, false, dan 0. Perbaiki fakta melalui JSON sumber, kemudian konversikan ulang; jangan menyunting dua salinan secara terpisah.

## Waktu perjalanan OSRM

Periksa koordinat lokasi dan titik akses sebelum mengambil estimasi. Skrip memakai matriks berarah, urutan koordinat longitude,latitude, serta pembulatan detik ke atas menjadi menit.

```bash
python -m scripts.collect_travel_times --kb data/kb-nyata.json --output output/kb-dengan-travel-times.json --travel-output output/travel_times.json
```

`--output` menghasilkan KB lengkap. `--travel-output` menghasilkan bundle `sources` dan `travel_times` yang bisa diserahkan kepada Faqih. Tinjau hasil sebelum memakai KB keluaran sebagai data aktif. Pilihan `--write-kb` memperbarui JSON masukan langsung dan tidak boleh digabungkan dengan `--output`.

`--dry-run` tidak menghubungi OSRM. Pengambilan gagal atau koordinat kosong menghasilkan data baru berstatus unknown; data estimated/unreachable yang sudah tersimpan tidak ditimpa unknown. Pembaruan mempertahankan moda lain dan riwayat sumber. Skrip belum menginvalidasi estimasi otomatis ketika koordinat berubah: arsipkan KB, lalu keluarkan rekaman perjalanan terkait dari salinan kerja sebelum mengambil ulang agar kegagalan jaringan tidak mempertahankan estimasi titik lama. ID sumber bawaan unik menurut waktu pengambilan; jangan memakai ulang ID untuk pengambilan berbeda.

`unreachable` dengan durasi null berarti OSRM tidak menemukan rute. `unknown` dengan durasi null berarti estimasi belum diperoleh. Nilai 0 hanya dipertahankan jika memang dikembalikan OSRM, termasuk ketika dua lokasi memiliki koordinat sama; nilai itu perlu ditinjau, bukan diubah menjadi angka perkiraan. Estimasi tidak memasukkan lalu lintas langsung dan tidak membuktikan titik masuk sudah benar.

## Crawler jadwal portal

```bash
python -m scripts.crawl_schedules --reference-date 2026-12-15 --days 7
```

Mengambil jadwal portal resmi untuk jendela **besok sampai +7 hari** (contoh 15 Desember → 16–22 Desember), menyimpan respons dan metadata di `data/raw/crawl-schedules-<tanggal>/`, memperbarui jadwal DEST001–DEST013 di KB, `katalog-portal.json`, dan menulis laporan `data/verification/schedule-crawl-<tanggal>.json`. Destinasi non-portal memakai pola jadwal mingguan/harian yang sudah berlaku.

## Benchmark pencarian

```bash
python -m scripts.benchmark_plan --repeat 3
```

Skrip mengukur waktu `plan_packages` pada KB dan permintaan aktif. Keluaran berisi jumlah kandidat, status hasil, serta waktu minimum/median/maksimum. Ini alat pemantauan performa, bukan bukti kualitas rekomendasi.

## Evaluasi CQ

```bash
python -m scripts.evaluate_cq --output output/evaluasi-cq.json
```

Skrip menjalankan 8 skenario pada simulasi, lalu melaporkan kelengkapan KB nyata dan hasil pencariannya. CQ1/CQ2 memakai penyaringan destinasi tunggal. Alternatif hujan, pemeriksaan malam, dan evaluasi ulang usulan anggaran juga dijalankan melalui Prolog. Pemeriksaan jaringan OSRM pada tes menggunakan respons tiruan, sehingga pengujian tidak meminta data internet.
