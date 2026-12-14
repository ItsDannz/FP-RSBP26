# Hasil program

Folder ini menyimpan artefak hasil, bukan sumber utama fakta. Sumber utama tetap `data/kb-nyata.json`.

- `evaluasi-cq.json`: keluaran terbaru 8 skenario simulasi serta kesiapan data nyata.
- `arsip/2026-12-01/`: artefak lama (`kb-dengan-travel-times.json`, `travel_times.json`, `hasil-nyata.json`, `hasil-portal.json`, `cq3-sim.json`) yang masih memakai 13 destinasi/182 pasangan. Jangan dipakai sebagai acuan data aktif.
- Hasil rekomendasi baru bisa dibuat melalui `python -m src.main --recommend --format text --output output/hasil-simulasi.json`.

Tinjau hasil pengambilan sebelum menggabungkannya ke `data/kb-nyata.json`, kemudian konversikan ulang fakta aplikasi. Jangan mengambil seluruh KB lama dari output untuk menimpa perubahan fakta yang lebih baru; gabungkan rekaman perjalanan beserta sumber yang sesuai.

Berkas hasil diabaikan Git, kecuali README dan .gitkeep. Jika artefak evaluasi diperlukan dalam laporan/repo, simpan secara sengaja beserta identitas dataset dan permintaan.
