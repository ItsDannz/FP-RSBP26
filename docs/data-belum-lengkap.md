# Data yang masih perlu dilengkapi

Ringkasan kuantitatif keterbatasan data per 13 Desember 2026 tersedia di `data/verification/kualitas-data-2026-12-13.json`. Rincian fasilitas null dan metode pembayaran belum lengkap ada di [keterbatasan-data-2026-12-13.md](keterbatasan-data-2026-12-13.md). Durasi bus/perahu sekarang memakai estimasi 120/15 menit; durasi Desember belum dikonfirmasi.

Pemeriksaan ulang 1 Desember 2026 terhadap empat API resmi menghasilkan `ERR_BAD_REQUEST`, dengan pesan tanggal **7 Desember 2026 tidak dalam jangka waktu sesi** dan `data=null`. Halaman detail bus, perahu, dan dua jenis tiket Jamboree mempunyai teks yang sama dengan snapshot sebelumnya. Bukti respons, URL, waktu pengambilan, dan SHA-256 tersimpan pada `data/verification/pemeriksaan-jadwal-2026-12-01.json` beserta berkas `data/raw/RECHECK_*`.

Respons tersebut belum membuktikan buka atau tutup. Status jadwal tetap null. Jadwal umum pada header, harga Senin, atau jadwal bulan sebelumnya belum membuktikan sesi kunjungan pada tanggal yang dipilih.

## Prioritas verifikasi

| Objek | Yang diperlukan | Cara memeriksa | Penanggung jawab |
|---|---|---|---|
| DEST010 — Bus SSCT | Sesi keberangkatan Desember, durasi hingga kembali, waktu registrasi, rute dan HTM tambahan | Pilih tanggal pada halaman Bus SSCT. Untuk kunjungan 7 Desember, periksa ulang mulai 6 Desember pukul 09.00 WIB mengikuti ketentuan H-1. Jam tersebut bukan jaminan sesi tersedia. | Faqih memeriksa sumber; Hazza meninjau constraint; Azhar mengintegrasikan |
| DEST011 — Perahu Kalimas | Sesi yang tersedia, durasi satu putaran hingga kembali, kondisi operasional air/cuaca | Periksa halaman perahu pada hari kunjungan. Ketentuan layanan pagi menyebut pembukaan penjualan pukul 07.50; siang 12.50 dan malam 17.50. Bedakan rentang layanan dengan durasi satu putaran. | Faqih dan Hazza |
| DEST013 — Jamboree | Sesi pada tanggal kunjungan untuk kedua jenis tiket | Periksa halaman tiket dewasa dan anak. Waktu rilis belum dapat dipastikan dari halaman aktif; jangan memindahkan ketentuan halaman lama tanpa konfirmasi. | Faqih |
| DEST006 — Museum Pendidikan | Tarif Senin jika kelak ada kunjungan Senin yang dibuka | Cari harga resmi khusus Senin atau tanggal kunjungan. Pada contoh 7 Desember, jadwal sudah tutup sehingga kekurangan ini tidak menghalangi paket yang masih mungkin layak. | Faqih |
| DEST007 — HOS Tjokroaminoto | `akses_kursi_roda` | Tidak ditemukan di dataset, web, maupun CRSM; toilet disabilitas bukan bukti akses kursi roda. Konfirmasi pengelola atau kunjungan lapangan diperlukan. | Faqih dan Hazza |
| DEST009 — Museum Olahraga | `tempat_ibadah` | Dua profil Sisparnas bertentangan (Ada vs Tidak Ada); tidak ditemukan bukti tambahan di dataset, web, maupun CRSM. Nilai tetap null. | Faqih dan Hazza |
| LOC002–LOC014 | Titik masuk atau parkir kendaraan yang sesuai dengan moda mobil | Cocokkan petunjuk masuk/parkir pengelola dan peta akses, atau catat pemeriksaan lapangan. Simpan koordinat, sumber, tanggal pemeriksaan, dan alasan kecocokan. Pin POI atau pusat bangunan saja belum cukup. | Azhar dibantu Faqih |

Halaman resmi:

- [Bus SSCT](https://tiketwisata.surabaya.go.id/destination/bssct-bus-ssct)
- [Perahu Kalimas](https://tiketwisata.surabaya.go.id/destination/tpmon-wisata-perahu-kalimas)
- [Jamboree dewasa](https://tiketwisata.surabaya.go.id/destination/jpd-jamboree-playland)
- [Jamboree anak](https://tiketwisata.surabaya.go.id/destination/jpa-jamboree-playland)

## Memasukkan hasil yang sudah diperiksa

1. Simpan bukti baru di `data/raw/`, lalu tambahkan sumber dengan URL dan tanggal pengambilan. Pertahankan bukti lama.
2. Perbarui rekaman bertanggal pada `data/kb-nyata.json`. Jadwal buka membutuhkan sesi yang terbukti; gunakan null jika belum tersedia. Harga yang tercantum tidak otomatis membuktikan tempat buka.
3. Lengkapi `visit_durations` pada `data/permintaan-portal.json` setelah durasi rencana atau aktivitas diketahui, serta catat dasar pengisiannya. Batas tahun/bulan pada deskripsi tur harus cocok dengan tanggal kunjungan. Durasi kegiatan tetap dibedakan dari estimasi OSRM antar-POI.
4. Untuk bus/perahu, minta Hazza meninjau kebutuhan aturan keberangkatan tetap, registrasi sebelum keberangkatan, kembali ke titik semula, dan biaya tambahan. Mesin saat ini belum memeriksa seluruh ketentuan khusus itu otomatis; catatan yang sudah tampil bukan bukti bahwa pemeriksaannya telah diterapkan.
5. Jika titik akses berubah, ambil ulang matriks perjalanan yang terkait. Setelah sumber dan koordinat diverifikasi, catat dasar verifikasi sebelum mengubah `access_point_verified`.

Konversi dan periksa kembali dari folder utama:

```bash
python -m scripts.convert_facts --input data/kb-nyata.json --output kb/facts.pl
python -m src.main --recommend --kb data/kb-nyata.json --request data/permintaan-portal.json --format text
python -m src.main --recommend --kb data/kb-nyata.json --request data/permintaan-portal.json --format text --verbose
```

## Membaca hasil terbaru

- Bagian **kandidat belum pasti** hanya menghitung kandidat dengan status belum pasti. Setiap baris menampilkan jumlah kandidat yang terdampak; satu kandidat dapat muncul pada beberapa baris.
- Bagian **kandidat yang sudah gugur** menampilkan kekurangan tambahan yang belum disebutkan di bagian sebelumnya. Data itu tetap perlu diperbaiki, tetapi pengisiannya saja belum membatalkan pelanggaran yang sudah terbukti.
- `--verbose` menampilkan kekurangan pada kedua status secara lengkap, termasuk yang sama; JSON mempertahankan seluruh hasil dan referensi per kandidat.
- Satu kandidat dapat mempunyai beberapa pelanggaran, sehingga hitungan per alasan dapat tumpang tindih.
- Catatan pemesanan diringkas per destinasi pada tampilan biasa. Referensi tarif dan sumber tetap tersedia pada JSON dan tampilan rinci.

Dengan bukti yang tersedia, hasil tetap 1.378 layak, 355 belum pasti, dan 4.587 tidak layak dari 6.320 urutan. Mengubah unknown menjadi buka, memberi durasi tanpa dasar, atau menandai pin POI sebagai pintu masuk terverifikasi akan mengubah kesimpulan tanpa menambah bukti.
