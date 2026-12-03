# Aturan Penalaran dan Pemetaan Competency Questions

Aturan berikut adalah spesifikasi perilaku sistem. Aturan turunan seperti perhitungan waktu dibedakan dari kebijakan desain seperti urutan pembandingan paket. Kondisi domain yang menjadi premis harus berasal dari KB atau permintaan, bukan dikarang oleh program.

## Daftar aturan

| ID | Aturan dan hasil |
|---|---|
| R01 | Kandidat berisi tepat sejumlah destinasi yang diminta, semuanya berbeda dan merujuk ID yang dikenal. Kategori wajib dan penugasan kategori berbeda diperiksa jika diminta. |
| R02 | Tarif dipilih berdasarkan tanggal, kategori, dan persyaratan yang terbukti. Biaya destinasi = jumlah untuk semua kategori dari count × tarif. Biaya paket = jumlah biaya destinasi. Count=0 tidak membutuhkan tarif kategori tersebut. Pemetaan kategori per destinasi eksplisit; bukti syarat true/false/null diberikan per kelompok wisatawan melalui condition_evidence. |
| R03 | Total tiket diketahui harus ≤ anggaran total. Jika `max_ticket_per_person_rp` diminta, periksa setiap tarif kategori yang dipakai pada setiap destinasi. Jika `max_total_per_person_rp` diminta, jumlahkan tarif per orang untuk seluruh destinasi dalam paket. Tidak boleh membagi total kelompok secara sembarang untuk memeriksa tarif individu. |
| R04 | Pada setiap sesi yang tersedia, mulai = max(tiba, buka); selesai = mulai + durasi kunjungan. Pilih sesi paling awal yang menampung seluruh kunjungan. Tunggu = mulai − tiba. Selesai tepat saat tutup diperbolehkan dalam model awal. |
| R05 | Tiba pertama = berangkat + durasi dari titik awal. Tiba berikutnya = selesai sebelumnya + durasi perjalanan berarah. Hitung pula perjalanan dari destinasi terakhir ke titik akhir. Rute berstatus unreachable menggugurkan kandidat; unknown memerlukan verifikasi. |
| R06 | Tiba di titik akhir harus ≤ deadline. Waktu antardestinasi dan durasi kunjungan juga diperiksa terhadap batas masing-masing jika diminta. Batas antardestinasi tidak diterapkan ke kaki awal/akhir. |
| R07 | Semua fasilitas wajib bernilai true. Nilai false membuktikan kegagalan; null membutuhkan verifikasi. Pembayaran dapat dipenuhi jika ada irisan metode pengguna dan metode destinasi yang diketahui. Tidak ada irisan pada daftar destinasi yang lengkap membuktikan kegagalan; daftar belum lengkap masih memerlukan verifikasi. |
| R08 | Jika avoid_outdoor_when_raining=true, weather=hujan, dan setting=outdoor, kandidat melanggar batasan pilihan pengguna. Untuk setting=mixed/null, perlukan informasi aktivitas yang tetap indoor; jangan menganggapnya pasti aman. Bila cuaca belum diketahui dan berpengaruh pada kandidat, status terkait belum pasti. |
| R09 | Kumpulkan pelanggaran dan kebutuhan verifikasi secara terpisah. Ada pelanggaran terbukti → tidak_layak, sekalipun data lain kosong. Tanpa pelanggaran, jika satu-satunya data wajib yang belum pasti adalah fasilitas wajib → layak_bersyarat: syarat lain terbukti, fasilitas perlu diverifikasi. Jika ada data wajib lain belum pasti → belum_dapat_dipastikan. Semua batasan terbukti terpenuhi → layak. |
| R10 | Untuk paket layak/bersyarat, skor preferensi adalah banyaknya kategori minat berbeda yang tercakup. Bandingkan skor lebih tinggi, lalu jumlah fasilitas diinginkan yang terbukti `true` lebih tinggi, lalu biaya lebih rendah, lalu waktu tiba akhir lebih awal, lalu urutan ID secara leksikografis sebagai pemecah seri. Skor yang belum diketahui tetap null dan paket layaknya ditampilkan tanpa peringkat. Paket layak dan layak_bersyarat diperingkat dalam kelompok terpisah. Kebijakan ini dijalankan di Prolog, tanpa hitungan pengganti di Python. |
| R11 | Setiap hasil menyertakan ID aturan, ID fakta/masukan terkait, nilai perhitungan, pelanggaran, dan informasi yang belum pasti. Skor preferensi tidak dapat membatalkan pelanggaran batasan. |
| R12 | Jika paket tidak ditemukan, laporkan kegagalan dari kandidat yang dinilai dan tawarkan perubahan yang relevan. Jangan mengubah anggaran, waktu, jumlah destinasi, atau kebutuhan wajib secara otomatis. Alternatif diberi status usulan sampai dievaluasi dengan permintaan baru. Destinasi tutup dibedakan dari sesi yang tidak cukup; saran memuat rute kandidat dan tidak dianggap berlaku global. |

Pengecualian jadwal bertanggal diperiksa sebelum jadwal mingguan. Jika semua sesi lengkap tidak dapat menampung kunjungan, R04 gagal; jika jadwalnya belum lengkap, jangan menyatakan tidak ada sesi yang mungkin. Data yang tidak dibutuhkan oleh permintaan tidak menyebabkan status belum pasti. Contohnya, koordinat boleh belum tersedia bila fakta waktu perjalanan yang diperlukan sudah ada.

## Contoh formal

