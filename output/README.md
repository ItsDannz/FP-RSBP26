# Hasil program

Folder ini menyimpan artefak hasil, bukan sumber utama fakta.

- `travel_times.json`: bundle sumber dan estimasi perjalanan yang dapat diserahkan kepada Faqih.
- `kb-dengan-travel-times.json`: KB lengkap setelah estimasi perjalanan digabungkan.
- `hasil-portal.json`: rekomendasi berdasarkan contoh permintaan seluruh portal, disimpan melalui --request data/permintaan-portal.json.
- `evaluasi-cq.json`: keluaran 8 skenario simulasi serta kesiapan data nyata.
- Hasil rekomendasi bisa dibuat melalui `python -m src.main --recommend --format text --output output/hasil-simulasi.json`.

Tinjau hasil pengambilan sebelum menggabungkannya ke `data/kb-nyata.json`, kemudian konversikan ulang fakta aplikasi. Jangan mengambil seluruh KB lama dari output untuk menimpa perubahan fakta yang lebih baru; gabungkan rekaman perjalanan beserta sumber yang sesuai.

Berkas hasil diabaikan Git, kecuali README dan .gitkeep. Jika artefak evaluasi diperlukan dalam laporan/repo, simpan secara sengaja beserta identitas dataset dan permintaan.
