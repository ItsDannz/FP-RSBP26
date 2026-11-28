# Masukan dan Keluaran Modul

Format ini menjadi pegangan integrasi. Nama fungsi adalah rancangan antarmuka yang dapat diwujudkan sebagai predikat Prolog, fungsi Python, atau penghubung keduanya setelah teknologi disepakati.

## Alur program

```text
muat dan validasi data serta permintaan
    → bentuk kandidat urutan destinasi
    → nilai setiap urutan melalui mesin penalaran
    → kumpulkan paket layak, gagal, dan belum pasti
    → urutkan paket layak
    → tampilkan hasil dan penjelasan
```

## Pembagian antarmuka

| Antarmuka | Pemilik utama | Masukan | Keluaran |
|---|---|---|---|
| load_knowledge | Hazza, diintegrasikan Azhar | Berkas fakta dan sumber | KB dengan ID konsisten serta laporan kelengkapan |
| generate_candidates | Azhar | Permintaan dan daftar destinasi | Urutan ID tanpa pengulangan, sesuai jumlah yang diminta |
| load_travel_times | Azhar | Lokasi, moda, berkas estimasi | Fakta perjalanan berarah dengan sumber |
| evaluate_candidate | Faqih | KB, permintaan, satu urutan ID | Hasil penilaian sesuai struktur di bawah |
| rank_feasible | Faqih mendefinisikan R10; Azhar mengintegrasikan | Hasil berstatus layak | Daftar menurut skor, biaya, waktu akhir, dan urutan ID |
| present_results | Azhar | Hasil penilaian serta status pencarian | Keluaran terminal yang dapat dibaca dan ditelusuri |

Perhitungan dan keputusan kelayakan hanya dimiliki evaluate_candidate. Program tampilan boleh memformat 695 menjadi 11.35, tetapi tidak boleh memakai aturan jadwal atau biaya yang berbeda.

## Validasi masukan

Masukan tidak valid dilaporkan sebagai kesalahan input, terpisah dari status kelayakan paket. Contoh: ID tidak dikenal, hitungan wisatawan negatif, durasi bukan bilangan, tanggal tidak sah, deadline sebelum waktu berangkat, atau anggaran negatif. Referensi ID yang hilang adalah masalah struktur; nilai null pada fakta yang dikenal adalah masalah kelengkapan pengetahuan.

Periksa schema_version, konsistensi ID, jenis data, rentang waktu, dan referensi source_ids sebelum melakukan penalaran. Tarif yang tidak cocok untuk tanggal tertentu merupakan informasi tarif belum ditemukan, bukan kesalahan input wisatawan.

## Bentuk hasil satu kandidat

- request_id dan route: identitas permintaan dan urutan ID destinasi.
- status: layak, tidak_layak, atau belum_dapat_dipastikan.
- ticket_total_rp: jumlah diketahui, atau null bila tidak dapat dihitung tepat.
- finish_min: waktu tiba titik akhir, atau null bila tidak dapat dihitung.
- visits: destination_id, arrival_min, wait_min, start_min, end_min, schedule_id, dan ticket_subtotal_rp.
- legs: origin_id, destination_id, duration_min, dan travel_fact_id; mencakup titik awal serta titik akhir.
- violations: daftar rule_id, pesan, dan references fakta/masukan yang membuktikan pelanggaran.
- missing_information: daftar objek, atribut, dan alasan perlunya verifikasi.
- checks: jejak rule_id, outcome (pass/fail/unknown), references, serta calculation yang diperlukan.
- preference_score: skor kategori untuk paket yang layak; null bila tidak dinilai.

Nilai yang tidak dapat dihitung tidak boleh diisi angka rekaan untuk melengkapi tampilan. Sebagian hasil tetap dapat diketahui: biaya dapat dihitung ketika rute belum diketahui, atau pelanggaran jadwal dapat terbukti ketika tarif belum tersedia.

## Contoh integrasi pertama

Gunakan data examples/kb-simulasi.json, permintaan examples/permintaan.json, dan urutan SIM_A → SIM_B.

| Langkah | Hitungan simulasi |
|---|---|
| Berangkat | 08.30 atau menit 510 |
| Tiba A | 510 + 20 = 530 atau 08.50 |
| Tunggu di A | Buka 09.00; tunggu 10 menit |
| Kunjungan A | 09.00–10.00 atau menit 540–600 |
| Tiba B | 600 + 15 = 615 atau 10.15 |
| Kunjungan B | 10.15–11.15 atau menit 615–675 |
| Tiba titik akhir | 675 + 20 = 695 atau 11.35 |
| Tiket | 2 × Rp20.000 + 2 × Rp10.000 = Rp60.000 |
| Keputusan | Layak: total ≤ Rp100.000 dan tiba akhir ≤ 13.00; pembayaran dan batas perjalanan juga terpenuhi |

Hasil lengkap acuannya berada di examples/hasil-diharapkan.json. Data itu merupakan hasil hitungan contoh, bukan keluaran program yang sudah selesai dibuat.

## Kasus acuan

examples/kasus-uji.json berisi perubahan terhadap KB dan permintaan dasar, satu urutan yang harus dinilai, dan sebagian hasil yang diharapkan. request_overrides mengganti atribut permintaan pada tingkat teratas. kb_overrides mencari rekaman berdasarkan collection dan id, lalu mengganti atribut yang ada pada set. Penggantian daftar mengganti seluruh daftar, bukan menambahkan isinya.

Pengujian membandingkan expected_fields dengan hasil penilaian dan memeriksa rule_id serta kebutuhan verifikasi yang diwajibkan kasus. Pesan bahasa alami dapat berbeda, tetapi nilai, status, dan bukti aturannya harus konsisten.

Kasus ini menguji penilaian kandidat. Pengujian pencarian lengkap perlu ditambahkan: dua atau tiga destinasi, pembandingan paket, query delapan CQ, alternatif setelah permintaan diubah, dan kelengkapan pencarian. Jumlah kasus saja tidak membuktikan semua CQ sudah terjawab.

