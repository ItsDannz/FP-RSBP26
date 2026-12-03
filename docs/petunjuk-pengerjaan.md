# Petunjuk Pengerjaan File dan Folder

Gunakan panduan ini untuk mengetahui apa yang perlu diisi, siapa yang mengerjakan, dan kapan hasilnya siap digabungkan. Semua perintah dijalankan dari terminal VS Code pada folder utama proyek. Pada sistem yang memakai nama python3, ganti python dengan python3.

## Mulai dari bagian masing masing

| Anggota | Buka lebih dahulu | Pekerjaan pertama | Hasil yang diserahkan |
|---|---|---|---|
| Hazza | aturan-dan-cq.md, kontrak-modul.md, kb/rules.pl | Terapkan tarif dan total biaya, lalu jadwal serta batas waktu pada data simulasi | Penilaian satu urutan dengan biaya, jadwal, status, dan jejak aturan |
| Faqih | model-data.md, data/README.md, data/kb-nyata.json | Isi tiga destinasi nyata beserta jadwal, tarif, sumber, dan kelengkapan | Fakta yang konsisten dan dapat dikonversi ke Prolog |
| Azhar | src/README.md, kontrak-modul.md | Hubungkan kandidat ke mesin penalaran dan tampilkan hasil sebenarnya | Alur permintaan → kandidat → penilaian → keluaran |

Ketiganya dapat mulai bersamaan menggunakan examples. Sepakati perubahan atribut, format Request, dan representasi string/atom sebelum mengubah kontrak yang digunakan anggota lain.

## Dokumen pada folder utama

| File | Yang dikerjakan | Penanggung jawab |
|---|---|---|
| README.md | Perbarui cara menjalankan, status fitur, dan tautan panduan ketika perilaku program berubah | Bersama; Azhar menjaga petunjuk menjalankan |
| model-data.md | Jelaskan entitas, atribut, relasi, satuan, sumber, dan arti data belum diketahui | Faqih, ditinjau Hazza |
| aturan-dan-cq.md | Catat aturan yang benar-benar diimplementasikan serta hubungan ke delapan CQ | Hazza |
| kontrak-modul.md | Samakan bentuk masukan, keluaran, dan pesan kesalahan antarbagian | Hazza dan Azhar; Faqih meninjau kebutuhan data |
| pembagian-tugas.md | Sesuaikan pemilik pekerjaan dan hasil integrasi jika pembagian berubah | Bersama |
| requirements.txt | Tambahkan dependensi Python yang benar-benar digunakan; saat ini cukup standard library | Anggota yang menambahkan dependensi |
| FP-RSBP26.code-workspace | Buka untuk memuat proyek di VS Code; sesuaikan hanya bila kebutuhan workspace berubah | Azhar |
| .gitignore | Atur berkas hasil, cache, dan lingkungan lokal yang tidak perlu masuk Git | Azhar |

## Folder data

| Bagian | Cara mengerjakan | Tanda siap |
|---|---|---|
| data/raw/ | Simpan bahan sumber asli. Pakai nama yang mengandung ID sumber, tanggal, dan isi, misalnya SRC001_2026-11-28_tarif.html | Bahan dapat dicocokkan dengan source_ids pada KB |
| data/kb-nyata.json | Masukkan sumber, lokasi, destinasi, jadwal, tarif, dan estimasi perjalanan yang telah diperiksa | ID unik, kondisi berlaku jelas, sumber dapat ditelusuri, informasi belum diketahui ditandai |
| data/kb-nyata.template.json | Gunakan sebagai acuan struktur untuk berkas baru; pertahankan templat tetap kosong | Struktur sesuai versi format yang digunakan |

Faqih mengelola fakta destinasi; Azhar menyerahkan rekaman travel_times beserta sumbernya untuk digabungkan. Simpan tarif menurut kategori pengunjung dan tanggal/hari yang berlaku. Nilai null, false, dan 0 memiliki arti berbeda. Bila beberapa sumber mendukung atribut berbeda, gunakan field_sources sesuai model-data.md.

Setelah data nyata siap, hasilkan fakta formal:

```bash
python -m scripts.convert_facts --input data/kb-nyata.json --output kb/facts.pl
```

Konversi mengganti isi facts.pl dengan dataset masukan. Untuk tes Hazza, gunakan kb/facts_simulate.pl tanpa mengganti facts.pl aplikasi. Pastikan seluruh anggota mengetahui dataset mana yang sedang dipakai.

