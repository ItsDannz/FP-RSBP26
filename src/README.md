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

`plan_packages(kb, request, max_candidates=None)` mengembalikan `ranked_feasible`, `unranked_feasible`, `uncertain`, `infeasible`, `search_complete`, `ranking_complete`, serta ringkasan konflik. `max_candidates` membatasi kandidat yang benar-benar dievaluasi. Peringkat dan saran berasal dari Prolog; skor null tidak diganti dengan skor buatan.

`--request` dipilih otomatis menurut jenis KB jika tidak diberikan. Saat `--evaluate` memakai KB nyata, berikan `--route DEST001 DEST003`; rute bawaan SIM_A SIM_B hanya untuk simulasi. `--demo` tetap berupa hitungan acuan tersimpan dan diberi label tersebut.

Kesalahan struktur masukan atau kegagalan runtime dilaporkan sebagai kesalahan program dengan exit code 2. Fakta domain yang belum diketahui menghasilkan status belum pasti, bukan error runtime.

## Tampilan dan query destinasi

```bash
python -m src.main --recommend --format text --top 3
python -m src.main --recommend --format text --verbose
python -m src.main --filter-destinations --categories alam budaya --format text
```

`--top` membatasi tampilan paket, sedangkan `--max-candidates` membatasi evaluasi. JSON dan `--output` menyimpan semua hasil yang dievaluasi. `--verbose` membuka seluruh kandidat, sumber beserta URL/tanggal, dan jejak aturan. Ringkasan kandidat gagal tetap ditampilkan ketika paket layak tersedia; kebutuhan verifikasi dan saran berulang digabungkan.

Kekurangan informasi dikelompokkan menurut status: kandidat belum pasti, informasi tambahan paket layak bila ada, dan kandidat yang sudah gugur. Tampilan biasa hanya menambahkan kekurangan pada kandidat gugur yang belum disebutkan; `--verbose` memuat semua kelompok secara lengkap. Hitungan per kekurangan hanya menghitung kandidat pada kelompok status itu. JSON dan keputusan Prolog tetap utuh.

Catatan kunjungan/pemesanan pada tampilan biasa digabungkan menurut destinasi dan teks yang sama, sehingga catatan identik dari beberapa kategori tarif tidak diulang. Tampilan rinci mempertahankan ID tarif dan sumber. Satu kandidat dapat melanggar beberapa aturan; hitungan per alasan pada ringkasan kegagalan dapat tumpang tindih.

`filter_destinations(kb, request, categories=[...])` memanggil Prolog dan menghasilkan `matched`, `uncertain`, serta `infeasible`. Filter kategori bermakna OR. Budget kelompok, batas tarif individu, fasilitas, pembayaran, cuaca, durasi, dan jendela kunjungan diperiksa; titik awal/akhir, jumlah destinasi, kategori wajib paket, dan perjalanan tidak dihitung. Hasil cocok pada query ini belum membuktikan suatu itinerary layak.
