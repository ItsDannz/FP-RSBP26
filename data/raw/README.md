# Menyimpan Bahan Sumber Asli

Faqih menyimpan bahan sumber sebelum informasinya diseragamkan ke data/kb-nyata.json. Contohnya adalah ekspor JSON/CSV, salinan halaman destinasi, PDF, atau screenshot yang menunjukkan tarif dan ketentuan.

Gunakan nama yang mudah ditelusuri, misalnya SRC001_2026-11-28_tarif.html. Catat URL asli dan tanggal pengambilan pada rekaman sources dengan ID SRC001. Jika sumber diperiksa lagi pada tanggal berbeda, simpan versi baru agar perubahan dapat ditelusuri.

Pertahankan isi sumber apa adanya. Perbaikan kategori, satuan, atau struktur dilakukan pada kb-nyata.json. Jika tidak ada berkas yang diunduh, URL halaman detail dan tanggal pengambilan tetap dicatat pada sources; tidak perlu membuat salinan sumber rekaan.

## Berkas verifikasi 1 Desember 2026

- `SRC002_2026-11-29_Destinasi.csv`: data asli Faqih, dipertahankan tanpa perubahan. Isinya identik byte demi byte dengan anggota `tourism_with_id.csv` dalam `kaggle-indonesia-tourism.zip`; metadata dataset tersimpan di `kaggle-dataset-metadata.json`. Dataset terakhir diperbarui 2021 dan dipakai untuk titik POI, bukan tarif terkini.
- `SRC010_...html`: daftar harga resmi per hari dan kategori.
- `SRC011_...html` sampai `SRC013_...html`: halaman detail Tugu Pahlawan, Museum Sepuluh Nopember, dan Museum Surabaya.
- `SRC014_...sessions.json`, `SRC015_...sessions.json`, `SRC016_...sessions.json`: masing-masing tujuh respons API sesi bertanggal 1–7 Desember untuk ketiga destinasi. Metadata URL, waktu pengambilan, status HTTP, dan SHA-256 berada pada berkas berakhiran `.metadata.json`.
- `portal-destination-show.js`: skrip publik halaman destinasi sebagai rujukan penggunaan endpoint sesi; bukan kode program proyek.
- `OSRM_2026-12-01_travel_times.json`: snapshot **bundle yang sudah dinormalisasi** dari pengambilan ulang OSRM; bukan respons matriks detik mentah. Sumbernya mencantumkan URL matriks, waktu pengambilan, dan koordinat yang digunakan. Angka merupakan estimasi mobil tanpa lalu lintas langsung.
- `kb-sebelum-verifikasi-2026-12-01.json`: arsip KB sebelumnya, termasuk jadwal, klaim fasilitas, dan perjalanan sebelum koreksi. Arsip ini tidak dimuat sebagai fakta aktif.

`local_file` pada sumber dihitung relatif terhadap folder `data/`. `sha256` mengacu pada isi berkas tersebut. Laporan keputusan kurasi berada pada `data/verification/2026-12-01.json`; panduan pembacaan sumber berada pada `docs/verifikasi-data.md`.

## Perluasan seluruh portal

- `portal-2026-12-01-home.html` menyimpan semua 14 kartu tiket yang terlihat pada beranda.
- `PORTAL_<slug>_2026-12-01.html` menyimpan halaman detail masing-masing pilihan; `PORTAL_price-list_2026-12-01.html` daftar harga lengkap.
- `PORTAL_<api-id>_<YYYYMMDD>_sessions.json` menyimpan respons tanggal 1–9 Desember untuk 14 pilihan. Respons `rc=ERR_BAD_REQUEST` dengan `data=null` merupakan bukti tanggal belum tersedia pada API, bukan bukti tutup.
- `PORTAL_osm-pois_2026-12-01.json` memuat POI OSM hasil Overpass. Hanya elemen yang identitasnya dicocokkan dalam laporan verifikasi digunakan sebagai lokasi.
- `PORTAL_kenjeran-sisparnas_2026-12-01.html` dan `PORTAL_hos-sisparnas_2026-12-01.html` merupakan profil pemerintah yang dipakai untuk titik peta dan atribut yang disebutkan. Titik Ebuilding Kenjeran tidak dipakai karena koordinat peta tidak konsisten dengan wilayah/alamat objek.
- `PORTAL_OSRM_2026-12-01_travel_times.json` adalah snapshot bundle perjalanan yang dinormalisasi setelah perluasan lokasi, bukan respons detik mentah.
- `kb-sebelum-perluasan-portal-2026-12-01.json` mempertahankan KB tiga destinasi sebelum perluasan.

Metadata setiap tangkapan HTTP berada di berkas `.metadata.json`; keputusan pemetaan berada di `data/verification/portal-2026-12-01.json`. Pencarian Wikidata/Nominatim yang tidak menemukan objek tidak dipromosikan menjadi sumber koordinat aktif.

## Koordinat Jamboree

`MAPS_JAMBOREE_2026-12-01.json` menyimpan catatan pengamatan **kartu tempat publik** di Google Maps: nama, jenis kolam renang, wilayah, situs resmi, Plus Code, tautan tempat, dan koordinat POI. Berkas ini bukan respons Google Places API atau salinan seluruh halaman akun pengguna. Tidak ada status HTTP yang diasumsikan dari pengamatan UI.

`OSRM_JAMBOREE_2026-12-01_travel_times.json` menyimpan bundle normalisasi pengambilan ulang matriks setelah koordinat LOC014 terisi. Bundle lama tetap dipertahankan untuk riwayat. Keputusan sumber dan hasil 26 pasangan yang sebelumnya unknown dicatat pada `data/verification/jamboree-2026-12-01.json`.
