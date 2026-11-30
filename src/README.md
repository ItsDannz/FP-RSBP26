# Pengerjaan Program dan Integrasi

Azhar menghubungkan permintaan wisatawan, pembentukan kandidat, penalaran Hazza, dan tampilan hasil. Faqih menjaga kesesuaian data dengan model yang dibaca program.

| File | Yang dilanjutkan |
|---|---|
| main.py | Input, pemanggilan modul, tampilan hasil dan kesalahan |
| data_loader.py | Pemeriksaan skema, tipe, dan referensi ID sesuai kontrak; saat ini baru validasi dasar |
| planner.py | Orkestrasi penilaian kandidat, kelengkapan pencarian, dan pemilihan paket |
| prolog_bridge.py | Pemanggilan evaluate_candidate/3 serta konversi JSON/Prolog |
| __init__.py | Penanda paket Python |

Jalankan dari folder utama:

```bash
python -m src.main --demo
python -m src.main --list-candidates
```

--demo menampilkan hitungan acuan. --list-candidates baru menampilkan urutan yang belum dinilai. --evaluate masih melaporkan bridge yang belum tersedia. Aturan Prolog Hazza sudah dapat dipanggil melalui evaluate_candidate/3 setelah kb/muat_kb.pl dimuat.

Sepakati bentuk Request, string/atom, null/unknown, serta format hasil bersama Hazza sebelum menulis bridge. Gunakan satu implementasi aturan penilaian, lalu tampilkan hasilnya dari main.py.

# Pengerjaan Program dan Integrasi

Menghubungkan permintaan wisatawan, pembentukan kandidat, penalaran Hazza, dan tampilan hasil. Faqih menjaga kesesuaian data dengan model yang dibaca program.

| File | Yang dilanjutkan |
|---|---|
| main.py | Input CLI (`--demo`, `--list-candidates`, `--evaluate`, `--plan`), pemanggilan modul, tampilan hasil JSON/teks (`--format text`), dan penyimpanan berkas (`--output`) |
| data_loader.py | Pemeriksaan skema, tipe data, rentang waktu, referensi ID (`validate_knowledge`, `validate_request`), serta pemuatan fakta perjalanan (`load_travel_times`) |
| planner.py | Pembentukan kandidat (`generate_candidates`), orkestrasi evaluasi (`plan_packages`), perankingan paket layak (`rank_feasible`), status kelengkapan pencarian, dan ringkasan konflik/usulan |
| prolog_bridge.py | Pemanggilan `evaluate_candidate/3` melalui SWI-Prolog (`swipl`) serta konversi JSON/Prolog dengan mempertahankan perbedaan `null` (`unknown`), `false`, dan `0` |
| __init__.py | Penanda paket Python |

Jalankan dari folder utama:

```bash
python -m src.main --demo
python -m src.main --demo --format text
python -m src.main --list-candidates
python -m src.main --evaluate --route SIM_A SIM_B --format text
python -m src.main --plan --format text --output output/hasil-rekomendasi.json
```

`--demo` menampilkan hitungan acuan simulasi (ditandai secara eksplisit sebagai contoh). `--list-candidates` menampilkan urutan kandidat beserta informasi kelengkapan daftar. `--evaluate` dan `--plan` memanggil mesin penalaran Prolog (`kb/rules.pl`) melalui `src/prolog_bridge.py`.
