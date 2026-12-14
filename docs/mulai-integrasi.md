# Menjalankan integrasi dan melengkapi data nyata

Python–Prolog, pembentukan paket, peringkat, usulan, pengambilan OSRM, dan penyimpanan hasil sudah terhubung. Perintah berikut dijalankan dari folder utama di terminal VS Code.

## Coba alur yang sudah mempunyai jawaban acuan

```bash
python -m src.main --recommend --format text
python -m src.main --evaluate --route SIM_A SIM_B --format text
```

Simulasi SIM_A → SIM_B menghasilkan layak, tiket Rp60.000, dan tiba di titik akhir pukul 11.35. Pencarian seluruh paket dua destinasi menilai 12 kandidat: 4 layak, 5 belum pasti, dan 3 tidak layak. Paket peringkat pertama SIM_C → SIM_B memiliki tiket Rp50.000 dan selesai 11.30.

## Coba seluruh data portal

```bash
python -m src.main --recommend --kb data/kb-nyata.json --request data/permintaan-portal.json --format text --output output/hasil-portal.json
```

Seluruh 14 pilihan tiket portal sudah dipetakan ke 13 destinasi unik. Tiket Jamboree dewasa dan anak merupakan satu tempat. Rincian sumber, kategori, dan keterbatasan ada di [panduan katalog](katalog-portal.md).

Contoh terpisah bertanggal 7 Desember 2026 memakai dua wisatawan WNI umum, mulai/akhir LOC001, dua destinasi, dan durasi rencana 60 menit per tempat biasa. Bus dan perahu memakai estimasi 120 menit dan 15 menit dari sumber resmi/berita; durasi Desember belum dikonfirmasi. Durasi contoh merupakan input rencana, bukan ketentuan resmi destinasi. `data/permintaan-nyata.json` milik pengguna dipertahankan; pilih berkas itu melalui --request jika ingin memakai rencana sendiri.

Pencarian contoh seluruh portal menilai 6.320 urutan: 1.378 layak, 355 belum pasti, dan 4.587 tidak layak. Pasangan Kenjeran–Museum H.O.S. Tjokroaminoto termasuk paket layak dengan tiket kelompok Rp30.000. Urutan Kenjeran dahulu selesai 11.02 berdasarkan estimasi titik POI; pintu masuk tetap perlu diperiksa.

## Pekerjaan data yang masih perlu dilakukan

| Data | Tindakan tim |
|---|---|
| Koordinat Jamboree sudah terisi | Titik POI -7.3198122, 112.7187174 telah dicocokkan melalui Google Maps; verifikasi pintu masuk kendaraan sebelum pemakaian lapangan. |
| Titik akses | Koordinat POI/pusat bangunan belum membuktikan pintu masuk kendaraan atau dermaga. Periksa lalu ambil ulang bila berubah. |
| Jadwal | Portal membatasi tanggal yang tersedia. Data di luar jangka sesi dan pesan tiket online sementara tutup tidak otomatis berarti tutup fisik. |
| Fasilitas | Lengkapi bukti atribut yang masih null. Toilet disabilitas tidak otomatis membuktikan seluruh lokasi dapat diakses kursi roda. |
| Tarif khusus | Periksa bukti pelajar dan kategori usia Jamboree; WNI umum tidak otomatis dewasa. Tarif Senin Museum Pendidikan tidak diisi karena tidak tercantum. |
| Bus/perahu | Periksa sesi keberangkatan, durasi, registrasi, HTM tambahan, serta kondisi air/cuaca. Jam umum bukan durasi aktivitas. |
| Input lama | Tambahkan durasi rencana untuk destinasi baru atau gunakan contoh permintaan-portal.json; jangan menganggap durasi yang belum diisi bernilai nol. |

Pemetaan kategori tarif pada contoh bukan bukti kelayakan tarif pelajar, usia, atau tarif khusus. Ketentuan pendaftaran tetap ditampilkan untuk ditinjau manusia.

## Memperbarui perjalanan dan fakta

Matriks aktif memuat 10.100 pasangan dan seluruhnya memiliki estimasi OSRM, termasuk 200 pasangan yang melibatkan lokasi Jamboree. Koordinat saat ini berupa titik POI/pusat bangunan, belum bukti pintu masuk kendaraan. Pengambilan berikutnya dilakukan setelah titik akses ditinjau:

