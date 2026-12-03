# Program dan integrasi

Azhar menangani alur permintaan → kandidat → Prolog → keluaran. Semua perintah dijalankan dari folder utama.

```bash
python -m src.main --list-candidates
python -m src.main --evaluate --route SIM_A SIM_B --format text
python -m src.main --recommend --format text --output output/hasil-simulasi.json
python -m src.main --recommend --kb data/kb-nyata.json --request data/permintaan-nyata.json --format text
```

| File | Fungsi |
|---|---|
| `main.py` | Memilih berkas masukan dan mode, serta menyimpan JSON lewat `--output` |
| `presentation.py` | Ringkasan, tampilan rinci, sumber, dan pengelompokan informasi yang berulang |
| `data_loader.py` | Memuat serta memvalidasi tipe, tanggal, periode, ID, sumber, kategori tarif, dan bukti syarat |
| `planner.py` | Membentuk urutan tanpa pengulangan dan mengelompokkan hasil; tidak menghitung ulang kebijakan R10/R12 |
| `prolog_bridge.py` | Membuat fakta sementara, menjalankan SWI-Prolog, dan mempertahankan null/false/0 |
| `../kb/bridge_cli.pl` | Antarmuka JSON; menilai seluruh kandidat dalam satu proses Prolog dan merangkum hasil |

`plan_packages(kb, request, max_candidates=None)` mengembalikan `ranked_feasible`, `unranked_feasible`, `conditional_feasible`, `uncertain`, `infeasible`, `search_complete`, `ranking_complete`, serta ringkasan konflik. `conditional_feasible` berisi paket `layak_bersyarat`: syarat lain terpenuhi, fasilitas wajib masih `null`, dan paket diperingkat terpisah dengan R10 tanpa mengalahkan paket layak. `max_candidates` membatasi kandidat yang benar-benar dievaluasi; jika dibatasi, fungsi memakai prefilter destinasi yang terbukti gagal dan pemilihan round-robin per destinasi pertama. Peringkat dan saran berasal dari Prolog; skor null tidak diganti dengan skor buatan.

`--request` dipilih otomatis menurut jenis KB jika tidak diberikan. Untuk KB nyata, input pengguna dipakai bila sudah mencakup seluruh destinasi; jika belum, contoh portal yang lengkap dipilih agar demo tidak berakhir "0 layak". Saat `--evaluate` memakai KB nyata, berikan `--route DEST001 DEST003`; rute bawaan SIM_A SIM_B hanya untuk simulasi. `--demo` tetap berupa hitungan acuan tersimpan dan diberi label tersebut.

Kesalahan struktur masukan atau kegagalan runtime dilaporkan sebagai kesalahan program dengan exit code 2. Fakta domain yang belum diketahui menghasilkan status belum pasti, bukan error runtime.

## Tampilan dan query destinasi

```bash
python -m src.main --recommend --format text --top 3
python -m src.main --recommend --format text --verbose
python -m src.main --filter-destinations --categories alam budaya --filter-mode schedule --format text
python -m src.main --filter-destinations --categories edukasi kuliner --filter-mode visit --format text
```

`--top` membatasi tampilan paket, sedangkan `--max-candidates` membatasi evaluasi. JSON dan `--output` menyimpan semua hasil yang dievaluasi. `--verbose` membuka seluruh kandidat, sumber beserta URL/tanggal, dan jejak aturan. Ringkasan kandidat gagal tetap ditampilkan ketika paket layak tersedia; kebutuhan verifikasi dan saran berulang digabungkan.

Kekurangan informasi dikelompokkan menurut status: kandidat belum pasti, informasi tambahan paket layak bila ada, dan kandidat yang sudah gugur. Tampilan biasa hanya menambahkan kekurangan pada kandidat gugur yang belum disebutkan; `--verbose` memuat semua kelompok secara lengkap. Hitungan per kekurangan hanya menghitung kandidat pada kelompok status itu. JSON dan keputusan Prolog tetap utuh.

Catatan kunjungan/pemesanan pada tampilan biasa digabungkan menurut destinasi dan teks yang sama, sehingga catatan identik dari beberapa kategori tarif tidak diulang. Tampilan rinci mempertahankan ID tarif dan sumber. Satu kandidat dapat melanggar beberapa aturan; hitungan per alasan pada ringkasan kegagalan dapat tumpang tindih.

`filter_destinations(kb, request, categories=[...], mode='auto')` memanggil Prolog dan menghasilkan `matched`, `conditional`, `uncertain`, serta `infeasible`. Filter kategori bermakna OR. Mode `schedule` untuk CQ1 hanya memeriksa status jadwal buka pada tanggal dan tidak mewajibkan durasi; mode `visit` untuk CQ2 memeriksa kunjungan dengan durasi; mode `auto` memilih menurut ketersediaan durasi atau `max_visit_duration_min`. Budget kelompok, batas tarif individu, fasilitas, pembayaran, dan cuaca tetap diperiksa. `preferred_facilities` dicatat sebagai preferensi tanpa memblokir; fasilitas wajib `null` menghasilkan `layak_bersyarat`. Titik awal/akhir, jumlah destinasi, kategori wajib paket, dan perjalanan tidak dihitung. Hasil cocok pada query ini belum membuktikan suatu itinerary layak.
