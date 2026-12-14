# Tourism Knowledge Recommender

Program terminal untuk membentuk paket wisata Surabaya berisi 2–3 destinasi, memeriksa batasan wisatawan, dan menjelaskan keputusan berdasarkan fakta serta aturan Prolog. Python menangani data dan kandidat; perhitungan, status, peringkat R10, dan usulan R12 berasal dari satu mesin Prolog.

## Menjalankan

Gunakan Python 3.10+ dan SWI-Prolog (`swipl`). Python cukup memakai standard library. Jalankan perintah dari folder utama proyek; gunakan `python3` jika diperlukan.

```bash
python -m src.main --recommend --format text
python -m src.main --recommend --format text --verbose
python -m src.main --filter-destinations --categories alam budaya --filter-mode schedule --format text
python -m src.main --filter-destinations --categories edukasi kuliner --filter-mode visit --format text
python -m src.main --evaluate --route SIM_A SIM_B --format text
python -m src.main --recommend --kb data/kb-nyata.json --request data/permintaan-portal.json --format text --output output/hasil-portal.json
```

Tanpa `--kb`, program memakai simulasi dan `examples/permintaan.json`. Untuk KB berlabel `nyata`, program memakai `data/permintaan-nyata.json` bila permintaan itu sudah mencakup seluruh destinasi; jika belum, program memilih contoh lengkap `data/permintaan-portal.json` agar demo tidak berakhir "0 layak" hanya karena durasi/pemetaan tarif belum diisi. Gunakan `--request PATH` untuk memilih input sendiri. Permintaan contoh bukan fakta mengenai rencana wisatawan sebenarnya; tinjau tanggal, jumlah, kategori tarif, anggaran, dan durasinya.

`--filter-mode schedule` menjawab CQ1 (destinasi buka pada tanggal, tanpa mewajibkan durasi); `visit` menjawab CQ2 (kunjungan dengan durasi); `auto` memilih menurut ketersediaan durasi. `request_warnings` pada keluaran menunjukkan durasi/pemetaan tarif yang belum diisi dan tanggal di luar periode snapshot; nilai itu tetap unknown, bukan error.

Keluaran teks bawaan menampilkan ringkasan dan tiga paket layak teratas. `--top N` mengubah jumlah paket yang ditampilkan tanpa membatasi pencarian. `--verbose` menampilkan seluruh kandidat, jejak aturan, ID sumber, URL, dan tanggal pengambilan.

`--demo` hanya menampilkan hitungan acuan yang sudah disimpan. `--evaluate` dan `--recommend` menjalankan inferensi. Untuk membatasi evaluasi, tambahkan `--max-candidates 10`; hasil tetap menyatakan pencarian belum lengkap. Batas ini memakai prefilter destinasi yang sudah terbukti gagal dan pemilihan round-robin per destinasi pertama, sehingga tidak selalu memeriksa ID awal saja.

## Perilaku keputusan

- `layak`: seluruh batasan yang relevan terbukti terpenuhi.
- `layak_bersyarat`: seluruh syarat lain terpenuhi, tetapi satu atau lebih fasilitas wajib masih `null`; kandidat diperingkat dalam kelompok terpisah dan tidak mengalahkan paket `layak`.
- `tidak_layak`: sedikitnya satu pelanggaran terbukti.
- `belum_dapat_dipastikan`: tidak ada pelanggaran terbukti, tetapi fakta wajib selain fasilitas masih belum diketahui.

Fasilitas yang hanya **diinginkan** dapat ditulis pada `preferred_facilities`; nilainya tidak memblokir kandidat, tetapi jumlah fasilitas yang terbukti `true` menjadi kriteria peringkat setelah skor kategori. Fasilitas yang **wajib** tetap berada di `required_facilities`; `null` pada fasilitas wajib menghasilkan `layak_bersyarat` bila syarat lain terpenuhi.

Nilai `null`, `false`, dan `0` dipertahankan maknanya. Skor preferensi yang belum diketahui tetap `null`; paket layak tersebut ditampilkan terpisah tanpa peringkat. Usulan perubahan tidak mengubah permintaan otomatis dan harus dievaluasi ulang.

Anggaran mencakup tiket seluruh wisatawan. `max_total_per_person_rp` membatasi jumlah tarif per orang di seluruh destinasi; `max_ticket_per_person_rp` membatasi tarif per destinasi. Perjalanan satu hari menggunakan estimasi berarah untuk mobil; konsumsi, parkir, kemacetan langsung, dan perjalanan lintas tengah malam belum dihitung.

## Data dan fakta

`data/kb-nyata.json` mencakup seluruh **14 pilihan tiket pada snapshot portal**, dipetakan ke **13 destinasi unik**, ditambah **17 destinasi kuliner**, ditambah 41 destinasi dataset CSV dan 9 destinasi Jadesta, sehingga total **80 destinasi**. Tiket dewasa dan anak Jamboree Playland merupakan satu tempat. Terdapat 101 lokasi, 2.213 jadwal, 457 tarif, 455 sumber, dan 10.100 pasangan perjalanan berarah yang seluruhnya sudah memiliki estimasi OSRM. Koordinat POI Jamboree dicocokkan melalui Google Maps; pintu masuk kendaraan tetap perlu diverifikasi. Seluruh 29 snapshot sumber sudah tersedia pada 13 Desember 2026: 28 diperbarui melalui pengambilan otomatis dan tangkapan pengguna, serta 1 arsip HTML+PDF DLU dari sesi browser pengguna. Hasil audit: 27 klaim didukung bukti dan 2 klaim `tempat_ibadah` diturunkan ke `null`. Rincian ada di `data/verification/snapshot-reverifikasi-2026-12-13.json`. Cakupan lengkap berarti semua pilihan portal telah dipetakan, bukan semua atribut pasti diketahui.

