# Masukan dan Keluaran Modul

Format ini menjadi pegangan integrasi yang digunakan implementasi Python dan SWI-Prolog. Bridge menilai seluruh kandidat dalam satu proses Prolog dengan fakta sementara dari JSON terpilih.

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
| load_knowledge | Faqih, diintegrasikan Azhar | Berkas fakta dan sumber | KB dengan ID konsisten serta laporan kelengkapan |
| generate_candidates | Azhar | Permintaan dan daftar destinasi | Urutan ID tanpa pengulangan, sesuai jumlah yang diminta |
| travel_times (fakta KB) | Azhar | Lokasi, moda, berkas estimasi | Fakta perjalanan berarah dengan sumber; pengambilan melalui `scripts/collect_travel_times.py` |
| evaluate_candidate | Hazza | KB, permintaan, satu urutan ID | Hasil penilaian sesuai struktur di bawah |
| rank_feasible | Hazza mendefinisikan R10; Azhar mengintegrasikan | Hasil berstatus layak | Daftar menurut skor, biaya, waktu akhir, dan urutan ID |
| present_results | Azhar | Hasil penilaian serta status pencarian | Keluaran terminal yang dapat dibaca dan ditelusuri |

Perhitungan dan keputusan kelayakan hanya dimiliki evaluate_candidate. Kebijakan peringkat R10 dan usulan R12 juga berada di Prolog; Python memanggil dan memformat hasilnya. Program tampilan boleh memformat 695 menjadi 11.35, tetapi tidak boleh memakai aturan jadwal atau biaya yang berbeda.

## Validasi masukan

Masukan tidak valid dilaporkan sebagai kesalahan input, terpisah dari status kelayakan paket. Contoh: ID tidak dikenal, hitungan wisatawan negatif, durasi bukan bilangan, tanggal tidak sah, deadline sebelum waktu berangkat, atau anggaran negatif. Referensi ID yang hilang adalah masalah struktur; nilai null pada fakta yang dikenal adalah masalah kelengkapan pengetahuan.

Periksa schema_version, konsistensi ID, jenis data, rentang waktu, dan referensi source_ids sebelum melakukan penalaran. Tarif yang tidak cocok untuk tanggal tertentu merupakan informasi tarif belum ditemukan, bukan kesalahan input wisatawan.

## Bentuk hasil satu kandidat

- request_id dan route: identitas permintaan dan urutan ID destinasi.
- status: layak, layak_bersyarat, tidak_layak, atau belum_dapat_dipastikan.
- ticket_total_rp: jumlah diketahui, atau null bila tidak dapat dihitung tepat.
- finish_min: waktu tiba titik akhir, atau null bila tidak dapat dihitung.
- visits: destination_id, arrival_min, wait_min, start_min, end_min, schedule_id, dan ticket_subtotal_rp.
- legs: origin_id, destination_id, duration_min, dan travel_fact_id; mencakup titik awal serta titik akhir.
- violations: daftar rule_id, pesan, dan references fakta/masukan yang membuktikan pelanggaran.
- missing_information: daftar objek, atribut, dan alasan perlunya verifikasi.
- checks: jejak rule_id, outcome (pass/fail/unknown), references, serta calculation yang diperlukan.
- preference_score: skor kategori untuk paket layak/layak_bersyarat; null bila tidak dinilai.
- preferred_facility_score: jumlah fasilitas diinginkan yang terbukti true; null bila tidak dinilai.
- preferred_facility_notes: catatan fasilitas diinginkan (true/false/unknown) tanpa mengubah status.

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

Hasil lengkap acuannya berada di examples/hasil-diharapkan.json. Data itu merupakan hitungan pembanding yang disimpan; --evaluate menghitung ulang melalui mesin Prolog.

## Kasus acuan

examples/kasus-uji.json berisi perubahan terhadap KB dan permintaan dasar, satu urutan yang harus dinilai, dan sebagian hasil yang diharapkan. request_overrides mengganti atribut permintaan pada tingkat teratas. kb_overrides mencari rekaman berdasarkan collection dan id, lalu mengganti atribut yang ada pada set. Penggantian daftar mengganti seluruh daftar, bukan menambahkan isinya.

Pengujian membandingkan expected_fields dengan hasil penilaian dan memeriksa rule_id serta kebutuhan verifikasi yang diwajibkan kasus. Pesan bahasa alami dapat berbeda, tetapi nilai, status, dan bukti aturannya harus konsisten.

