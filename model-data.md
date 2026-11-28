# Model Pengetahuan dan Kamus Data

Model mengikuti tujuh entitas dalam proposal. Rekaman lokasi dan sumber membantu penyimpanan serta penelusuran data; keduanya tidak mengubah kewajiban domain proposal atau mewajibkan ontologi tertentu.

## Entitas dan hubungan

| Entitas proposal | Relasi dan isi |
|---|---|
| Tempat Pariwisata | Memiliki kategori, lokasi, fasilitas, metode pembayaran, jadwal, dan tarif |
| Wisatawan | Memiliki minat, jumlah menurut kategori tarif, serta kebutuhan wajib |
| Waktu Akses Tempat Pariwisata | Berlaku untuk destinasi dan tanggal atau pola hari tertentu; dapat memiliki beberapa sesi |
| Tarif Tiket | Berlaku untuk destinasi, kategori pengunjung, tanggal atau pola hari, dan syarat khusus |
| Perjalanan Antar Lokasi | Menghubungkan dua lokasi secara berarah menurut moda |
| Rencana Perjalanan | Menghubungkan profil wisatawan, tanggal, anggaran, titik awal/akhir, dan batas waktu |
| Paket Wisata | Memuat urutan dan jadwal hasil perhitungan, biaya, status, serta penjelasan |

Alur relasinya: rencana menggunakan profil wisatawan; paket dibentuk untuk rencana; paket mengunjungi destinasi secara berurutan; setiap destinasi memiliki jadwal dan tarif; perpindahan menggunakan fakta perjalanan antarlokasi.

## Konvensi bersama

- Semua ID berupa string stabil. Nama destinasi bukan ID dan tidak digunakan sebagai kunci penggabungan.
- Biaya berupa integer rupiah. Durasi berupa integer menit.
- Waktu dalam perhitungan berupa menit sejak 00.00 waktu Asia/Jakarta, antara 0 dan 1439. Contoh 08.30 = 510. Perjalanan lintas tengah malam belum dicakup versi awal.
- Tanggal memakai YYYY-MM-DD. Hari diturunkan dari tanggal, bukan diisi ulang dengan nilai yang bisa bertentangan.
- Koordinat disimpan terpisah sebagai latitude dan longitude. Pengubahan ke urutan longitude,latitude dilakukan pada adaptor OSRM.
- null berarti belum diketahui; false berarti ada bukti negatif; 0 berarti nilai nol yang diketahui. Daftar kosong hanya berarti tidak ada jika kelengkapan daftarnya sudah terverifikasi.
- Tidak ada tarif, jadwal, fasilitas, atau rute tidak otomatis berarti gratis, tutup, tidak tersedia, atau tidak dapat dijangkau. Periksa kelengkapan dan sumbernya.
- Setiap rekaman fakta memiliki id dan source_ids. Untuk sumber berbeda pada satu objek, gunakan atribut field_sources yang memetakan nama atribut ke daftar ID sumber; atribut yang tidak tercakup field_sources menggunakan source_ids. Konflik yang belum diselesaikan dicatat dan diperlakukan sebagai belum pasti untuk penalaran yang bergantung padanya.

## Koleksi fakta

| Koleksi | Atribut pokok | Ketentuan |
|---|---|---|
| sources | id, kind, url, retrieved_at, verification_status, notes | kind berupa resmi, komunitas, estimasi, asumsi, atau simulasi |
| locations | id, name, latitude, longitude, source_ids | Titik awal/akhir dapat berupa lokasi yang bukan destinasi |
| destinations | id, name, location_id, categories, setting, facilities, payment_methods, payment_methods_complete, source_ids | setting berupa indoor, outdoor, mixed, atau null |
| schedules | id, destination_id, date, day_of_week, valid_from, valid_until, status, windows, complete, source_ids | Satu rekaman contoh memakai tanggal tertentu; pola berulang dapat memakai day_of_week dan masa berlaku |
| tariffs | id, destination_id, visitor_category, date, day_of_week, valid_from, valid_until, amount_rp, conditions, source_ids | amount_rp dapat 0 atau null; syarat tarif khusus harus dibuktikan |
| travel_times | id, origin_id, destination_id, mode, status, duration_min, source_ids | status berupa estimated, unreachable, atau unknown; unknown tidak boleh diartikan durasi 0 |

Rekaman jadwal dengan tanggal spesifik menggantikan pola mingguan untuk tanggal itu. Beberapa sesi disimpan di windows sebagai pasangan open_min dan close_min. complete=true berarti daftar sesi telah lengkap untuk ruang berlaku rekaman. status=closed dengan windows=[] merupakan penutupan yang diketahui; tidak adanya rekaman jadwal merupakan informasi belum diketahui. Rancangan ini belum memasukkan aturan last entry yang berbeda dari jam tutup; tambahkan atribut dan aturan jika ketentuan destinasi membutuhkannya.

