# Verifikasi data nyata — 1 Desember 2026

Catatan ini merekam verifikasi **tiga destinasi awal**. Dataset aktif kemudian diperluas menjadi 13 destinasi portal, lalu 30 destinasi setelah 17 destinasi kuliner ditambahkan; lihat [katalog seluruh portal](katalog-portal.md). Angka enam kandidat dan 67 tes di bawah merupakan hasil tahap awal, bukan hitungan dataset aktif setelah perluasan.

Perubahan ini melengkapi KB tiga destinasi yang sudah dikumpulkan Faqih. Bahan sumber asli tersimpan di `data/raw/`; laporan terstruktur berada di `data/verification/2026-12-01.json`. KB sebelumnya diarsipkan di `data/raw/kb-sebelum-verifikasi-2026-12-01.json`.

## Data yang berhasil diperiksa

| Bagian | Hasil |
|---|---|
| Tarif Tugu Pahlawan | Daftar harga resmi mencantumkan umum Rp5.000 Selasa–Minggu dan Rp500 Senin, baik WNI maupun WNA. Tarif utama dibatasi 1–6 Desember; Senin 7 Desember mempunyai rekaman khusus. Harga tersedia tidak berarti destinasi buka. |
| Tarif Museum Sepuluh Nopember | Umum Rp8.000, pelajar Surabaya Rp0 dengan persyaratan, pelajar non-Surabaya Rp3.000. Nominal disalin dari daftar resmi, bukan harga historis Kaggle. |
| Tarif Museum Surabaya/Siola | API 1–6 Desember mencantumkan WNI umum Rp7.000, pelajar Surabaya Rp0, pelajar non-Surabaya Rp3.500, WNA umum Rp15.000. |
| Jadwal | 21 respons API untuk tiga destinasi × tujuh tanggal, 1–7 Desember 2026. Tugu Pahlawan dan Museum Sepuluh Nopember tutup pada seluruh tanggal tersebut. Siola buka 1–6 Desember dengan sesi 08.00–10.00, 10.00–12.00, 12.00–15.00; tutup 7 Desember. |
| Asal CSV | CSV lokal identik byte demi byte dengan `tourism_with_id.csv` dari Kaggle Indonesia Tourism Destination versi 1. SHA-256 keduanya `f7be2257d5f7007cd93c4ebe11f4f0182bf0782d87a0380e3a93f744a8348b7c`. Metadata dataset mencatat pembaruan 21 Juli 2021. |
| Koordinat | LOC002, LOC003, LOC004 dicocokkan dengan baris bernama tepat pada CSV. Koordinat Museum Sepuluh Nopember kini berbeda dari Tugu Pahlawan; titik Siola juga dikoreksi sesuai sumber yang dikutip. Ini titik POI, belum bukti pintu masuk. |
| Perjalanan | 12 pasangan berarah mobil diambil ulang melalui OSRM setelah koreksi koordinat, dibulatkan ke atas menjadi menit, dan digabungkan ke KB. Estimasi lama tetap tersedia dalam arsip sebelumnya. |
| Fakta aplikasi | `kb/facts.pl` dihasilkan ulang dari JSON; simulasi tetap terpisah. |

