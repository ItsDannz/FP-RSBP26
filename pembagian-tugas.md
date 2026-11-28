# Pembagian Tugas Setelah Rancangan Disepakati

Hazza menangani aturan dan penilaian, Faqih menangani fakta dan model, sedangkan Azhar menangani pembentukan kandidat dan integrasi. Pembagian ini mengikuti perubahan peran dalam diskusi. Seluruh anggota meninjau model, aturan, dan satu hasil perhitungan sebelum bekerja terpisah.

## Faqih menyiapkan fakta dan model

Hasil pertama adalah data tiga destinasi nyata yang memiliki identitas, jadwal, tarif, sumber, dan penanda kelengkapan. Gunakan ID stabil serta struktur yang disepakati pada model-data.md. Informasi yang belum tersedia tetap dicatat sebagai belum diketahui.

Faqih kemudian melengkapi model relasi, mengubah data menjadi fakta formal, dan memperluas akuisisi menuju 10–15 destinasi. Koordinat yang diserahkan ke Azhar disertai sumber dan status verifikasi. Setiap kategori tarif khusus dilengkapi ketentuan yang diperlukan Hazza.

Selesai untuk integrasi pertama ketika data dapat dimuat, setiap referensi ID ditemukan, dan sumber fakta dapat ditelusuri. Tidak perlu menunggu seluruh destinasi lengkap untuk menyerahkan kumpulan pertama.

## Hazza menyiapkan aturan dan penilaian

Hasil pertama adalah evaluate_candidate yang menerima data simulasi, permintaan dasar, dan urutan SIM_A → SIM_B, lalu menghasilkan biaya Rp60.000, waktu akhir 11.35, serta status layak dengan jejak aturan.

Hazza melanjutkan pemeriksaan urutan terbalik, anggaran, deadline, tarif yang belum diketahui, dan kebutuhan verifikasi. Ia juga mengimplementasikan kebijakan penjelasan, skor preferensi, fasilitas, pembayaran, serta kondisi hujan sesuai daftar R01–R12.

Selesai untuk integrasi pertama ketika satu kandidat dapat dinilai tanpa program tampilan, dan hasilnya cocok dengan hitungan acuan. Kasus known false dan unknown harus berbeda.

## Azhar menyiapkan kandidat dan integrasi

Hasil pertama adalah program terminal yang membaca permintaan dan data simulasi, membentuk urutan dua destinasi, memanggil evaluate_candidate, dan menampilkan hasil beserta alasannya. Jika modul Hazza belum tersedia, gunakan hasil-diharapkan.json sebagai contoh tampilan yang ditandai sebagai contoh; jangan mengklaimnya hasil inferensi.

Azhar menyiapkan pemuatan matriks perjalanan dan, setelah koordinat nyata siap, pengambilan estimasi OSRM. Ia mengintegrasikan pemilihan paket, urutan hasil, penjelasan, serta petunjuk menjalankan program. Ia tidak menulis ulang aturan biaya atau kelayakan yang sudah dimiliki Hazza.

Selesai untuk integrasi pertama ketika satu permintaan dapat melewati alur penuh dengan hasil penalaran sebenarnya. Jika pencarian dibatasi, statusnya harus menyebut pencarian belum lengkap.

## Urutan kerja bersama

| Tahap | Kegiatan bersama | Hasil |
|---|---|---|
| Pertemuan awal | Tinjau README, model, dan aturan; catat perubahan | Cakupan, teknologi, serta format disepakati |
| Pekerjaan pertama | Faqih isi fakta; Hazza nilai contoh; Azhar siapkan input dan kandidat | Tiga bagian bisa dikerjakan bersamaan dengan data simulasi |
| Integrasi pertama | Jalankan SIM_A → SIM_B dan bandingkan hitungan manual | Biaya, jadwal, status, dan alasan benar |
| Integrasi berikutnya | Coba urutan terbalik dan data belum diketahui | Pelanggaran serta kebutuhan verifikasi terpisah |
| Persiapan progres | Ganti sebagian data simulasi dengan fakta nyata dan tunjukkan sumber | Demo awal representasi, aturan, implementasi |

Tetapkan tanggal integrasi pertama bersama; pekan pengumpulan tidak diterjemahkan menjadi tanggal kalender tanpa jadwal kuliah yang terkonfirmasi.

## Pemeriksaan bersama

- Setiap anggota menambahkan kasus dengan jawaban yang dihitung sebelum melihat keluaran program.
- Faqih meninjau apakah aturan memakai fakta sesuai sumbernya.
- Hazza meninjau apakah struktur data dapat mengekspresikan kondisi tarif dan jadwal yang diperlukan.
- Azhar meninjau apakah kontrak modul dapat dimuat dan dijalankan dari satu perintah yang didokumentasikan.
- Semua anggota dapat menjelaskan mengapa satu kandidat layak, satu gagal, dan satu belum dapat dipastikan.

## Bahan untuk progres Model dan Build

Siapkan model pengetahuan, KB formal awal beserta sumber, daftar aturan, implementasi yang berjalan, dan contoh inferensi. Sertakan rancangan kasus uji untuk dilanjutkan pada tahap evaluasi. Empat skenario demo yang sesuai adalah paket layak, anggaran terlampaui, urutan yang mengubah kelayakan jadwal, dan fakta penting yang belum tersedia.