Tarif yang cocok harus ditentukan dari tanggal, kategori, dan conditions. Dua tarif cocok dengan harga berbeda tanpa aturan prioritas tidak boleh dipilih secara acak. Statusnya belum dapat dipastikan sampai konflik diselesaikan.

## Profil dan rencana perjalanan

| Atribut permintaan | Arti |
|---|---|
| schema_version, request_id | Versi format dan identitas permintaan |
| date, start_location_id, end_location_id | Tanggal dan titik perjalanan |
| departure_min, deadline_min | Waktu berangkat dan batas tiba di titik akhir |
| destination_count | Tepat 2 atau 3 destinasi berbeda |
| mode | Mobil pada versi awal |
| visitor_counts | Daftar visitor_category dan count, bilangan bulat tidak negatif; total minimal satu |
| available_payment_methods | Metode pembayaran yang dapat digunakan wisatawan |
| budget_total_tickets_rp | Batas biaya tiket seluruh wisatawan, bukan biaya per orang |
| preferred_categories | Minat yang digunakan untuk membandingkan paket layak |
| required_categories | Kategori yang wajib tercakup dalam paket |
| distinct_category_assignment | Jika true, setiap destinasi harus dapat dipasangkan dengan kategori berbeda yang dimilikinya |
| required_facilities | Fasilitas yang wajib ada pada setiap destinasi dalam paket |
| max_ticket_per_person_rp | Batas tiket pada masing-masing destinasi untuk setiap kategori wisatawan yang digunakan; null berarti tidak diminta |
| max_interdestination_travel_min | Batas setiap perjalanan antara dua destinasi; tidak mencakup titik awal/akhir |
| max_visit_duration_min | Batas durasi per destinasi; null berarti tidak diminta |
| weather, avoid_outdoor_when_raining | Kondisi dan pilihan pengguna menghindari destinasi outdoor saat hujan |
| visit_durations | Durasi rencana per destinasi; harus tersedia untuk kandidat yang dinilai |

visitor_counts menggambarkan kategori tarif yang sah untuk wisatawan, bukan mengasumsikan semua anak mendapat tarif pelajar. Untuk data nyata, dokumentasikan pemetaan ke kategori masing-masing destinasi dan bukti persyaratan tarif khusus. Kategori simulasi umum dan pelajar hanya menyederhanakan contoh.

Fasilitas ramah_anak merupakan atribut yang membutuhkan kriteria dan sumber yang jelas; jangan menyimpulkannya hanya dari kategori edukasi. Untuk query berdiri sendiri seperti CQ1 atau CQ2, profil dan batasan yang sama dapat digunakan pada penyaringan destinasi tanpa harus membentuk paket.

## Batasan data contoh

examples/kb-simulasi.json memuat empat destinasi rekaan dan satu titik awal/akhir. Seluruh tarif, jadwal, fasilitas, dan durasi perjalanan merupakan simulasi. Koordinat sengaja null agar tidak dianggap koordinat destinasi nyata atau dipakai meminta rute OSRM. Sumber SIM_001 menyatakan asal simulasi tersebut.

## Akuisisi data nyata

1. Ambil identitas, tarif, jadwal, pembayaran, dan ketentuan yang tersedia dari Portal Tiket Wisata Surabaya serta situs resmi destinasi.
2. Catat URL halaman detail dan tanggal pengambilan untuk setiap fakta. Simpan informasi belum diketahui secara eksplisit.
3. Cocokkan identitas dan lokasi melalui Wikidata, DBpedia, atau OSM ketika tersedia. Nama saja belum cukup untuk menyatakan objek sama.
4. Tandai koordinat sebagai titik masuk yang diverifikasi bila akan dipakai menghitung perjalanan. Titik tengah objek pada peta belum tentu pintu masuknya.
5. Setelah koordinat tersedia, peroleh matriks perjalanan berarah melalui OSRM. Simpan moda, sumber, tanggal pengambilan, dan aturan pembulatan. Untuk detik ke menit gunakan pembulatan ke atas secara konsisten.
6. Durasi kunjungan yang tidak bersumber diperlakukan sebagai masukan rencana atau asumsi berlabel. Jangan mengubahnya menjadi fakta resmi.

Pengayaan dapat dikerjakan kemudian jika endpoint tidak tersedia; integrasi awal memakai data simulasi yang sama untuk seluruh anggota.