## Folder kb

| File | Cara mengerjakan | Penanggung jawab |
|---|---|---|
| kb/facts.pl | Berisi fakta aplikasi hasil konversi. Periksa hasil konversi dari JSON. Perbaiki fakta melalui JSON sumber, lalu konversikan ulang | Faqih; Hazza memeriksa kebutuhan predikat |
| kb/facts_simulate.pl | Fakta simulasi khusus tes dan contoh query, terpisah dari facts.pl | Hazza |
| kb/rules.pl | Enam kelompok syarat kelayakan dan tiga status keputusan | Hazza |
| kb/perhitungan.pl | Perhitungan serta bukti tarif, jadwal, perjalanan, dan kebutuhan | Hazza |
| kb/mesin.pl | Penyiapan paket, hasil, pemeringkatan, dan ringkasan pencarian | Hazza |
| kb/muat_kb.pl | Pintu masuk query interaktif yang memuat fakta aplikasi bersama aturan | Hazza |
| kb/bridge_cli.pl | Antarmuka JSON, evaluasi batch, peringkat, dan ringkasan melalui satu mesin Prolog | Hazza dan Azhar |
| kb/query_destinasi.pl | Penyaringan destinasi tunggal CQ1/CQ2 | Hazza; Azhar mengintegrasikan CLI |

Untuk Hazza, urutan yang disarankan adalah R02–R03 untuk biaya, R04–R06 untuk jadwal, kemudian R07–R09 untuk kebutuhan wajib dan status. Lengkapi R01, R10–R12 untuk struktur paket, preferensi, penjelasan, dan alternatif. R09 harus membedakan pelanggaran terbukti dari kebutuhan verifikasi.

Uji setiap aturan dengan masukan yang memenuhi syarat, melanggar syarat, dan memiliki fakta penting yang belum diketahui. Target awal SIM_A → SIM_B adalah Rp60.000 dan selesai 11.35. Angka itu menjadi pembanding hitungan, bukan nilai tetap dalam kode.

## Folder src

| File | Isi yang perlu dikerjakan | Tanda siap |
|---|---|---|
| src/main.py | Input permintaan, pemanggilan modul, dan pemilihan mode | Pengguna dapat menjalankan satu alur dengan hasil inferensi sebenarnya |
| src/presentation.py | Ringkasan hasil, rincian --verbose, sumber, dan kebutuhan verifikasi | Informasi dapat dibaca tanpa mengubah keputusan Prolog |
| src/data_loader.py | Pemuatan format KB; lengkapi pemeriksaan referensi, tipe data, dan kesalahan masukan sesuai kontrak | Fakta yang tidak lengkap tetap dibedakan dari struktur data tidak sah |
| src/planner.py | Pembentukan kombinasi dan urutan, kemudian orkestrasi penilaian dan pemilihan paket | Kandidat dipanggil ke satu mesin penalaran, dengan status kelengkapan pencarian yang jelas |
| src/prolog_bridge.py | Hubungkan Python ke evaluate_candidate/3, normalkan JSON/Prolog, dan kembalikan hasil sesuai kontrak | Hasil Prolog sampai ke Python tanpa perubahan arti null, false, dan 0 |
| src/__init__.py | Penanda paket Python; pertahankan agar modul bisa dijalankan dari root | Import paket berjalan |

Azhar mengelola integrasi src. Faqih menjaga kebutuhan model pada data_loader, dan Hazza menentukan semantik hasil penalaran. Hindari menulis ulang aturan biaya atau jadwal di main.py.

## Folder scripts

| File | Pekerjaan |
|---|---|
| scripts/convert_facts.py | Pertahankan pemetaan fakta dan sumber dari JSON ke Prolog; sesuaikan bersama Faqih dan Hazza jika skema berubah |
| scripts/collect_travel_times.py | Pengambilan OSRM, penggabungan estimasi berarah, dan ekspor bundle untuk Faqih; Azhar meninjau koordinat serta hasilnya |
| scripts/evaluate_cq.py | Menjalankan 8 skenario CQ simulasi dan melaporkan kesiapan KB nyata |
| scripts/__init__.py | Penanda paket agar skrip dapat dijalankan dengan python -m scripts.nama_modul |