Kasus ini menguji penilaian kandidat. Pengujian integrasi sekarang mencakup pencarian, pembandingan paket, skor belum diketahui, usulan kandidat, tarif bersyarat, serta 8 skenario CQ simulasi. CQ1/CQ2 diuji sebagai destinasi tunggal, dengan cakupan tanpa perjalanan. Jumlah kasus tidak membuktikan seluruh CQ terjawab pada data nyata.


## Hasil pencarian Python

`plan_packages` mengembalikan identitas dataset/permintaan, `total_candidates`, `evaluated_count`, `search_complete`, dan `search_status`. Kelompok hasilnya:

- `ranked_feasible`: paket layak dengan skor diketahui, diurutkan oleh R10 Prolog.
- `unranked_feasible`: paket layak tetapi skor preferensinya null; tidak dibuatkan skor pengganti.
- `conditional_feasible`: paket `layak_bersyarat`—seluruh syarat lain terpenuhi, tetapi fasilitas wajib masih `null`; diperingkat terpisah dengan R10 dan tidak mengalahkan paket layak.
- `uncertain` dan `infeasible`: kandidat belum pasti dan gagal beserta bukti.
- `ranking_complete`: false jika ada paket layak yang belum dapat diperingkat; periksa juga `search_complete` untuk kelengkapan ruang pencarian.
- `conflict_summary`: pelanggaran yang dikelompokkan dan usulan R12 dari Prolog ketika belum ada paket layak maupun bersyarat.
- `suggestions`: usulan R12, termasuk `verifikasi_fasilitas` ketika hanya ada paket bersyarat.
- `conditional_ranking_complete` dan `conditional_ranking_explanations`: status/alasan peringkat kelompok `layak_bersyarat`.
- `selection_strategy` dan `prefiltered_destinations`: saat `max_candidates` membatasi evaluasi, destinasi yang sudah terbukti gagal dilewati dan kandidat dipilih secara round-robin per destinasi pertama; pencarian tetap dinyatakan belum lengkap.

Usulan menyertakan aturan, rute, tindakan/pesan, nilai bila relevan, cakupan kandidat, dan status usulan_belum_dievaluasi. Destinasi tutup menghasilkan saran meninjau tanggal/destinasi; kunjungan yang tidak muat sesi menghasilkan saran meninjau jam/durasi; pelanggaran batas tiket per orang menghasilkan saran `tinjau_batas_tiket`. Saran untuk satu rute tidak membuktikan solusi optimal atau berlaku pada semua kandidat.

## Query dan keluaran tambahan

`filter_destinations(kb, request, categories=None, mode='auto')` memeriksa destinasi satu per satu tanpa perjalanan. `categories` memakai OR; `required_categories`/`distinct_category_assignment` dan jumlah destinasi tetap merupakan aturan paket. `mode='schedule'` hanya memeriksa jadwal buka pada tanggal (CQ1); `mode='visit'` memeriksa kunjungan dengan durasi (CQ2); `mode='auto'` memilih menurut ketersediaan durasi. Hasilnya memuat `matched`, `conditional`, `uncertain`, `infeasible`, `scope`, `mode`, `schedule_status`, `windows`, kategori filter, dan permintaan yang dipakai. Status `layak_bersyarat` berlaku untuk destinasi yang seluruh syarat lain terpenuhi tetapi fasilitas wajibnya belum diketahui.

Laporan paket juga memuat `request`, `failure_summary`, `data_warnings`, `request_warnings`, `preferred_facility_notes`, dan `ranking_explanations`. `request_warnings` menandai durasi/pemetaan tarif yang belum diisi dan tanggal di luar `metadata.verified_period`. `preferred_facility_notes` mencatat fasilitas yang diinginkan tanpa menjadikannya syarat wajib. Alasan perbandingan berasal dari R10 Prolog dan memuat rute pembanding, kriteria penentu, selisih, serta cakupan. Ringkasan kegagalan mencakup semua kandidat gagal walaupun paket layak ditemukan.

`registration_notes` pada hasil merupakan catatan pendaftaran yang berlaku untuk tarif/tanggal terkait beserta sumbernya, dengan status tidak_dievaluasi_otomatis. Catatan tersebut tidak dipakai sebagai bukti kelayakan tarif atau konfirmasi pemesanan.
