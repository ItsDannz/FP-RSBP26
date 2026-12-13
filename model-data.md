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
| schedules | id, destination_id, date, day_of_week, valid_from, valid_until, status, windows, complete, source_ids | Berlaku pada tanggal khusus, pola hari mingguan, atau setiap hari dalam rentang tanggal |
| tariffs | id, destination_id, visitor_category, date, day_of_week, valid_from, valid_until, amount_rp, conditions, registration_notes, source_ids | amount_rp dapat 0 atau null; syarat tarif khusus harus dibuktikan |
| travel_times | id, origin_id, destination_id, mode, status, duration_min, source_ids | status berupa estimated, unreachable, atau unknown; unknown tidak boleh diartikan durasi 0 |

Jadwal dan tarif mendukung tiga bentuk masa berlaku:

- `date` diisi: berlaku khusus pada tanggal tersebut dan diprioritaskan atas pola mingguan maupun rentang tanggal yang cocok.
- `date=null`, `day_of_week` diisi: berlaku pada hari mingguan tersebut, dibatasi `valid_from` dan `valid_until` jika tersedia.
- `date=null`, `day_of_week=null`, sedikitnya satu batas masa berlaku diisi: berlaku setiap hari dalam rentang tersebut. Tanggal awal dan akhir termasuk masa berlaku; batas yang kosong tidak membatasi sisi tersebut.

Jika tanggal, hari, dan kedua batas masa berlaku semuanya kosong, mesin belum dapat menentukan kapan rekaman berlaku. Beberapa sesi disimpan di windows sebagai pasangan open_min dan close_min. complete=true berarti daftar sesi telah lengkap untuk ruang berlaku rekaman. status=closed dengan windows=[] merupakan penutupan yang diketahui; tidak adanya rekaman jadwal merupakan informasi belum diketahui. Rancangan ini belum memasukkan aturan last entry yang berbeda dari jam tutup; tambahkan atribut dan aturan jika ketentuan destinasi membutuhkannya.

Tarif disaring berdasarkan tanggal, kategori, dan conditions. Tarif dengan syarat false dikeluarkan dari pilihan, tanpa menggugurkan tarif lain yang sah. Semua pilihan gagal menghasilkan R02 fail; ada pilihan belum pasti tanpa harga unik yang terbukti menghasilkan unknown. Jika ada pilihan sah dan seluruh harga yang masih mungkin sama serta diketahui, harga tersebut dapat dipakai. Dua harga berbeda yang masih mungkin berlaku tetap dianggap konflik; mesin tidak otomatis memilih promo termurah. Prioritas tanggal khusus terhadap pola mingguan/rentang tetap dipertahankan.

## Profil dan rencana perjalanan

| Atribut permintaan | Arti |
|---|---|
| schema_version, request_id | Versi format dan identitas permintaan |
| date, start_location_id, end_location_id | Tanggal dan titik perjalanan |
| departure_min, deadline_min | Waktu berangkat dan batas tiba di titik akhir |
| destination_count | Tepat 2 atau 3 destinasi berbeda |
| mode | Mobil pada versi awal |
| visitor_counts | Daftar visitor_category dan count, bilangan bulat tidak negatif; total minimal satu; opsional tariff_categories dan condition_evidence |
| available_payment_methods | Metode pembayaran yang dapat digunakan wisatawan |
| budget_total_tickets_rp | Batas biaya tiket seluruh wisatawan, bukan biaya per orang |
| preferred_categories | Minat yang digunakan untuk membandingkan paket layak |
| required_categories | Kategori yang wajib tercakup dalam paket |
| distinct_category_assignment | Jika true, setiap destinasi harus dapat dipasangkan dengan kategori berbeda yang dimilikinya |
| required_facilities | Fasilitas yang wajib ada pada setiap destinasi dalam paket |
| preferred_facilities | Fasilitas yang diinginkan; nilai `null`/tidak ada tidak memblokir kandidat dan hanya dicatat sebagai preferensi |
| max_ticket_per_person_rp | Batas tiket pada masing-masing destinasi untuk setiap kategori wisatawan yang digunakan; null berarti tidak diminta |
| max_total_per_person_rp | Batas kumulatif tiket per orang untuk seluruh destinasi dalam paket; null berarti tidak diminta |
| max_interdestination_travel_min | Batas setiap perjalanan antara dua destinasi; tidak mencakup titik awal/akhir |
| max_visit_duration_min | Batas durasi per destinasi; null berarti tidak diminta |
| weather, avoid_outdoor_when_raining | Kondisi dan pilihan pengguna menghindari destinasi outdoor saat hujan |
| visit_durations | Durasi rencana per destinasi; jika belum tersedia, penilaian waktu kandidat tetap unknown |

visitor_counts menggambarkan kategori tarif yang sah untuk wisatawan, bukan mengasumsikan semua anak mendapat tarif pelajar. Untuk data nyata, dokumentasikan pemetaan ke kategori masing-masing destinasi dan bukti persyaratan tarif khusus. Kategori simulasi umum dan pelajar hanya menyederhanakan contoh.

Fasilitas ramah_anak merupakan atribut yang membutuhkan kriteria dan sumber yang jelas; jangan menyimpulkannya hanya dari kategori edukasi. Query `--filter-destinations` memakai profil yang sama untuk penyaringan destinasi tunggal. Kategori filter diberikan lewat `--categories` dengan makna OR; kategori wajib paket dan aturan urutan/perjalanan tidak diterapkan dalam query ini.

## Pemetaan kategori dan bukti tarif

Setiap entri `visitor_counts` dapat menambahkan:

```json
{
  "visitor_category": "wni_umum",
  "count": 2,
  "tariff_categories": {"DEST001": "umum", "DEST003": "wni_umum"},
  "condition_evidence": {}
}
```

