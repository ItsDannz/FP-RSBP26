# Menggunakan Data dan Kasus Contoh

Semua data di folder ini merupakan simulasi untuk pengembangan bersama. Faqih menyimpan fakta destinasi nyata pada data/kb-nyata.json.

| File | Cara menggunakan |
|---|---|
| kb-simulasi.json | Dataset kecil agar aturan dan integrasi dapat dikerjakan bersamaan |
| contoh-satu-destinasi.json | Acuan cara menghubungkan sumber, lokasi, destinasi, jadwal, dan tarif |
| permintaan.json | Contoh masukan wisatawan; salin untuk membuat skenario baru |
| hasil-diharapkan.json | Pembanding hitungan SIM_A → SIM_B: Rp60.000 dan tiba akhir 11.35 |
| kasus-uji.json | Daftar perubahan terhadap data/permintaan dasar serta hasil yang diharapkan |

Hazza memakai data dan hasil acuan untuk aturan, Azhar memakainya untuk integrasi, dan Faqih mempelajari strukturnya untuk fakta nyata. Bila contoh diubah, hitung ulang hasil secara independen dan tinjau bersama sebelum mengganti acuan. Pembacaan hasil-diharapkan.json oleh --demo hanya memperlihatkan format dan hitungan contoh.
