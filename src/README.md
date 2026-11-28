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
