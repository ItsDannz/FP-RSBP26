# Seluruh destinasi pada portal Tiket Wisata Surabaya

Snapshot 1 Desember 2026 memuat **14 pilihan tiket yang dipetakan ke 13 destinasi unik**. Semua kartu yang terlihat pada [beranda portal](https://tiketwisata.surabaya.go.id/) masuk ke `data/katalog-portal.json` dan mempunyai ID pada `data/kb-nyata.json`. Dua tiket Jamboree dewasa/anak adalah satu tempat dengan kategori tarif berbeda.

Ini cakupan seluruh pilihan pada snapshot portal, bukan daftar seluruh objek wisata Kota Surabaya. Data yang tidak dipublikasikan tetap belum diketahui.

| ID | Destinasi | Keterangan |
|---|---|---|
| DEST001 | Monumen Tugu Pahlawan | ID dan fakta awal dipertahankan; identitas diperkaya |
| DEST002 | Museum Sepuluh Nopember | ID dan fakta awal dipertahankan; identitas diperkaya |
| DEST003 | Museum Surabaya Gedung Siola | ID dan fakta awal dipertahankan; identitas diperkaya |
| DEST004 | Taman Hiburan Pantai Kenjeran | Tarif hari biasa dan akhir pekan berbeda |
| DEST005 | Museum Dr. Soetomo | Tetap masuk katalog meskipun sesi portal tutup |
| DEST006 | Museum Pendidikan | Tidak mengarang tarif Senin yang tidak tercantum |
| DEST007 | Museum H.O.S. Tjokroaminoto | Sesi tanggal 7 Desember yang tersedia hanya 10.00–12.00 |
| DEST008 | Museum W.R. Soepratman | Tetap masuk katalog meskipun sesi portal tutup |
| DEST009 | Museum Olahraga | Nominal WNA dan WNI dipisahkan |
| DEST010 | Bus SSCT – Balai Pemuda | Aktivitas pulang-pergi, memerlukan durasi dan sesi khusus |
| DEST011 | Perahu Kalimas Taman Prestasi–Monkasel | Aktivitas pulang-pergi, bergantung debit air/cuaca |
| DEST012 | Rumah Kelahiran Bung Karno | Kategori tarif serta sesi bertanggal dicatat |
| DEST013 | Jamboree Playland | Dua kartu tiket menjadi satu destinasi; koordinat POI sudah dicocokkan ke peta |

## Isi data dan sumber

KB aktif berisi **80 destinasi**: 13 destinasi portal, 17 destinasi kuliner, 41 destinasi CSV, dan 9 destinasi Jadesta. Terdapat 101 lokasi termasuk titik awal, 2.122 rekaman jadwal, 457 tarif, 355 sumber, dan 10.100 pasangan perjalanan berarah. Seluruh pasangan sudah mempunyai estimasi OSRM setelah koordinat Jamboree diperbarui. Tarif disimpan per tanggal dan kategori; banyak rekaman tidak berarti banyak destinasi baru.

Data setiap tempat meliputi nama, alamat, deskripsi ringkas, kategori hasil kurasi, setting bila dapat ditentukan, fasilitas yang disebutkan, pembayaran, ketentuan, jam umum halaman, serta sumber. Kategori dan setting merupakan kurasi dari jenis/deskripsi tempat, bukan klaim klasifikasi baku portal.

Tarif didahulukan dari API khusus tanggal jika tersedia, kemudian daftar harga resmi pada hari terkait. Perbedaan nominal tetap dicatat pada `data/verification/portal-2026-12-01.json`. Contohnya, WNA umum Museum H.O.S. Tjokroaminoto pada API Rp15.000 sementara daftar umum Rp5.000; KB memakai nilai khusus tanggal. Tarif Kenjeran hari biasa Rp10.000 dan akhir pekan Rp15.000. Tarif pelajar gratis tetap memerlukan bukti persyaratan. Diskon rombongan Kenjeran tidak dihitung karena besar diskon tidak disebutkan.

Koordinat destinasi baru berasal dari elemen OpenStreetMap yang dicocokkan, profil resmi Sisparnas, atau pin POI Jamboree di Google Maps. Titik Kenjeran Park/Pantai Ria tidak dipakai menggantikan THP Kenjeran. Titik POI atau pusat bangunan belum membuktikan pintu masuk kendaraan. Bukti identitas, elemen OSM, URL profil, waktu pengambilan, dan hash berkas disimpan agar dapat ditinjau Faqih dan Azhar.

## Arti status dan tanggal

- `published_hours` merekam label jam umum halaman. Inferensi tetap memakai `schedules` per tanggal.
- Jadwal yang tidak tersedia pada API menjadi `status=null`, `complete=false`, bukan tutup. Portal umumnya baru menyediakan pekan 1–7 Desember; bus, perahu, dan tiket Jamboree mempunyai jangka sesi lebih pendek. Respons 8/9 Desember yang tidak tersedia tidak dijadikan jadwal baru.
- Pesan **“Tiket Online sedang Tutup”** dengan sesi yang masih berstatus buka tidak diperlakukan sebagai bukti tutup fisik. Empat rekaman memuat pesan seperti itu; statusnya ditandai unknown dan status penjualan disimpan pada `ticket_sales_status`.
- Setelah pemisahan tersebut, terdapat 20 rekaman jadwal unknown. Rekaman tutup lain tetap mengikuti status kunjungan portal untuk tanggal terkait; jangan menyimpulkan penutupan permanen kawasan fisik.
- Menambahkan semua destinasi tidak membuat data berlaku untuk semua tanggal. Pemeriksaan tanggal lain tetap membutuhkan sumber baru.

## Menjalankan contoh seluruh portal

Input pengguna `data/permintaan-nyata.json` dipertahankan. Contoh baru `data/permintaan-portal.json` menyalin profil tersebut dan menambahkan durasi rencana 60 menit untuk tempat biasa. Durasi ini **contoh untuk ditinjau wisatawan**, bukan durasi resmi. Durasi bus dan perahu memakai estimasi 120 menit dan 15 menit dari sumber resmi/berita; durasi Desember belum dikonfirmasi.

```bash
python -m src.main --recommend --kb data/kb-nyata.json --request data/permintaan-portal.json --format text
python -m src.main --recommend --kb data/kb-nyata.json --request data/permintaan-portal.json --format text --verbose
```

Pada contoh **7 Desember 2026**, **1 dewasa dan 1 anak WNI** pada profil contoh berbasis konfirmasi pengguna (artefak wawancara belum diarsipkan), waktu 08.30–13.00, anggaran tiket Rp100.000, dan batas antardestinasi 20 menit, pencarian memeriksa seluruh 6.320 urutan: **1.378 layak, 355 belum pasti, 4.587 tidak layak**. Salah satu pasangan layak adalah Kenjeran dan Museum H.O.S. Tjokroaminoto, total tiket kelompok Rp30.000. Urutan Kenjeran dahulu selesai 11.02 berdasarkan estimasi titik POI yang tersimpan. Hasil tersebut berlaku dalam model dan snapshot, dengan peringatan verifikasi akses tetap ditampilkan.

Contoh terpisah diperlukan karena input pengguna lama belum berisi durasi untuk sepuluh destinasi tambahan. CLI kini memilih contoh portal secara otomatis bila input pengguna belum mencakup seluruh destinasi; `--request` tetap memaksa pilihan. Menjalankan input lama tetap sah, tetapi informasi rencana yang belum diisi dapat membuat kandidat baru belum pasti dan ditandai `request_warnings`.

## Tarif Jamboree dan aktivitas transportasi

Jamboree memakai `wni_dewasa`, `wna_dewasa`, `wni_anak`, dan `wna_anak`. Contoh portal kini mempunyai dua kelompok, masing-masing satu orang, dengan pemetaan `DEST013` ke `wni_dewasa` dan `wni_anak`. Pada tempat lain kedua kelompok secara eksplisit memakai tarif umum. Konfirmasi anak tidak membuktikan status pelajar atau syarat tiket gratis; batas usia tiket tetap perlu dikonfirmasi kepada pengelola.

Tiket dewasa Rp20.000 dan anak Rp5.000 mengikuti kartu masing-masing; subtotal satu dewasa dan satu anak adalah **Rp25.000**. Tarif ini sudah terbaca, tetapi jadwal bersama hanya memakai sesi yang sama pada kedua varian; perbedaan atau tanggal yang belum tersedia tetap unknown. Ini pendekatan konservatif sampai model mendukung pemilihan sesi menurut kategori usia.

Bus dan perahu telah masuk KB, tetapi belum boleh dinyatakan layak hanya berdasarkan jam umum. Bus memerlukan pemeriksaan registrasi 30 menit sebelum keberangkatan, lama tur, rute Desember, dan HTM tambahan. Perahu memerlukan durasi aktivitas serta konfirmasi air/cuaca. Ketentuan disimpan sebagai catatan; mesin belum mengevaluasi seluruh persyaratan aktivitas tersebut secara otomatis. Contoh membiarkan durasinya belum diketahui.

## Berkas dan pembagian tinjauan

| Berkas | Isi / penanggung jawab |
|---|---|
| `data/kb-nyata.json` | Fakta aktif, ditinjau Faqih |
| `data/katalog-portal.json` | Pemetaan 14 kartu ke 13 destinasi dan jejak respons API, ditinjau Faqih |
| `data/verification/portal-2026-12-01.json` | Konflik sumber, pencocokan lokasi, serta informasi belum diketahui |
| `data/raw/PORTAL_*` | Salinan sumber dan metadata pengambilan |
| `data/permintaan-portal.json` | Contoh masukan rencana untuk semua destinasi, ditinjau wisatawan dan Azhar |
| `output/travel_times.json` | Bundle matriks; Azhar memeriksa titik akses dan mengambil ulang bila berubah |
| `kb/facts.pl` | Konversi JSON untuk aplikasi; Hazza meninjau hasil inferensi |
| `tests/test_portal_catalog.py` | Cakupan kartu, sumber, kategori tarif, tanggal unknown, matriks, dan keputusan Prolog |

Validasi perubahan: 109 tes Python, 50 tes Prolog, dan delapan skenario CQ simulasi. Hasil simulasi tidak membuktikan semua pertanyaan proposal sudah terjawab pada data nyata.

## Pembaruan koordinat Jamboree

LOC014 kini berisi latitude **-7.3198122**, longitude **112.7187174**. Pin yang dipilih adalah Jamboree Playland kategori kolam renang dengan tautan situs resmi tiketwisata.surabaya.go.id dan wilayah Karah, Jambangan. Hasil kuliner serta hasil tanpa ulasan di Gunungsari tidak digunakan. Koordinat berasal dari parameter tempat `!3d`/`!4d`, bukan pusat kamera peta `@lat,lon`.

Sumber `SRC_MAPS_JAMBOREE_20261201` menyimpan tautan dan catatan pengamatan kartu tempat publik pada `data/raw/MAPS_JAMBOREE_2026-12-01.json`. Laporan pembaruan dan 26 perjalanan terkait berada di `data/verification/jamboree-2026-12-01.json`. `data/verification/portal-2026-12-01.json` tetap menjadi catatan snapshot sebelum koordinat ini ditemukan.

Setelah mengambil ulang matriks, tidak ada lagi rute OSRM berstatus unknown. `access_point_verified` tetap false karena pin tempat belum membuktikan pintu masuk/parkir kendaraan. Pembaruan koordinat tidak membuktikan jadwal Jamboree. Pemetaan tarif usia selanjutnya dilengkapi berdasarkan konfirmasi pengguna sebagaimana dijelaskan di atas.

## Pelengkapan dari sumber yang sudah tersedia

Laporan `data/verification/pelengkapan-2026-12-01.json` mencatat tambahan berikut.

- **Siola pada Senin 7 Desember:** empat kategori tarif diambil dari bagian Senin pada daftar harga resmi: umum WNI/WNA Rp7.000, pelajar Surabaya Rp0 dengan bukti persyaratan, dan pelajar non-Surabaya Rp3.500. Jadwal tetap tutup. Nilai WNA Rp15.000 dari API 1–6 Desember dipertahankan pada periode itu; tidak diperluas ke tanggal 7. Museum Pendidikan tidak memiliki harga Senin pada daftar tersebut, sehingga tetap belum diketahui.
- **Museum Olahraga:** `facilities.akses_kursi_roda=true` mengacu pada `wheelchair=yes` di OSM way/450529576 yang namanya cocok. Sumber komunitas dan elemen persisnya dicatat. Ini belum merupakan pemeriksaan lapangan atau verifikasi titik masuk kendaraan.
- **Fasilitas tambahan dari snapshot:** `DEST004.facilities.anjungan=true` dari deskripsi portal (“gazebo, anjungan dan musholla”); `DEST013.facilities.taman_sensorik=true` dari deskripsi Jamboree; `DEST009.facilities.tactile_paving=true` dari `tactile_paving=yes` pada OSM way/450529576. Semuanya memakai `field_sources` dan dicatat pada laporan pelengkapan.
- **Aksesibilitas dari sumber resmi/akademik:** `DEST004.facilities.akses_kursi_roda=true` dari jalur landai pintu masuk (artikel Socius) dan toilet disabilitas Sisparnas; `DEST004.toilet_disabilitas`, `DEST007.toilet_disabilitas`, dan `DEST009.toilet_disabilitas` dari Sisparnas. `DEST009.tempat_ibadah` tetap `null` karena dua profil Sisparnas saling bertentangan; `DEST007.akses_kursi_roda` juga tetap `null` karena tidak ditemukan di dataset, web, maupun CRSM. Rincian ada di [facility-2026-12-03.json](../data/verification/facility-2026-12-03.json). `ramah_anak=true` untuk DEST004, DEST007, dan DEST009 memakai bukti media (wahana anak/kunjungan TK/sekolah); ini bukan audit fasilitas, sehingga CQ2 kini punya kandidat DEST004 dan DEST007.
- **Bus:** `booking_policy` menyimpan pembukaan penjualan H-1 pukul 09.00 dan registrasi 30 menit sebelum berangkat, menurut halaman resmi. Durasi tur November tidak dipakai untuk Desember.
- **Perahu:** kebijakan penjualan menyebut pukul 07.50, 12.50, dan 17.50 pada hari kunjungan untuk layanan pagi, siang, dan malam. Rentang layanan bukan durasi satu putaran perahu atau bukti sesi pada tanggal tertentu. Jam umum pada header halaman berbeda dengan rincian layanan, sehingga keduanya tidak diubah menjadi jadwal pasti.

`booking_policy` merupakan metadata sumber. Catatannya diteruskan melalui `registration_notes` pada tarif agar terlihat di terminal; mesin belum memeriksa ketentuan tersebut otomatis. Data sesi 7 Desember untuk bus, perahu, dan Jamboree tetap belum tersedia pada snapshot API yang tersimpan.

`kb/perhitungan.pl` kini menambahkan kekurangan `visit_duration_min` ketika jadwal juga unknown. Penutupan yang sudah terbukti tetap menggugurkan kandidat tanpa meminta durasi tempat tersebut. Jumlah paket tidak berubah hanya karena penjelasan kekurangan menjadi lebih lengkap.

Tinjauan dibagi sesuai tugas: Faqih memeriksa fakta, nominal, fasilitas, dan sumber; Hazza memeriksa perubahan perhitungan dan tes; Azhar memeriksa contoh permintaan serta integrasi terminal. `data/permintaan-nyata.json` tetap dipertahankan; jalankan dengan `--request data/permintaan-portal.json` untuk memakai profil terbaru ini.

## Pemeriksaan ulang jadwal dan perapian hasil

Keempat API untuk 7 Desember telah diminta ulang dan tetap memberikan `ERR_BAD_REQUEST` tanpa data sesi. Halaman detail bus, perahu, dan kedua jenis tiket Jamboree mempunyai teks yang sama dengan snapshot sebelumnya. Bukti terbaru tersedia pada `data/verification/pemeriksaan-jadwal-2026-12-01.json`; jadwal belum dapat dilengkapi sebagai buka/tutup, sedangkan durasi bus/perahu memakai estimasi 120/15 menit.

Tampilan biasa sekarang mendahulukan kekurangan pada kandidat belum pasti, kemudian menampilkan kekurangan tambahan pada kandidat yang sudah gugur. Angka delapan pada tiap kekurangan utama menghitung kandidat belum pasti saja; kekurangan yang sama pada kandidat gugur tersedia pada `--verbose` dan JSON. Tarif Senin Museum Pendidikan dipisahkan karena kandidat yang memakainya sudah gugur oleh jadwal tutup.

Catatan bus/perahu dikonsolidasikan tanpa menghilangkan ketentuan registrasi, biaya tambahan, kembali ke titik awal, masa berlaku rute, atau ketergantungan air/cuaca. Hasil kelayakan tetap 2/18/136. Langkah verifikasi berikutnya dan pembagian tugas tersedia pada [data yang masih perlu dilengkapi](data-belum-lengkap.md).
