:- encoding(utf8).
% FAKTA SIMULASI UNTUK TES DAN CONTOH QUERY. Terpisah dari facts.pl Faqih.
% Salinan tetap dari examples/kb-simulasi.json untuk kasus uji Hazza.
% Perubahan data aplikasi milik Faqih tidak mengubah jawaban acuan tes.
% unknown = nilai belum diketahui; false = bukti negatif; 0 = nol diketahui.
% Lihat kb_dataset_kind/1 untuk membedakan simulasi dari data nyata.

:- dynamic kb_dataset_kind/1.
kb_dataset_kind('simulasi').

:- dynamic source/5.
source('SIM_001', 'simulasi', unknown, unknown, 'simulasi').

:- dynamic location/4.
location('LOC_000', 'Titik awal dan akhir simulasi', unknown, unknown).
location('LOC_001', 'Lokasi destinasi simulasi A', unknown, unknown).
location('LOC_002', 'Lokasi destinasi simulasi B', unknown, unknown).
location('LOC_003', 'Lokasi destinasi simulasi C', unknown, unknown).
location('LOC_004', 'Lokasi destinasi simulasi D', unknown, unknown).

:- dynamic destination/4.
destination('SIM_A', 'Museum Simulasi A', 'LOC_001', 'indoor').
destination('SIM_B', 'Taman Simulasi B', 'LOC_002', 'outdoor').
destination('SIM_C', 'Galeri Simulasi C', 'LOC_003', 'indoor').
destination('SIM_D', 'Kuliner Simulasi D', 'LOC_004', 'indoor').

:- dynamic category/2.
category('SIM_A', 'budaya').
category('SIM_A', 'edukasi').
category('SIM_B', 'alam').
category('SIM_B', 'edukasi').
category('SIM_C', 'budaya').
category('SIM_C', 'edukasi').
category('SIM_D', 'kuliner').

:- dynamic facility/3.
facility('SIM_A', 'akses_kursi_roda', true).
facility('SIM_A', 'tempat_ibadah', true).
facility('SIM_A', 'ramah_anak', true).
facility('SIM_B', 'akses_kursi_roda', true).
facility('SIM_B', 'tempat_ibadah', true).
facility('SIM_B', 'ramah_anak', true).
facility('SIM_C', 'akses_kursi_roda', unknown).
facility('SIM_C', 'tempat_ibadah', true).
facility('SIM_C', 'ramah_anak', true).
facility('SIM_D', 'akses_kursi_roda', true).
facility('SIM_D', 'tempat_ibadah', true).
facility('SIM_D', 'ramah_anak', unknown).

:- dynamic payment_method/2.
payment_method('SIM_A', 'tunai').
payment_method('SIM_A', 'qris').
payment_method('SIM_B', 'tunai').
payment_method('SIM_C', 'qris').
payment_method('SIM_D', 'tunai').
payment_method('SIM_D', 'qris').

:- dynamic payment_list_complete/2.
payment_list_complete('SIM_A', true).
payment_list_complete('SIM_B', true).
payment_list_complete('SIM_C', true).
payment_list_complete('SIM_D', true).

:- dynamic schedule/8.
schedule('SCH_A', 'SIM_A', '2026-12-07', unknown, unknown, unknown, 'open', true).
schedule('SCH_B', 'SIM_B', '2026-12-07', unknown, unknown, unknown, 'open', true).
schedule('SCH_C', 'SIM_C', '2026-12-07', unknown, unknown, unknown, 'open', true).
schedule('SCH_D', 'SIM_D', '2026-12-07', unknown, unknown, unknown, 'open', true).

:- dynamic visit_window/3.
visit_window('SCH_A', 540, 660).
visit_window('SCH_B', 600, 1020).
visit_window('SCH_C', 540, 960).
visit_window('SCH_D', 540, 1020).

:- dynamic tariff/8.
tariff('TAR_A_UMUM', 'SIM_A', 'umum', '2026-12-07', unknown, unknown, unknown, 20000).
tariff('TAR_A_PELAJAR', 'SIM_A', 'pelajar', '2026-12-07', unknown, unknown, unknown, 10000).
tariff('TAR_B_UMUM', 'SIM_B', 'umum', '2026-12-07', unknown, unknown, unknown, 10000).
tariff('TAR_B_PELAJAR', 'SIM_B', 'pelajar', '2026-12-07', unknown, unknown, unknown, 5000).
tariff('TAR_C_UMUM', 'SIM_C', 'umum', '2026-12-07', unknown, unknown, unknown, 15000).
tariff('TAR_C_PELAJAR', 'SIM_C', 'pelajar', '2026-12-07', unknown, unknown, unknown, 10000).
tariff('TAR_D_UMUM', 'SIM_D', 'umum', '2026-12-07', unknown, unknown, unknown, unknown).
tariff('TAR_D_PELAJAR', 'SIM_D', 'pelajar', '2026-12-07', unknown, unknown, unknown, unknown).

:- dynamic tariff_conditions/2.
tariff_conditions('TAR_A_UMUM', []).
tariff_conditions('TAR_A_PELAJAR', []).
tariff_conditions('TAR_B_UMUM', []).
tariff_conditions('TAR_B_PELAJAR', []).
tariff_conditions('TAR_C_UMUM', []).
tariff_conditions('TAR_C_PELAJAR', []).
tariff_conditions('TAR_D_UMUM', []).
tariff_conditions('TAR_D_PELAJAR', []).