```bash
python -m scripts.collect_travel_times --kb data/kb-nyata.json --output output/kb-dengan-travel-times.json --travel-output output/travel_times.json
```

Bundle untuk Faqih berisi `sources` dan `travel_times`. Gabungkan keduanya ke JSON terbaru berdasarkan ID dan pasangan lokasi–moda. Jika memakai `--write-kb`, skrip memperbarui KB masukan langsung. Pengambilan gagal tidak menghapus estimasi lama yang sudah diketahui. Jika koordinat berubah, arsipkan dan keluarkan perjalanan terkait dari salinan KB kerja sebelum mengambil ulang; estimasi untuk titik lama tidak boleh dianggap berlaku pada titik baru.

Setelah perubahan JSON:

```bash
python -m scripts.convert_facts --input data/kb-nyata.json --output kb/facts.pl
```

## Memeriksa hasil

```bash
python -B -m unittest discover -s tests -v
swipl -q -s tests/test_rules.pl -g run_tests -t halt
python -m scripts.evaluate_cq --output output/evaluasi-cq.json
```

Hasil acuan saat perbaikan: 109 tes Python, 50 tes Prolog, dan 8/8 skenario CQ simulasi lulus. CQ1/CQ2 sudah berupa query destinasi tunggal: CQ1 memakai mode `schedule` (jadwal buka tanpa mewajibkan durasi), CQ2 memakai mode `visit` (kunjungan dengan durasi). Alternatif hujan, batas jadwal malam, alasan peringkat, dan evaluasi ulang usulan anggaran sudah diuji. Hasil simulasi belum membuktikan semua CQ pada data nyata.

## Pembagian pekerjaan berikutnya

- Faqih melengkapi fakta dan bukti sumber, kemudian mengonversikan JSON ke Prolog.
- Hazza meninjau syarat tarif serta hasil layak/tidak layak/belum pasti pada data yang diperbarui.
- Azhar memeriksa titik perjalanan, memperbarui estimasi setelah koordinat benar, dan menjaga alur CLI.

Usulan perubahan merupakan alternatif untuk kandidat tertentu. Masukkan perubahan ke salinan permintaan dan jalankan ulang; jangan menyatakan usulan sudah memenuhi semua aturan sebelum diperiksa.

## Tampilan ringkas dan pemeriksaan CQ1/CQ2

```bash
python -m src.main --recommend --format text --top 3
python -m src.main --recommend --format text --verbose
python -m src.main --filter-destinations --categories alam budaya --filter-mode schedule --format text
python -m src.main --filter-destinations --categories edukasi kuliner --filter-mode visit --format text
```

Untuk query dengan data nyata, tambahkan `--kb data/kb-nyata.json`. Mode `schedule` hanya memeriksa status jadwal buka pada tanggal (CQ1) sehingga durasi rencana tidak diwajibkan; mode `visit` memeriksa kunjungan dengan durasi (CQ2); mode `auto` memilih menurut ketersediaan durasi. Query destinasi memakai fasilitas, batas tiket, dan durasi dari berkas permintaan; ubah permintaan melalui `--request` bila diperlukan. Hasilnya hanya menyatakan kecocokan kunjungan tunggal, dengan cakupan tanpa perjalanan. Harga dan jadwal yang belum tersedia tetap unknown.

CLI memakai `data/permintaan-nyata.json` bila input itu sudah mencakup seluruh destinasi; jika belum, contoh lengkap `data/permintaan-portal.json` dipakai agar demo tidak berakhir "0 layak". `request_warnings` menunjukkan durasi/pemetaan tarif yang belum diisi tanpa mengubah nilainya menjadi angka rekaan.

Keluaran ringkas menggabungkan kebutuhan verifikasi, saran serupa, dan kegagalan per aturan/fakta. Rincian seluruh kandidat dan sumber tersedia lewat --verbose; --top hanya membatasi tampilan. Koordinat identik dan titik akses yang secara eksplisit belum diverifikasi ditandai untuk ditinjau. Peringatan tidak mengubah angka estimasi atau menciptakan titik masuk rekaan.