Daftar lengkap ada di [katalog portal](data/katalog-portal.json) dan [panduan data seluruh portal](docs/katalog-portal.md). Nama, alamat, kategori hasil kurasi, ketentuan, pembayaran, tarif, sesi bertanggal, serta sumber disimpan sejauh tersedia. API kunjungan umumnya baru mencakup 1–7 Desember 2026; respons tanggal yang belum tersedia tidak diubah menjadi tutup.

`data/permintaan-nyata.json` tetap merupakan input pengguna. Untuk mencoba seluruh destinasi, gunakan `data/permintaan-portal.json`: profil contoh yang basisnya konfirmasi pengguna (artefak wawancara belum diarsipkan) berisi **1 dewasa dan 1 anak**, durasi contoh 60 menit untuk destinasi biasa, serta estimasi bus 120 menit dan perahu 15 menit. Pemetaan tarif Jamboree menggunakan kategori usia masing-masing; anak tidak otomatis mendapat tarif pelajar/gratis. Pada contoh 7 Desember, pencarian 6.320 urutan menghasilkan 1.378 paket layak, 355 belum pasti, dan 4.587 tidak layak; pasangan Kenjeran–Museum H.O.S. Tjokroaminoto termasuk paket layak dengan tiket kelompok Rp30.000. Hasil bergantung pada sumber yang tersimpan serta estimasi titik POI; pintu masuk masih perlu diperiksa.

Pelengkapan dari sumber tersimpan dicatat pada `data/verification/pelengkapan-2026-12-01.json`: tarif Senin Siola, akses kursi roda Museum Olahraga menurut OSM, serta ketentuan pembukaan penjualan bus/perahu. Ketentuan penjualan belum menjadi pemeriksaan otomatis. Mesin melaporkan jadwal dan durasi yang sama-sama belum diketahui dalam satu evaluasi.

Setelah mengubah JSON sumber, hasilkan ulang fakta aplikasi:

```bash
python -m scripts.convert_facts --input data/kb-nyata.json --output kb/facts.pl
```

`kb/facts.pl` berisi fakta aplikasi hasil konversi. Pengujian Prolog memakai `kb/facts_simulate.pl` tersendiri. Bridge Python membuat fakta sementara dari KB yang dipilih sehingga tidak menimpa kedua berkas tersebut.

## Pengujian

```bash
python -B -m unittest discover -s tests -v
swipl -q -s tests/test_rules.pl -g run_tests -t halt
python -m scripts.evaluate_cq --output output/evaluasi-cq.json
```

Tersedia 114 tes Python dan 50 tes Prolog. Skrip evaluasi menjalankan 8 skenario kemampuan CQ pada simulasi, melaporkan CQ4 hujan/malam pada data nyata, serta kesiapan data nyata. CQ1/CQ2 memakai query destinasi tunggal; CQ1 memakai mode jadwal tanpa durasi, CQ2 memakai mode kunjungan dengan durasi. Skenario lain mencakup alternatif indoor saat hujan, penolakan jadwal malam yang sudah tutup, alasan peringkat, dan evaluasi ulang usulan anggaran. Lulus simulasi tidak membuktikan seluruh CQ sudah terjawab pada data nyata.

## Pembagian dan panduan

| Anggota | Tanggung jawab |
|---|---|
| Hazza | Aturan, perhitungan, status, peringkat, penjelasan, dan pengujian penalaran |
| Faqih | Data destinasi, jadwal, tarif, fasilitas, lokasi, sumber, dan fakta hasil konversi |
| Azhar | Kandidat, bridge, pengambilan waktu perjalanan, terminal, dan integrasi |

- [Seluruh destinasi portal dan contoh permintaan](docs/katalog-portal.md)
- [Verifikasi sumber, tarif, jadwal, dan koordinat](docs/verifikasi-data.md)
- [Mulai integrasi dan pekerjaan data tersisa](docs/mulai-integrasi.md)
- [Petunjuk file dan folder](docs/petunjuk-pengerjaan.md)
- [Struktur proyek](docs/struktur-proyek.md)
- [Panduan aturan](docs/mulai-aturan.md)
- [Model data](model-data.md), [kontrak modul](kontrak-modul.md), dan [aturan/CQ](aturan-dan-cq.md)

Laporan status terbaru: [laporan proyek 15 Desember 2026](docs/laporan-proyek-2026-12-15.pdf) dan [laporan progres 15 Desember 2026](docs/laporan-progres-2026-12-15.pdf).

Target akuisisi 10–15 destinasi merupakan rencana tim. Acuan minimal fakta/instance dalam tugas tidak berarti wajib mempunyai 50 destinasi; hitung fakta bermakna dan dokumentasikan evaluasinya dalam laporan.