Sumber utama harga: [Daftar Harga Tiket Wisata Surabaya](https://tiketwisata.surabaya.go.id/info/price-list). Detail destinasi: [Tugu Pahlawan](https://tiketwisata.surabaya.go.id/destination/montp-monumen-tugu-pahlawan), [Museum Sepuluh Nopember](https://tiketwisata.surabaya.go.id/destination/msntp-museum-sepuluh-nopember), [Museum Surabaya](https://tiketwisata.surabaya.go.id/destination/msura-museum-surabaya). Asal koordinat: [Indonesia Tourism Destination di Kaggle](https://www.kaggle.com/datasets/aprabowo/indonesia-tourism-destination).

## Arti jadwal dan masa berlaku

Label jam atau status umum halaman detail tidak cukup untuk menentukan kunjungan pada tanggal tertentu. Jadwal aktif memakai respons endpoint publik `https://tiketwisata.surabaya.go.id/api/destination/{id}/daily-shifts/{YYYYMMDD}` yang juga digunakan halaman destinasi:

| Destinasi | ID API | Kelompok ID sumber |
|---|---|---|
| DEST001 Tugu Pahlawan | oDOPbN7g | SRC014_20261201 sampai SRC014_20261207 |
| DEST002 Museum Sepuluh Nopember | 354e7v6l | SRC015_20261201 sampai SRC015_20261207 |
| DEST003 Museum Surabaya | 9yOkPv8Z | SRC016_20261201 sampai SRC016_20261207 |

Contoh respons tersimpan: `data/raw/SRC016_2026-12-01_DEST003_20261201_sessions.json`. Periksa `rc`, `data.status.is_open`, dan daftar `shifts`. Sesi diambil dari jam yang ditampilkan dalam zona Asia/Jakarta. Jangan memakai URL aksi pemesanan sebagai sumber jadwal.

Status ini menggambarkan **kunjungan pada portal reservasi**, bukan penutupan fisik permanen atau larangan mengakses seluruh kawasan monumen. Ketersediaan tanggal mendatang dapat berubah. Permintaan ulang sesi 30 November ditolak HTTP 400 pada saat pengambilan; data lama tetap diarsipkan dan tidak dinyatakan terverifikasi ulang. Di luar periode aktif, program mempertahankan informasi sebagai belum diketahui.

Daftar harga umum tidak menyebutkan batas akhir resmi. Masa harga hasil kurasi dibatasi pekan yang diperiksa; periksa kembali sumber jika tanggal permintaan berubah.

## Konflik yang dicatat

- Daftar harga umum menampilkan WNA Siola Rp7.000, sedangkan enam respons API khusus tanggal 1–6 Desember menampilkan Rp15.000. KB memakai Rp15.000 karena sumbernya khusus tanggal rencana; perbedaannya tetap dicatat pada tarif dan laporan verifikasi. Konfirmasikan kembali sebelum pembelian.
- Redaksi gratis pelajar pada halaman detail Siola menyebut museum lain. API membuktikan nominal Rp0 untuk kategori pelajar Surabaya, tetapi syaratnya tetap memerlukan konfirmasi pengelola. Syarat verifikasi tidak dihapus untuk membuat harga gratis otomatis berlaku.
- Lima klaim fasilitas lama belum mempunyai bukti atribut yang dapat diperiksa pada sumber tersimpan: akses kursi roda dan tempat ibadah DEST001/DEST002, serta tempat ibadah DEST003. Nilainya kini `null`, dengan nilai lama disimpan dalam arsip. Ini tidak menyatakan fasilitas tersebut tidak ada. Klaim ramah anak DEST001/DEST002 tetap berstatus verifikasi oleh pengumpul, tanpa klaim pemeriksaan fisik baru.

## Mengapa belum ada paket dua destinasi?

Permintaan yang sudah ada tetap 1 Desember 2026, dua wisatawan WNI umum, mulai/akhir LOC001, dua destinasi, serta 60 menit per kunjungan. Nilai input wisatawan tidak diubah.

Seluruh enam urutan paket ditolak aturan R04 karena sedikitnya satu destinasi berstatus tutup. Jadwal dan nominal tarif yang sebelumnya hilang sudah tersedia untuk tanggal itu; seluruh biaya dapat dihitung: Tugu–Museum Rp26.000, Tugu–Siola Rp24.000, Museum–Siola Rp30.000 untuk dua wisatawan. Siola lolos query destinasi tunggal, tetapi satu destinasi tidak memenuhi permintaan paket dua destinasi berbeda.

Untuk memperoleh paket layak, tambahkan destinasi lain yang benar-benar buka dan mempunyai data lengkap, atau periksa tanggal lain dengan sumber terbaru. Jangan mengubah status tutup menjadi buka untuk memaksakan hasil rekomendasi.

## Pekerjaan tim yang masih perlu dilakukan

| Anggota | Tindakan |
|---|---|
| Faqih | Verifikasi fasilitas per atribut, syarat pelajar Siola, dan sumber langsung bagi klaim yang masih berupa tautan Maps; tambah destinasi bila ingin memperluas pilihan. Simpan bukti dan tanggal pemeriksaan. |
| Hazza | Tinjau pemetaan kategori tarif, bukti syarat khusus, serta hasil inferensi pada data yang diperbarui. Tutup yang terbukti berbeda dari jadwal tidak diketahui. |
| Azhar | Verifikasi titik akses kendaraan, ambil ulang perjalanan bila titik berubah, dan pertahankan peringatan estimasi. |

Wikidata, DBpedia, Overpass/OSM, Jadesta, dan Google Places belum ditambahkan sebagai sumber fakta aktif pada perubahan ini. Mereka tetap opsi pengayaan, bukan syarat agar tiga destinasi ini dapat diuji. Jangan menuliskan bahwa semua sumber proposal sudah digunakan. Sumber aktif yang diperiksa adalah portal resmi, CSV Kaggle, dan OSRM; sebagian tautan Maps lama masih menunggu bukti atribut.

## Menjalankan dan memeriksa

```bash
python -m src.main --recommend --kb data/kb-nyata.json --request data/permintaan-nyata.json --format text
python -m src.main --filter-destinations --kb data/kb-nyata.json --categories budaya edukasi --format text
python -m src.main --recommend --kb data/kb-nyata.json --format text --verbose
python -B -m unittest discover -s tests -v
swipl -q -s tests/test_rules.pl -g run_tests -t halt
python -m scripts.evaluate_cq --output output/evaluasi-cq.json
```

Tes sumber memeriksa snapshot secara offline, sedangkan tes integrasi menjalankan SWI-Prolog. Hasil verifikasi saat perubahan (historis): 67 tes Python, 47 tes Prolog, dan 8 skenario CQ simulasi; suite aktif kini 109 tes Python dan 50 tes Prolog. Kelulusan simulasi tidak membuktikan semua CQ telah terpenuhi pada tiga destinasi nyata.
