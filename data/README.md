# Pengelolaan data KB

Faqih mengumpulkan dan memeriksa fakta destinasi. Azhar menyiapkan estimasi perjalanan; Hazza meninjau makna fakta bagi aturan.

1. Simpan bahan asli dalam `raw/`, beserta URL dan tanggal pengambilan.
2. Tambahkan sumber di `kb-nyata.json`, lalu kaitkan melalui `source_ids` atau `field_sources`.
3. Isi lokasi dan destinasi dengan ID stabil. Periksa titik akses untuk koordinat perjalanan.
4. Isi jadwal dan tarif beserta tanggal/hari/rentang berlaku dan kondisi khusus.
5. Gabungkan estimasi perjalanan berarah beserta sumbernya.
6. Validasi, konversikan, dan uji permintaan yang tanggalnya tercakup data.

```bash
python -m scripts.convert_facts --input data/kb-nyata.json --output kb/facts.pl
python -m src.main --recommend --kb data/kb-nyata.json --request data/permintaan-nyata.json --format text
```

`kb-nyata.template.json` tetap kosong sebagai templat. `kb-nyata.json` sudah berisi data nyata; jangan menimpanya dengan templat. `permintaan-nyata.json` adalah contoh input dengan ID nyata, bukan fakta rencana perjalanan atau bukti kelayakan tarif khusus.

Gunakan null untuk informasi belum diketahui, false untuk bukti negatif, dan 0 untuk angka nol yang diketahui. Jadwal closed memiliki windows kosong; rekaman yang tidak ada tidak otomatis berarti tutup. Tarif null tidak boleh diganti 0 tanpa bukti.

Validator memeriksa tipe, ID unik lintas koleksi, referensi sumber/lokasi/destinasi, tanggal ISO, urutan rentang tanggal, sesi jadwal, dan konsistensi status/durasi perjalanan. Lolos validasi struktur belum membuktikan data benar secara faktual; sumber, syarat tarif, dan titik akses tetap ditinjau tim. Rincian kebutuhan data tersisa ada di [panduan integrasi](../docs/mulai-integrasi.md).

## Snapshot terverifikasi 1 Desember 2026

Jadwal aktif mencakup 1–7 Desember untuk 13 destinasi portal (91 rekaman dari respons API resmi) dan 17 destinasi kuliner (119 rekaman dari jam buka Google Maps dengan asumsi slot waktu makan). `raw/` menyimpan 126 snapshot sesi portal (14 ID × 9 tanggal); respons 8/9 Desember berstatus tidak tersedia sehingga tidak dijadikan jadwal. Tarif umum Tugu Pahlawan dan Museum Sepuluh Nopember sudah diisi; estimasi perjalanan diperbarui setelah koordinat dicocokkan ke CSV Kaggle. Bukti tersimpan di `raw/`, perubahan dan konflik sumber di `verification/2026-12-01.json`. Baca [catatan verifikasi](../docs/verifikasi-data.md) sebelum mengubah masa berlaku. Jadwal ini menggambarkan akses kunjungan portal reservasi; koordinat POI belum membuktikan pintu masuk kendaraan. Fasilitas yang tidak mempunyai bukti atribut tetap null; hasil tinjau ulang snapshot 13 Desember 2026 ada di `verification/snapshot-reverifikasi-2026-12-13.json`.

## Seluruh pilihan portal

`katalog-portal.json` memetakan seluruh 14 pilihan tiket yang terlihat di beranda ke 13 ID destinasi aktif; Jamboree dewasa/anak satu tempat. Laporan tambahan berada di `verification/portal-2026-12-01.json`. `permintaan-portal.json` adalah contoh lengkap untuk mencoba seluruh pilihan tanpa mengganti `permintaan-nyata.json`. Baca [panduan katalog](../docs/katalog-portal.md) untuk kategori tarif, status tanggal yang belum tersedia, dan batasan aktivitas bus/perahu.

Koordinat Jamboree telah diperbarui pada LOC014 dan seluruh 930 pasangan perjalanan kini memiliki estimasi. Jejak penemuan pin, sumber peta, dan pengambilan ulang OSRM berada di `verification/jamboree-2026-12-01.json`. Pin POI tetap dibedakan dari pintu masuk kendaraan yang terverifikasi.

Pemeriksaan ulang empat API untuk 7 Desember dicatat pada `verification/pemeriksaan-jadwal-2026-12-01.json`. Tanggal itu masih belum tersedia untuk bus, perahu, dan kedua tiket Jamboree. Respons terbaru dan metadata berada pada `raw/RECHECK_*`; status tidak diubah menjadi buka/tutup. Urutan verifikasi dan cara memasukkan hasil tersedia pada [data yang masih perlu dilengkapi](../docs/data-belum-lengkap.md).