:- dynamic travel_time/6.
travel_time('TT_LOC_000_LOC_001', 'LOC_000', 'LOC_001', 'mobil', 'estimated', 20).
travel_time('TT_LOC_000_LOC_002', 'LOC_000', 'LOC_002', 'mobil', 'estimated', 10).
travel_time('TT_LOC_000_LOC_003', 'LOC_000', 'LOC_003', 'mobil', 'estimated', 15).
travel_time('TT_LOC_000_LOC_004', 'LOC_000', 'LOC_004', 'mobil', 'estimated', 15).
travel_time('TT_LOC_001_LOC_000', 'LOC_001', 'LOC_000', 'mobil', 'estimated', 20).
travel_time('TT_LOC_001_LOC_002', 'LOC_001', 'LOC_002', 'mobil', 'estimated', 15).
travel_time('TT_LOC_001_LOC_003', 'LOC_001', 'LOC_003', 'mobil', 'estimated', 15).
travel_time('TT_LOC_001_LOC_004', 'LOC_001', 'LOC_004', 'mobil', 'estimated', 15).
travel_time('TT_LOC_002_LOC_000', 'LOC_002', 'LOC_000', 'mobil', 'estimated', 20).
travel_time('TT_LOC_002_LOC_001', 'LOC_002', 'LOC_001', 'mobil', 'estimated', 20).
travel_time('TT_LOC_002_LOC_003', 'LOC_002', 'LOC_003', 'mobil', 'estimated', 10).
travel_time('TT_LOC_002_LOC_004', 'LOC_002', 'LOC_004', 'mobil', 'estimated', 15).
travel_time('TT_LOC_003_LOC_000', 'LOC_003', 'LOC_000', 'mobil', 'estimated', 15).
travel_time('TT_LOC_003_LOC_001', 'LOC_003', 'LOC_001', 'mobil', 'estimated', 15).
travel_time('TT_LOC_003_LOC_002', 'LOC_003', 'LOC_002', 'mobil', 'estimated', 10).
travel_time('TT_LOC_003_LOC_004', 'LOC_003', 'LOC_004', 'mobil', 'estimated', 15).
travel_time('TT_LOC_004_LOC_000', 'LOC_004', 'LOC_000', 'mobil', 'estimated', 15).
travel_time('TT_LOC_004_LOC_001', 'LOC_004', 'LOC_001', 'mobil', 'estimated', 15).
travel_time('TT_LOC_004_LOC_002', 'LOC_004', 'LOC_002', 'mobil', 'estimated', 15).
travel_time('TT_LOC_004_LOC_003', 'LOC_004', 'LOC_003', 'mobil', 'estimated', 15).

:- dynamic fact_source/2.
fact_source('LOC_000', 'SIM_001').
fact_source('LOC_001', 'SIM_001').
fact_source('LOC_002', 'SIM_001').
fact_source('LOC_003', 'SIM_001').
fact_source('LOC_004', 'SIM_001').
fact_source('SIM_A', 'SIM_001').
fact_source('SIM_B', 'SIM_001').
fact_source('SIM_C', 'SIM_001').
fact_source('SIM_D', 'SIM_001').
fact_source('SCH_A', 'SIM_001').
fact_source('SCH_B', 'SIM_001').
fact_source('SCH_C', 'SIM_001').
fact_source('SCH_D', 'SIM_001').
fact_source('TAR_A_UMUM', 'SIM_001').
fact_source('TAR_A_PELAJAR', 'SIM_001').
fact_source('TAR_B_UMUM', 'SIM_001').
fact_source('TAR_B_PELAJAR', 'SIM_001').
fact_source('TAR_C_UMUM', 'SIM_001').
fact_source('TAR_C_PELAJAR', 'SIM_001').
fact_source('TAR_D_UMUM', 'SIM_001').
fact_source('TAR_D_PELAJAR', 'SIM_001').
fact_source('TT_LOC_000_LOC_001', 'SIM_001').
fact_source('TT_LOC_000_LOC_002', 'SIM_001').
fact_source('TT_LOC_000_LOC_003', 'SIM_001').
fact_source('TT_LOC_000_LOC_004', 'SIM_001').
fact_source('TT_LOC_001_LOC_000', 'SIM_001').
fact_source('TT_LOC_001_LOC_002', 'SIM_001').
fact_source('TT_LOC_001_LOC_003', 'SIM_001').
fact_source('TT_LOC_001_LOC_004', 'SIM_001').
fact_source('TT_LOC_002_LOC_000', 'SIM_001').
fact_source('TT_LOC_002_LOC_001', 'SIM_001').
fact_source('TT_LOC_002_LOC_003', 'SIM_001').
fact_source('TT_LOC_002_LOC_004', 'SIM_001').
fact_source('TT_LOC_003_LOC_000', 'SIM_001').
fact_source('TT_LOC_003_LOC_001', 'SIM_001').
fact_source('TT_LOC_003_LOC_002', 'SIM_001').
fact_source('TT_LOC_003_LOC_004', 'SIM_001').
fact_source('TT_LOC_004_LOC_000', 'SIM_001').
fact_source('TT_LOC_004_LOC_001', 'SIM_001').
fact_source('TT_LOC_004_LOC_002', 'SIM_001').
fact_source('TT_LOC_004_LOC_003', 'SIM_001').