Pengambilan OSRM sudah tersedia. Refresh gagal mempertahankan estimasi yang sudah diketahui; hasil baru yang belum tersedia tetap unknown. Jangan mengisi waktu tempuh 0 sebagai pengganti permintaan rute yang gagal. Petunjuk ekspor `travel_times.json` ada di [scripts/README.md](../scripts/README.md).

## Folder examples

| File | Penggunaan |
|---|---|
| kb-simulasi.json | Dataset bersama untuk mengembangkan aturan sebelum fakta nyata lengkap |
| contoh-satu-destinasi.json | Pelajari hubungan sumber, lokasi, destinasi, jadwal, dan tarif saat memasukkan data |
| permintaan.json | Contoh masukan wisatawan; salin untuk mencoba perubahan anggaran, waktu, atau kebutuhan |
| hasil-diharapkan.json | Bandingkan hasil implementasi dengan hitungan acuan |
| kasus-uji.json | Gunakan 16 variasi kasus untuk menyusun pengujian penalaran |

Jika contoh diubah, hitung ulang hasil yang diharapkan secara independen dan tinjau bersama. Semua data contoh tetap berlabel simulasi. Menampilkan hasil-diharapkan.json belum menunjukkan mesin penalaran berjalan.

## Folder tests

| File | Pekerjaan | Penanggung jawab |
|---|---|---|
| tests/test_rules.pl | Pengujian penalaran serta perbandingan dengan jawaban acuan | Hazza |
| tests/fixtures/ | Permintaan simulasi khusus tes; faktanya berada di kb/facts_simulate.pl | Hazza |
| tests/test_project.py | Pemeriksaan konversi dan pembentukan kandidat | Pemilik modul |
| tests/test_integration.py | Bridge aktual, pencarian, peringkat, usulan, tarif bersyarat, CQ, dan konsistensi fakta | Hazza dan Azhar |
| tests/test_travel_times.py | Pembaruan OSRM, kegagalan, sumber, dan pelestarian estimasi | Azhar |

Jalankan pemeriksaan Python yang sudah tersedia:

```bash
python -m unittest discover -s tests -v
```

Suite Python berisi 107 metode tes. test_rules.pl berisi 50 tes dan memakai fixture khusus. Dengan SWI-Prolog tersedia, jalankan pada proses tersendiri:

```bash
swipl -q -s tests/test_rules.pl -g run_tests -t halt
```

Catat hasil aktual, hasil yang diharapkan, dan alasan perbedaannya. Jumlah pengujian komponen Python tidak membuktikan CQ sudah terjawab.

## Folder output dan konfigurasi

- output/ menyimpan hasil menjalankan program, seperti paket rekomendasi atau rekap evaluasi. Gunakan `--output output/hasil.json` untuk menyimpan rekomendasi atau evaluasi.
- output/README.md adalah panduan yang ikut Git; berkas hasil lainnya diabaikan oleh .gitignore. Pilih hasil evaluasi yang perlu dilaporkan untuk disertakan secara sengaja.
- .vscode/extensions.json berisi rekomendasi ekstensi Python, sedangkan .vscode/launch.json menyediakan debug evaluasi serta rekomendasi simulasi/nyata. Keduanya diperbarui Azhar jika cara menjalankan berubah.
- docs/ menyimpan petunjuk penggunaan dan pengerjaan. Perbarui panduan yang terkait saat mengubah alur atau kontrak.
- .gitkeep mempertahankan folder kosong dalam Git. Berkas itu tidak berisi data atau kode domain.

## Integrasi pertama

1. Semua anggota memakai contoh dan versi format yang sama.
2. Hazza menilai satu urutan dan membandingkan jadwal serta biaya dengan hitungan manual.
3. Azhar menghubungkan hasil tersebut ke terminal; Faqih memasukkan kumpulan fakta nyata pertama.
4. Uji satu paket layak, satu pelanggaran, dan satu kasus belum pasti.
5. Periksa seluruh delapan CQ, dokumentasikan bagian yang belum diimplementasikan, lalu perluas evaluasi.

Perluasan fakta seluruh portal dicatat pada [katalog-portal.md](katalog-portal.md). Faqih meninjau fakta dan sumber baru; Azhar meninjau lokasi, matriks dan contoh permintaan; Hazza memeriksa keputusan serta kategori tarif. `data/permintaan-portal.json` adalah contoh tambahan, bukan pengganti input wisatawan.
