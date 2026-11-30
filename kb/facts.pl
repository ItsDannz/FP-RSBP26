:- encoding(utf8).
% Dihasilkan oleh scripts/convert_facts.py; perbarui data JSON sumber.
% unknown = nilai belum diketahui; false = bukti negatif; 0 = nol diketahui.
% Lihat kb_dataset_kind/1 untuk membedakan simulasi dari data nyata.

:- dynamic kb_dataset_kind/1.
kb_dataset_kind('nyata').

:- dynamic source/5.
source('SRC001', 'resmi', 'https://tiketwisata.surabaya.go.id/destination/montp-monumen-tugu-pahlawan', '2026-11-29', '').
source('SRC002', 'komunitas', 'raw/SRC002_2026-11-29_Destinasi.csv', '2026-11-29', '').
source('SRC003', 'resmi', 'https://tiketwisata.surabaya.go.id/destination/msura-museum-surabaya', '2026-11-29', '').
source('SRC004', 'resmi', 'https://tiketwisata.surabaya.go.id/destination/msntp-museum-sepuluh-nopember', '2026-11-29', '').
source('SRC005', 'komunitas', 'https://maps.app.goo.gl/2sVZwHdG9FeAVBjV6', '2026-11-29', '').
source('SRC006', 'komunitas', 'https://maps.app.goo.gl/8vxRxeR4LMDPnZKw5', '2026-11-29', '').
source('SRC007', 'komunitas', 'https://maps.app.goo.gl/EG5AkwCixuqRkwiM6', '2026-11-29', '').
source('SRC008', 'komunitas', 'https://maps.app.goo.gl/uPEsQNqmVRziH6tV7', '2026-11-29', 'terverifikasi').
source('SRC009', 'resmi', 'https://maps.app.goo.gl/qvFoNaezv2uGo7Sc6', '2026-11-30', 'terverifikasi').

:- dynamic location/4.
location('LOC001', 'Jalan Tunjungan', -7.25918000729017, 112.73889475303784).
location('LOC002', 'Lokasi destinasi Monumen Tugu Pahlawan', -7.246925999999999, 112.73781).
location('LOC003', 'Lokasi destinasi Museum Surabaya Gedung Siola', -7.255783854656503, 112.73767674880982).
location('LOC004', 'Lokasi destinasi Museum Sepuluh November', -7.246925999999999, 112.73781).

:- dynamic destination/4.
destination('DEST001', 'Monumen Tugu Pahlawan', 'LOC002', 'outdoor').
destination('DEST002', 'Museum Sepuluh November', 'LOC004', 'indoor').
destination('DEST003', 'Museum Surabaya Gedung Siola', 'LOC003', 'indoor').

:- dynamic category/2.
category('DEST001', 'budaya').
category('DEST001', 'edukasi').
category('DEST002', 'budaya').
category('DEST002', 'edukasi').
category('DEST003', 'budaya').
category('DEST003', 'edukasi').

:- dynamic facility/3.
facility('DEST001', 'akses_kursi_roda', true).
facility('DEST001', 'tempat_ibadah', true).
facility('DEST001', 'ramah_anak', true).
facility('DEST002', 'akses_kursi_roda', true).
facility('DEST002', 'tempat_ibadah', true).
facility('DEST002', 'ramah_anak', true).
facility('DEST003', 'akses_kursi_roda', unknown).
facility('DEST003', 'tempat_ibadah', true).
facility('DEST003', 'ramah_anak', unknown).

:- dynamic payment_method/2.
payment_method('DEST001', 'tunai').
payment_method('DEST001', 'qris').
payment_method('DEST002', 'tunai').
payment_method('DEST002', 'qris').
payment_method('DEST003', 'qris').

:- dynamic payment_list_complete/2.
payment_list_complete('DEST001', true).
payment_list_complete('DEST002', true).
payment_list_complete('DEST003', true).

:- dynamic schedule/8.
schedule('SCH001', 'DEST001', '2026-12-07', unknown, unknown, unknown, 'closed', true).
schedule('SCH002', 'DEST002', unknown, unknown, '2026-11-30', '2026-12-06', 'closed', true).
schedule('SCH003', 'DEST003', '2026-11-30', unknown, unknown, unknown, 'closed', true).
schedule('SCH004', 'DEST003', unknown, unknown, '2026-12-01', '2026-12-06', 'open', true).

:- dynamic visit_window/3.
visit_window('SCH004', 480, 600).
visit_window('SCH004', 600, 720).
visit_window('SCH004', 720, 900).

:- dynamic tariff/8.
tariff('TAR_DEST001_UMUM', 'DEST001', 'umum', unknown, unknown, '2026-11-30', '2026-12-06', unknown).
tariff('TAR_DEST002_UMUM', 'DEST002', 'umum', unknown, unknown, '2026-11-30', '2026-12-06', unknown).
tariff('TAR_DEST002_PELAJAR_SURABAYA', 'DEST002', 'pelajar_surabaya', unknown, unknown, '2026-11-30', '2026-12-06', 0).
tariff('TAR_DEST003_WNI_UMUM', 'DEST003', 'wni_umum', unknown, unknown, '2026-12-01', '2026-12-06', 7000).
tariff('TAR_DEST003_PELAJAR_SURABAYA', 'DEST003', 'pelajar_surabaya', unknown, unknown, '2026-12-01', '2026-12-06', 0).
tariff('TAR_DEST003_PELAJAR_NON_SURABAYA', 'DEST003', 'pelajar_non_surabaya', unknown, unknown, '2026-12-01', '2026-12-06', 3500).
tariff('TAR_DEST003_WNA_UMUM', 'DEST003', 'wna_umum', unknown, unknown, '2026-12-01', '2026-12-06', 15000).

:- dynamic tariff_conditions/2.
tariff_conditions('TAR_DEST001_UMUM', ['anak_diatas_2_tahun_wajib_daftar_sendiri']).
tariff_conditions('TAR_DEST002_UMUM', []).
tariff_conditions('TAR_DEST002_PELAJAR_SURABAYA', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST003_WNI_UMUM', []).
tariff_conditions('TAR_DEST003_PELAJAR_SURABAYA', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST003_PELAJAR_NON_SURABAYA', []).
tariff_conditions('TAR_DEST003_WNA_UMUM', []).

:- dynamic fact_source/2.
fact_source('LOC001', 'SRC009').
fact_source('LOC002', 'SRC002').
fact_source('LOC003', 'SRC002').
fact_source('LOC004', 'SRC002').
fact_source('DEST001', 'SRC001').
fact_source('DEST001', 'SRC007').
fact_source('DEST001', 'SRC008').
fact_source('DEST002', 'SRC004').
fact_source('DEST002', 'SRC007').
fact_source('DEST002', 'SRC008').
fact_source('DEST003', 'SRC003').
fact_source('SCH001', 'SRC001').
fact_source('SCH002', 'SRC004').
fact_source('SCH003', 'SRC003').
fact_source('SCH004', 'SRC003').
fact_source('TAR_DEST001_UMUM', 'SRC001').
fact_source('TAR_DEST002_UMUM', 'SRC004').
fact_source('TAR_DEST002_PELAJAR_SURABAYA', 'SRC004').
fact_source('TAR_DEST003_WNI_UMUM', 'SRC003').
fact_source('TAR_DEST003_PELAJAR_SURABAYA', 'SRC003').
fact_source('TAR_DEST003_PELAJAR_NON_SURABAYA', 'SRC003').
fact_source('TAR_DEST003_WNA_UMUM', 'SRC003').