Skema logika berikut menunjukkan bentuk pengetahuan yang akan diterjemahkan ke representasi pilihan tim:

```text
biaya_destinasi(d, p) = Σ count(p, kategori) × tarif_berlaku(d, kategori, tanggal(p))
mulai_kunjungan(i) = max(tiba(i), buka_sesi(i))
selesai_kunjungan(i) = mulai_kunjungan(i) + durasi_kunjungan(i)
pelanggaran_jadwal(i) ← selesai_kunjungan(i) > tutup_sesi(i)
tidak_layak(paket) ← ada_pelanggaran_terbukti(paket)
layak_bersyarat(paket) ← tidak_ada_pelanggaran_terbukti(paket) ∧ semua_syarat_lain_terpenuhi(paket) ∧ ada_fasilitas_wajib_belum_pasti(paket)
belum_dapat_dipastikan(paket) ← tidak_ada_pelanggaran_terbukti(paket) ∧ ada_data_wajib_belum_pasti_selain_fasilitas(paket)
layak(paket) ← seluruh_batasan_terbukti_terpenuhi(paket)
```

Kalimat tidak_ada_pelanggaran_terbukti merupakan agregasi hasil pemeriksaan yang selesai, bukan alasan memakai negasi sebagai bukti bahwa fasilitas tersedia. Mesin harus menyimpan status unknown secara eksplisit.

## Pemetaan delapan CQ proposal

| CQ | Data yang diperlukan | Aturan | Bukti keluaran |
|---|---|---|---|
| 1 Penyaringan multikriteria | Kategori, tarif, tanggal/hari, fasilitas | R02, R03, R04, R07, R09 | Destinasi yang lolos, gagal, atau memerlukan verifikasi |
| 2 Profil keluarga | Minat, kebutuhan ramah_anak, tarif wisatawan, durasi | R01, R02, R06, R07, R10 | Destinasi cocok dan alasan berbasis atribut |
| 3 Kombinasi tiga destinasi | Kategori, biaya per kategori pengunjung, matriks perjalanan | R01, R02, R03, R05, R06 | Paket tiga destinasi; biaya dan waktu tempuh tiap kaki |
| 4 Kondisi hujan atau malam | Setting, pilihan pengguna, cuaca, jadwal, permintaan waktu baru | R04, R06, R08, R12 | Kandidat yang gugur dan alternatif yang diperiksa ulang |
| 5 Penjelasan rekomendasi | Fakta, sumber, hasil perhitungan, skor dan jejak aturan | R10, R11 | Perbandingan paket dengan fakta dan aturan yang dapat ditelusuri |
| 6 Kelayakan urutan | Jadwal/sesi, waktu perjalanan, durasi, titik awal/akhir | R04, R05, R06 | Urutan dengan waktu tiba, tunggu, mulai, selesai, dan kembali |
| 7 Informasi tidak lengkap | Tarif/jadwal/rute/fasilitas dan status kelengkapannya | R09, R11 | Daftar fakta yang perlu diverifikasi tanpa menyamakan unknown dengan false |
| 8 Konflik dan alternatif | Pelanggaran kandidat serta permintaan asli | R09, R12 | Penyebab yang terbukti dan usulan perubahan, tanpa perubahan otomatis |

Implementasi CQ1/CQ2 memakai filter destinasi tunggal melalui kb/query_destinasi.pl. Filter kategori bermakna OR, dengan profil wisatawan, batas tiket, fasilitas, dan jendela kunjungan dari permintaan. Perjalanan, kategori wajib paket, dan urutan paket tidak dinilai pada query ini. Skrip scripts/evaluate_cq.py menjalankan 8 skenario kemampuan CQ pada simulasi dan melaporkan kesiapan data nyata. Hasilnya tidak membuktikan seluruh variasi pertanyaan proposal telah terjawab pada data nyata.

Untuk CQ1 yang menyebut harga di bawah Rp50.000, batas inklusif pada atribut max_ticket_per_person_rp diisi 49999 karena rupiah direpresentasikan sebagai integer. Untuk CQ3 yang menyebut total tiket Rp150.000 per orang, kasus demonstrasi dapat memakai satu wisatawan dengan budget_total_tickets_rp=150000. Pada permintaan kelompok, anggaran total harus dinyatakan secara eksplisit; jangan membagi total dengan jumlah wisatawan untuk menganggap tarif setiap orang sudah memenuhi batas yang sama.

## Penanganan hasil pencarian paket

Azhar membentuk kandidat dan Hazza menilai setiap kandidat. Jangan membuang destinasi hanya karena ada fakta belum diketahui jika fakta itu perlu dilaporkan sebagai kebutuhan verifikasi.

- Ada kandidat layak: tampilkan paket layak yang diurutkan. Kandidat belum pasti dapat dilaporkan terpisah.
- Tidak ada yang layak dan ada kandidat belum pasti: hasil pencarian belum dapat dipastikan; jangan menyatakan mustahil.
- Semua kandidat dalam ruang pencarian lengkap terbukti gagal: nyatakan tidak ada paket layak dalam cakupan tersebut.
- Pencarian dihentikan sebelum lengkap: laporkan pencarian belum lengkap. Batas jumlah keluaran bukan bukti semua kandidat gagal.

Alasan kegagalan dari beberapa kandidat tidak otomatis merupakan himpunan konflik minimum. Versi awal cukup menyajikan alasan konkret yang dapat dibuktikan dan mengevaluasi ulang alternatif yang diusulkan.