`tariff_categories` memetakan kategori kelompok ke nama tarif yang digunakan tiap destinasi. Tanpa pemetaan, mesin memakai `visitor_category` secara langsung. Tidak ada asumsi otomatis bahwa kategori umum, WNI umum, anak, dan pelajar selalu setara.

`condition_evidence` memetakan kode persis dalam `tariffs[].conditions` menjadi true, false, atau null. Nilai true merupakan pernyataan bahwa syarat telah diperiksa untuk **seluruh wisatawan pada entri kelompok tersebut**; false berarti syarat tidak dipenuhi; tidak diisi/null berarti belum diketahui. Pisahkan kelompok bila kelayakan anggotanya berbeda. Antarmuka ini menyimpan hasil verifikasi manual, bukan memeriksa kartu pelajar atau identitas secara otomatis. Bukti syarat yang lengkap tetap tidak dapat mengganti nominal tarif null dengan angka rekaan.

`registration_notes` adalah daftar teks ketentuan pendaftaran pada rekaman tarif, dengan periode dan sumber yang sama. Catatan ini ditampilkan tetapi tidak dievaluasi sebagai syarat memperoleh harga. Contohnya, kewajiban pendaftaran anak bukan bukti bahwa wisatawan memperoleh tarif pelajar. Harga null tetap belum diketahui meskipun catatan pendaftaran sudah tersedia.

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


## Jejak verifikasi dan koordinat pada KB nyata

Rekaman sumber boleh menambahkan `local_file` (relatif terhadap `data/`), `sha256`, dan `verified_at`. Status sumber berlaku untuk hal yang diperiksa, bukan menjamin semua atribut sebuah destinasi benar. Bukti asal CSV berbeda dari bukti tarif terkini. Riwayat keputusan dan konflik disimpan di `data/verification/`.

Untuk snapshot yang diperbarui, sumber dapat memakai `snapshot_status` (`diperbarui_20261213` atau `tidak_tersedia`), `snapshot_format` (`html_simpan_pengguna`, `pdf_print`, `screenshot_gmaps`, dan sejenisnya), `snapshot_note`, `captured_by` (`pengguna` atau otomatis), `previous_snapshot`, `supplementary_snapshot`, dan `redactions`. `previous_snapshot` menyimpan `local_file`, `sha256`, `retrieved_at`, dan `verification_status` lama; `supplementary_snapshot` menyimpan bukti pendukung. Jika nilai sensitif dihapus dari snapshot, catat nama field-nya di `redactions`, bukan nilai rahasianya. Sumber tanpa snapshot lokal harus memakai `snapshot_status=tidak_tersedia` dan tidak memegang `local_file`/`sha256`.

Lokasi boleh menambahkan `coordinate_type`, `access_point_verified`, dan `coordinate_notes`. Nilai `poi_dataset` dengan `access_point_verified=false` berarti titik objek telah dicocokkan ke dataset, tetapi pintu masuk kendaraan belum diperiksa. Program menampilkan peringatan ini; estimasi OSRM tetap merupakan estimasi terhadap koordinat tersimpan. Mengoreksi koordinat mewajibkan pengambilan ulang perjalanan terkait. Jangan mempertahankan estimasi lama hanya karena ID lokasi tetap sama.

Jadwal snapshot API menggunakan `status_basis=portal_reservasi_bertanggal`. Status tutup menyatakan kunjungan pada portal tidak tersedia untuk tanggal tersebut, tanpa membuktikan penutupan permanen seluruh kawasan. Masa tarif hasil kurasi dibatasi periode proyek dan dicatat pada `validity_notes` bila perlu; batas tersebut bukan jaminan harga resmi tidak berubah. Harga dari API bertanggal yang dipilih atas daftar umum harus disertai alasan serta konflik yang masih tersimpan.

## Pilihan tiket dan aktivitas portal

`data/katalog-portal.json` menyimpan setiap pilihan tiket portal dengan URL, ID API, ID destinasi kanonis, dan respons sesi bertanggal. Beberapa pilihan dapat merujuk satu destinasi: tiket Jamboree dewasa/anak berbagi DEST013. Perencana tetap melarang kunjungan berulang ke ID yang sama; dua tiket untuk satu tempat tidak menjadi dua destinasi.

`published_hours` adalah informasi jam umum halaman dan disimpan untuk penelusuran. Inferensi menggunakan `schedules`, bukan menyalin label umum menjadi jadwal semua hari. `status=null`, `complete=false`, dan `windows=[]` berarti tanggal belum tersedia/terkonfirmasi. `visit_requirements` dan `visit_notes` menyimpan ketentuan untuk ditinjau manusia; keduanya belum merupakan aturan tambahan yang dievaluasi otomatis. Tarif khusus tetap memakai `conditions`.

Bus SSCT dan perahu Kalimas memakai `activity_type` dan `returns_to_start=true`. Titik lokasi mewakili awal/kembali aktivitas. Model belum menjamin durasi tur, batas registrasi, rute antara, dan tiket tambahan masuk dalam perhitungan; contoh memakai estimasi durasi bus 120 menit dan perahu 15 menit, dengan status belum dikonfirmasi untuk Desember. Sesi khusus harus diperiksa sebelum aktivitas dapat dinyatakan layak. Kategori WNI/WNA tidak menyatakan umur: Jamboree memakai `wni_dewasa`, `wna_dewasa`, `wni_anak`, `wna_anak` tanpa menebak batas umur.

`ticket_sales_status` pada jadwal menyimpan status penjualan yang dikembalikan portal. Bila pesan menyatakan tiket online sementara tutup sementara sesi tetap ditampilkan buka, status operasional tidak langsung disimpulkan closed; rekaman tetap unknown sampai diverifikasi.
