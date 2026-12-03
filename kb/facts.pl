:- encoding(utf8).
% Dihasilkan oleh scripts/convert_facts.py; perbarui data JSON sumber.
% unknown = nilai belum diketahui; false = bukti negatif; 0 = nol diketahui.
% Lihat kb_dataset_kind/1 untuk membedakan simulasi dari data nyata.

:- dynamic kb_dataset_kind/1.
kb_dataset_kind('nyata').

:- dynamic source/5.
source('SRC001', 'resmi', 'https://tiketwisata.surabaya.go.id/destination/montp-monumen-tugu-pahlawan', '2026-11-29', 'rujukan_lama_dilengkapi_snapshot_baru').
source('SRC002', 'komunitas', 'https://www.kaggle.com/datasets/aprabowo/indonesia-tourism-destination', '2026-11-29', 'asal_csv_terverifikasi_sha256').
source('SRC003', 'resmi', 'https://tiketwisata.surabaya.go.id/destination/msura-museum-surabaya', '2026-11-29', 'rujukan_lama_dilengkapi_snapshot_baru').
source('SRC004', 'resmi', 'https://tiketwisata.surabaya.go.id/destination/msntp-museum-sepuluh-nopember', '2026-11-29', 'rujukan_lama_dilengkapi_snapshot_baru').
source('SRC005', 'komunitas', 'https://maps.app.goo.gl/2sVZwHdG9FeAVBjV6', '2026-11-29', 'belum_diverifikasi_ulang').
source('SRC006', 'komunitas', 'https://maps.app.goo.gl/8vxRxeR4LMDPnZKw5', '2026-11-29', 'belum_diverifikasi_ulang').
source('SRC007', 'komunitas', 'https://maps.app.goo.gl/EG5AkwCixuqRkwiM6', '2026-11-29', 'belum_diverifikasi_ulang').
source('SRC008', 'komunitas', 'https://maps.app.goo.gl/uPEsQNqmVRziH6tV7', '2026-11-29', 'terverifikasi_oleh_pengumpul').
source('SRC009', 'komunitas', 'https://maps.app.goo.gl/qvFoNaezv2uGo7Sc6', '2026-11-30', 'terverifikasi_oleh_pengumpul').
source('SRC_OSRM_20261130T142528484874', 'estimasi', 'https://router.project-osrm.org/table/v1/driving/112.73889475303784,-7.25918000729017;112.73781,-7.246925999999999;112.73767674880982,-7.255783854656503;112.73781,-7.246925999999999?annotations=duration&skip_waypoints=true', '2026-11-30T14:25:28.484874+00:00', 'estimasi_osrm').
source('SRC010', 'resmi', 'https://tiketwisata.surabaya.go.id/info/price-list', '2026-12-01T00:58:46.684979+07:00', 'terverifikasi_halaman_resmi').
source('SRC011', 'resmi', 'https://tiketwisata.surabaya.go.id/destination/montp-monumen-tugu-pahlawan', '2026-12-01T00:58:46.605781+07:00', 'terverifikasi_halaman_resmi').
source('SRC012', 'resmi', 'https://tiketwisata.surabaya.go.id/destination/msntp-museum-sepuluh-nopember', '2026-12-01T00:58:46.605649+07:00', 'terverifikasi_halaman_resmi').
source('SRC013', 'resmi', 'https://tiketwisata.surabaya.go.id/destination/msura-museum-surabaya', '2026-12-01T00:58:46.606300+07:00', 'terverifikasi_halaman_resmi').
source('SRC014_20261201', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/oDOPbN7g/daily-shifts/20261201', '2026-12-01T00:59:55.369366+07:00', 'terverifikasi_api_bertanggal').
source('SRC014_20261202', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/oDOPbN7g/daily-shifts/20261202', '2026-12-01T00:59:55.373291+07:00', 'terverifikasi_api_bertanggal').
source('SRC014_20261203', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/oDOPbN7g/daily-shifts/20261203', '2026-12-01T00:59:55.367536+07:00', 'terverifikasi_api_bertanggal').
source('SRC014_20261204', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/oDOPbN7g/daily-shifts/20261204', '2026-12-01T00:59:55.430272+07:00', 'terverifikasi_api_bertanggal').
source('SRC014_20261205', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/oDOPbN7g/daily-shifts/20261205', '2026-12-01T00:59:55.446772+07:00', 'terverifikasi_api_bertanggal').
source('SRC014_20261206', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/oDOPbN7g/daily-shifts/20261206', '2026-12-01T00:59:55.434700+07:00', 'terverifikasi_api_bertanggal').
source('SRC014_20261207', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/oDOPbN7g/daily-shifts/20261207', '2026-12-01T00:59:55.494568+07:00', 'terverifikasi_api_bertanggal').
source('SRC015_20261201', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/354e7v6l/daily-shifts/20261201', '2026-12-01T00:59:55.505206+07:00', 'terverifikasi_api_bertanggal').
source('SRC015_20261202', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/354e7v6l/daily-shifts/20261202', '2026-12-01T00:59:55.516878+07:00', 'terverifikasi_api_bertanggal').
source('SRC015_20261203', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/354e7v6l/daily-shifts/20261203', '2026-12-01T00:59:55.556154+07:00', 'terverifikasi_api_bertanggal').
source('SRC015_20261204', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/354e7v6l/daily-shifts/20261204', '2026-12-01T00:59:55.563212+07:00', 'terverifikasi_api_bertanggal').
source('SRC015_20261205', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/354e7v6l/daily-shifts/20261205', '2026-12-01T00:59:55.572806+07:00', 'terverifikasi_api_bertanggal').
source('SRC015_20261206', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/354e7v6l/daily-shifts/20261206', '2026-12-01T00:59:55.614529+07:00', 'terverifikasi_api_bertanggal').
source('SRC015_20261207', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/354e7v6l/daily-shifts/20261207', '2026-12-01T00:59:55.618031+07:00', 'terverifikasi_api_bertanggal').
source('SRC016_20261201', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/9yOkPv8Z/daily-shifts/20261201', '2026-12-01T00:59:55.638264+07:00', 'terverifikasi_api_bertanggal').
source('SRC016_20261202', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/9yOkPv8Z/daily-shifts/20261202', '2026-12-01T00:59:55.681268+07:00', 'terverifikasi_api_bertanggal').
source('SRC016_20261203', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/9yOkPv8Z/daily-shifts/20261203', '2026-12-01T00:59:55.679361+07:00', 'terverifikasi_api_bertanggal').
source('SRC016_20261204', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/9yOkPv8Z/daily-shifts/20261204', '2026-12-01T00:59:55.698800+07:00', 'terverifikasi_api_bertanggal').
source('SRC016_20261205', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/9yOkPv8Z/daily-shifts/20261205', '2026-12-01T00:59:55.771918+07:00', 'terverifikasi_api_bertanggal').
source('SRC016_20261206', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/9yOkPv8Z/daily-shifts/20261206', '2026-12-01T00:59:55.772898+07:00', 'terverifikasi_api_bertanggal').
source('SRC016_20261207', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/9yOkPv8Z/daily-shifts/20261207', '2026-12-01T00:59:55.802181+07:00', 'terverifikasi_api_bertanggal').
source('SRC_OSRM_20261130T180538110558', 'estimasi', 'https://router.project-osrm.org/table/v1/driving/112.738895,-7.259180;112.737810,-7.246926;112.737995,-7.256297;112.737899,-7.245437?annotations=duration', '2026-11-30T18:05:38.110558+00:00', 'estimasi_osrm').
source('SRC_PORTAL_HOME_20261201', 'resmi', 'https://tiketwisata.surabaya.go.id/', '2026-12-01T01:23:58.648909+07:00', 'terverifikasi_snapshot').
source('SRC_PORTAL_PRICE_20261201', 'resmi', 'https://tiketwisata.surabaya.go.id/info/price-list', '2026-12-01T01:25:03.082263+07:00', 'terverifikasi_snapshot').
source('SRC_PORTAL_OSM_20261201', 'komunitas', 'https://overpass-api.de/api/interpreter?data=%5Bout%3Ajson%5D%5Btimeout%3A25%5D%3Bnwr%5B%22name%22~%22Kenjeran%7CTjokro%7CCokro%7CSoetomo%7CSutomo%7CPendidikan%7CSoepratman%7CSupratman%7COlahraga%7COlah+Raga%7CBung+Karno%7CBungkarno%7CJamboree%7CBalai+Pemuda%7CTaman+Prestasi%22%2Ci%5D%28-7.4%2C112.5%2C-7.15%2C112.9%29%3Bout+center+tags%3B', '2026-12-01T01:26:25.438269+07:00', 'poi_dicocokkan_belum_verifikasi_akses').
source('SRC_PORTAL_SIS_KENJERAN_20261201', 'resmi', 'https://sisparnas.kemenpar.go.id/p/85810', '2026-12-01T01:27:05.966716+07:00', 'terverifikasi_snapshot').
source('SRC_PORTAL_SIS_HOS_20261201', 'resmi', 'https://sisparnas.kemenpar.go.id/p/92202', '2026-12-01T01:28:50.414260+07:00', 'terverifikasi_snapshot').
source('SRC_PORTAL_DETAIL_0L4ZJ4lM', 'resmi', 'https://tiketwisata.surabaya.go.id/destination/thpke-taman-hiburan-pantai-kenjeran', '2026-12-01T01:24:38.094342+07:00', 'terverifikasi_snapshot').
source('SRC_PORTAL_API_0L4ZJ4lM_20261201', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/0L4ZJ4lM/daily-shifts/20261201', '2026-12-01T01:24:38.158312+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_0L4ZJ4lM_20261202', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/0L4ZJ4lM/daily-shifts/20261202', '2026-12-01T01:24:38.224832+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_0L4ZJ4lM_20261203', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/0L4ZJ4lM/daily-shifts/20261203', '2026-12-01T01:24:38.289345+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_0L4ZJ4lM_20261204', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/0L4ZJ4lM/daily-shifts/20261204', '2026-12-01T01:24:38.386755+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_0L4ZJ4lM_20261205', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/0L4ZJ4lM/daily-shifts/20261205', '2026-12-01T01:24:38.456406+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_0L4ZJ4lM_20261206', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/0L4ZJ4lM/daily-shifts/20261206', '2026-12-01T01:24:38.527124+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_0L4ZJ4lM_20261207', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/0L4ZJ4lM/daily-shifts/20261207', '2026-12-01T01:24:38.593358+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_0L4ZJ4lM_20261208', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/0L4ZJ4lM/daily-shifts/20261208', '2026-12-01T01:24:38.753622+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_0L4ZJ4lM_20261209', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/0L4ZJ4lM/daily-shifts/20261209', '2026-12-01T01:24:49.170257+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_DETAIL_354e7v6l', 'resmi', 'https://tiketwisata.surabaya.go.id/destination/msntp-museum-sepuluh-nopember', '2026-12-01T01:24:49.286554+07:00', 'terverifikasi_snapshot').
source('SRC_PORTAL_API_354e7v6l_20261201', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/354e7v6l/daily-shifts/20261201', '2026-12-01T01:24:49.352004+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_354e7v6l_20261202', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/354e7v6l/daily-shifts/20261202', '2026-12-01T01:24:49.426726+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_354e7v6l_20261203', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/354e7v6l/daily-shifts/20261203', '2026-12-01T01:24:49.494299+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_354e7v6l_20261204', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/354e7v6l/daily-shifts/20261204', '2026-12-01T01:24:49.601004+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_354e7v6l_20261205', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/354e7v6l/daily-shifts/20261205', '2026-12-01T01:24:49.693870+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_354e7v6l_20261206', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/354e7v6l/daily-shifts/20261206', '2026-12-01T01:24:49.752789+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_354e7v6l_20261207', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/354e7v6l/daily-shifts/20261207', '2026-12-01T01:24:49.815203+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_354e7v6l_20261208', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/354e7v6l/daily-shifts/20261208', '2026-12-01T01:24:50.005346+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_354e7v6l_20261209', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/354e7v6l/daily-shifts/20261209', '2026-12-01T01:24:50.176300+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_DETAIL_k0NoQOQB', 'resmi', 'https://tiketwisata.surabaya.go.id/destination/mdrso-museum-dr-soetomo', '2026-12-01T01:24:50.307331+07:00', 'terverifikasi_snapshot').
source('SRC_PORTAL_API_k0NoQOQB_20261201', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/k0NoQOQB/daily-shifts/20261201', '2026-12-01T01:24:50.380543+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_k0NoQOQB_20261202', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/k0NoQOQB/daily-shifts/20261202', '2026-12-01T01:24:50.460184+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_k0NoQOQB_20261203', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/k0NoQOQB/daily-shifts/20261203', '2026-12-01T01:24:50.515692+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_k0NoQOQB_20261204', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/k0NoQOQB/daily-shifts/20261204', '2026-12-01T01:24:50.574126+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_k0NoQOQB_20261205', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/k0NoQOQB/daily-shifts/20261205', '2026-12-01T01:24:50.665826+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_k0NoQOQB_20261206', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/k0NoQOQB/daily-shifts/20261206', '2026-12-01T01:24:50.728995+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_k0NoQOQB_20261207', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/k0NoQOQB/daily-shifts/20261207', '2026-12-01T01:24:50.785462+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_k0NoQOQB_20261208', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/k0NoQOQB/daily-shifts/20261208', '2026-12-01T01:24:50.954825+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_k0NoQOQB_20261209', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/k0NoQOQB/daily-shifts/20261209', '2026-12-01T01:24:51.217094+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_DETAIL_RWv5k4ED', 'resmi', 'https://tiketwisata.surabaya.go.id/destination/mpend-museum-pendidikan', '2026-12-01T01:24:51.312234+07:00', 'terverifikasi_snapshot').
source('SRC_PORTAL_API_RWv5k4ED_20261201', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/RWv5k4ED/daily-shifts/20261201', '2026-12-01T01:24:51.397837+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_RWv5k4ED_20261202', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/RWv5k4ED/daily-shifts/20261202', '2026-12-01T01:24:51.461051+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_RWv5k4ED_20261203', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/RWv5k4ED/daily-shifts/20261203', '2026-12-01T01:24:51.524567+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_RWv5k4ED_20261204', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/RWv5k4ED/daily-shifts/20261204', '2026-12-01T01:24:51.590029+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_RWv5k4ED_20261205', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/RWv5k4ED/daily-shifts/20261205', '2026-12-01T01:24:51.658265+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_RWv5k4ED_20261206', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/RWv5k4ED/daily-shifts/20261206', '2026-12-01T01:24:51.759874+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_RWv5k4ED_20261207', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/RWv5k4ED/daily-shifts/20261207', '2026-12-01T01:24:51.837620+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_RWv5k4ED_20261208', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/RWv5k4ED/daily-shifts/20261208', '2026-12-01T01:24:51.999571+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_RWv5k4ED_20261209', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/RWv5k4ED/daily-shifts/20261209', '2026-12-01T01:24:52.163067+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_DETAIL_9yOkPv8Z', 'resmi', 'https://tiketwisata.surabaya.go.id/destination/msura-museum-surabaya', '2026-12-01T01:24:52.258012+07:00', 'terverifikasi_snapshot').
source('SRC_PORTAL_API_9yOkPv8Z_20261201', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/9yOkPv8Z/daily-shifts/20261201', '2026-12-01T01:24:52.316788+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_9yOkPv8Z_20261202', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/9yOkPv8Z/daily-shifts/20261202', '2026-12-01T01:24:52.389845+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_9yOkPv8Z_20261203', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/9yOkPv8Z/daily-shifts/20261203', '2026-12-01T01:24:52.484675+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_9yOkPv8Z_20261204', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/9yOkPv8Z/daily-shifts/20261204', '2026-12-01T01:24:52.548213+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_9yOkPv8Z_20261205', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/9yOkPv8Z/daily-shifts/20261205', '2026-12-01T01:24:52.611722+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_9yOkPv8Z_20261206', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/9yOkPv8Z/daily-shifts/20261206', '2026-12-01T01:24:52.692574+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_9yOkPv8Z_20261207', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/9yOkPv8Z/daily-shifts/20261207', '2026-12-01T01:24:52.787836+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_9yOkPv8Z_20261208', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/9yOkPv8Z/daily-shifts/20261208', '2026-12-01T01:24:52.944761+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_9yOkPv8Z_20261209', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/9yOkPv8Z/daily-shifts/20261209', '2026-12-01T01:24:53.102272+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_DETAIL_Ykv7dNZ6', 'resmi', 'https://tiketwisata.surabaya.go.id/destination/mhost-museum-hos-tjokroaminoto', '2026-12-01T01:24:53.193623+07:00', 'terverifikasi_snapshot').
source('SRC_PORTAL_API_Ykv7dNZ6_20261201', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/Ykv7dNZ6/daily-shifts/20261201', '2026-12-01T01:24:53.254390+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_Ykv7dNZ6_20261202', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/Ykv7dNZ6/daily-shifts/20261202', '2026-12-01T01:24:53.314420+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_Ykv7dNZ6_20261203', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/Ykv7dNZ6/daily-shifts/20261203', '2026-12-01T01:24:53.422296+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_Ykv7dNZ6_20261204', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/Ykv7dNZ6/daily-shifts/20261204', '2026-12-01T01:24:53.489666+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_Ykv7dNZ6_20261205', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/Ykv7dNZ6/daily-shifts/20261205', '2026-12-01T01:24:53.550093+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_Ykv7dNZ6_20261206', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/Ykv7dNZ6/daily-shifts/20261206', '2026-12-01T01:24:53.621158+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_Ykv7dNZ6_20261207', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/Ykv7dNZ6/daily-shifts/20261207', '2026-12-01T01:24:53.693061+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_Ykv7dNZ6_20261208', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/Ykv7dNZ6/daily-shifts/20261208', '2026-12-01T01:24:53.850962+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_Ykv7dNZ6_20261209', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/Ykv7dNZ6/daily-shifts/20261209', '2026-12-01T01:24:54.016465+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_DETAIL_zV4xJv8y', 'resmi', 'https://tiketwisata.surabaya.go.id/destination/mwrso-museum-wr-soepratman', '2026-12-01T01:24:54.137922+07:00', 'terverifikasi_snapshot').
source('SRC_PORTAL_API_zV4xJv8y_20261201', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/zV4xJv8y/daily-shifts/20261201', '2026-12-01T01:24:54.198000+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_zV4xJv8y_20261202', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/zV4xJv8y/daily-shifts/20261202', '2026-12-01T01:24:54.253152+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_zV4xJv8y_20261203', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/zV4xJv8y/daily-shifts/20261203', '2026-12-01T01:24:54.312747+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_zV4xJv8y_20261204', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/zV4xJv8y/daily-shifts/20261204', '2026-12-01T01:24:54.380932+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_zV4xJv8y_20261205', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/zV4xJv8y/daily-shifts/20261205', '2026-12-01T01:24:54.454729+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_zV4xJv8y_20261206', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/zV4xJv8y/daily-shifts/20261206', '2026-12-01T01:24:54.512264+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_zV4xJv8y_20261207', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/zV4xJv8y/daily-shifts/20261207', '2026-12-01T01:24:54.579558+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_zV4xJv8y_20261208', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/zV4xJv8y/daily-shifts/20261208', '2026-12-01T01:24:54.742157+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_zV4xJv8y_20261209', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/zV4xJv8y/daily-shifts/20261209', '2026-12-01T01:24:54.902174+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_DETAIL_rn4dGN87', 'resmi', 'https://tiketwisata.surabaya.go.id/destination/molah-museum-olahraga', '2026-12-01T01:24:55.006149+07:00', 'terverifikasi_snapshot').
source('SRC_PORTAL_API_rn4dGN87_20261201', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/rn4dGN87/daily-shifts/20261201', '2026-12-01T01:24:55.069472+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_rn4dGN87_20261202', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/rn4dGN87/daily-shifts/20261202', '2026-12-01T01:24:55.125351+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_rn4dGN87_20261203', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/rn4dGN87/daily-shifts/20261203', '2026-12-01T01:24:55.183424+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_rn4dGN87_20261204', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/rn4dGN87/daily-shifts/20261204', '2026-12-01T01:24:55.245269+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_rn4dGN87_20261205', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/rn4dGN87/daily-shifts/20261205', '2026-12-01T01:24:55.301355+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_rn4dGN87_20261206', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/rn4dGN87/daily-shifts/20261206', '2026-12-01T01:24:55.360289+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_rn4dGN87_20261207', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/rn4dGN87/daily-shifts/20261207', '2026-12-01T01:24:55.422733+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_rn4dGN87_20261208', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/rn4dGN87/daily-shifts/20261208', '2026-12-01T01:24:55.585171+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_rn4dGN87_20261209', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/rn4dGN87/daily-shifts/20261209', '2026-12-01T01:24:55.745634+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_DETAIL_yZNJ2Nal', 'resmi', 'https://tiketwisata.surabaya.go.id/destination/bssct-bus-ssct', '2026-12-01T01:24:55.841939+07:00', 'terverifikasi_snapshot').
source('SRC_PORTAL_API_yZNJ2Nal_20261201', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/yZNJ2Nal/daily-shifts/20261201', '2026-12-01T01:24:55.994695+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_yZNJ2Nal_20261202', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/yZNJ2Nal/daily-shifts/20261202', '2026-12-01T01:24:56.051868+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_yZNJ2Nal_20261203', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/yZNJ2Nal/daily-shifts/20261203', '2026-12-01T01:24:56.209725+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_yZNJ2Nal_20261204', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/yZNJ2Nal/daily-shifts/20261204', '2026-12-01T01:24:56.379806+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_yZNJ2Nal_20261205', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/yZNJ2Nal/daily-shifts/20261205', '2026-12-01T01:24:56.535326+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_yZNJ2Nal_20261206', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/yZNJ2Nal/daily-shifts/20261206', '2026-12-01T01:24:56.693498+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_yZNJ2Nal_20261207', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/yZNJ2Nal/daily-shifts/20261207', '2026-12-01T01:24:56.851902+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_yZNJ2Nal_20261208', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/yZNJ2Nal/daily-shifts/20261208', '2026-12-01T01:24:57.013203+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_yZNJ2Nal_20261209', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/yZNJ2Nal/daily-shifts/20261209', '2026-12-01T01:24:57.176276+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_DETAIL_n9OVm4KJ', 'resmi', 'https://tiketwisata.surabaya.go.id/destination/tpmon-wisata-perahu-kalimas', '2026-12-01T01:24:57.270767+07:00', 'terverifikasi_snapshot').
source('SRC_PORTAL_API_n9OVm4KJ_20261201', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/n9OVm4KJ/daily-shifts/20261201', '2026-12-01T01:24:57.336413+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_n9OVm4KJ_20261202', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/n9OVm4KJ/daily-shifts/20261202', '2026-12-01T01:24:57.494131+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_n9OVm4KJ_20261203', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/n9OVm4KJ/daily-shifts/20261203', '2026-12-01T01:24:57.647803+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_n9OVm4KJ_20261204', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/n9OVm4KJ/daily-shifts/20261204', '2026-12-01T01:24:57.806714+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_n9OVm4KJ_20261205', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/n9OVm4KJ/daily-shifts/20261205', '2026-12-01T01:24:57.958945+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_n9OVm4KJ_20261206', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/n9OVm4KJ/daily-shifts/20261206', '2026-12-01T01:24:58.124308+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_n9OVm4KJ_20261207', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/n9OVm4KJ/daily-shifts/20261207', '2026-12-01T01:24:58.284370+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_n9OVm4KJ_20261208', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/n9OVm4KJ/daily-shifts/20261208', '2026-12-01T01:24:58.438563+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_n9OVm4KJ_20261209', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/n9OVm4KJ/daily-shifts/20261209', '2026-12-01T01:24:58.598957+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_DETAIL_0gv2ZvxQ', 'resmi', 'https://tiketwisata.surabaya.go.id/destination/rkbka-rumah-kelahiran-bung-karno', '2026-12-01T01:24:58.691340+07:00', 'terverifikasi_snapshot').
source('SRC_PORTAL_API_0gv2ZvxQ_20261201', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/0gv2ZvxQ/daily-shifts/20261201', '2026-12-01T01:24:58.756572+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_0gv2ZvxQ_20261202', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/0gv2ZvxQ/daily-shifts/20261202', '2026-12-01T01:24:58.817215+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_0gv2ZvxQ_20261203', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/0gv2ZvxQ/daily-shifts/20261203', '2026-12-01T01:24:58.875848+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_0gv2ZvxQ_20261204', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/0gv2ZvxQ/daily-shifts/20261204', '2026-12-01T01:24:58.946581+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_0gv2ZvxQ_20261205', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/0gv2ZvxQ/daily-shifts/20261205', '2026-12-01T01:24:59.034802+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_0gv2ZvxQ_20261206', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/0gv2ZvxQ/daily-shifts/20261206', '2026-12-01T01:24:59.104050+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_0gv2ZvxQ_20261207', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/0gv2ZvxQ/daily-shifts/20261207', '2026-12-01T01:24:59.167755+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_0gv2ZvxQ_20261208', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/0gv2ZvxQ/daily-shifts/20261208', '2026-12-01T01:24:59.324275+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_0gv2ZvxQ_20261209', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/0gv2ZvxQ/daily-shifts/20261209', '2026-12-01T01:24:59.480175+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_DETAIL_oDOPbN7g', 'resmi', 'https://tiketwisata.surabaya.go.id/destination/montp-monumen-tugu-pahlawan', '2026-12-01T01:24:59.580357+07:00', 'terverifikasi_snapshot').
source('SRC_PORTAL_API_oDOPbN7g_20261201', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/oDOPbN7g/daily-shifts/20261201', '2026-12-01T01:24:59.638291+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_oDOPbN7g_20261202', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/oDOPbN7g/daily-shifts/20261202', '2026-12-01T01:24:59.698847+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_oDOPbN7g_20261203', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/oDOPbN7g/daily-shifts/20261203', '2026-12-01T01:24:59.760116+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_oDOPbN7g_20261204', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/oDOPbN7g/daily-shifts/20261204', '2026-12-01T01:24:59.817754+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_oDOPbN7g_20261205', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/oDOPbN7g/daily-shifts/20261205', '2026-12-01T01:24:59.881221+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_oDOPbN7g_20261206', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/oDOPbN7g/daily-shifts/20261206', '2026-12-01T01:24:59.937139+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_oDOPbN7g_20261207', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/oDOPbN7g/daily-shifts/20261207', '2026-12-01T01:24:59.992276+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_oDOPbN7g_20261208', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/oDOPbN7g/daily-shifts/20261208', '2026-12-01T01:25:00.148588+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_oDOPbN7g_20261209', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/oDOPbN7g/daily-shifts/20261209', '2026-12-01T01:25:00.310531+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_DETAIL_pXvWxNEm', 'resmi', 'https://tiketwisata.surabaya.go.id/destination/jpd-jamboree-playland', '2026-12-01T01:25:00.409409+07:00', 'terverifikasi_snapshot').
source('SRC_PORTAL_API_pXvWxNEm_20261201', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/pXvWxNEm/daily-shifts/20261201', '2026-12-01T01:25:00.474406+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_pXvWxNEm_20261202', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/pXvWxNEm/daily-shifts/20261202', '2026-12-01T01:25:00.534610+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_pXvWxNEm_20261203', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/pXvWxNEm/daily-shifts/20261203', '2026-12-01T01:25:00.598177+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_pXvWxNEm_20261204', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/pXvWxNEm/daily-shifts/20261204', '2026-12-01T01:25:00.752466+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_pXvWxNEm_20261205', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/pXvWxNEm/daily-shifts/20261205', '2026-12-01T01:25:00.911364+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_pXvWxNEm_20261206', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/pXvWxNEm/daily-shifts/20261206', '2026-12-01T01:25:01.064904+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_pXvWxNEm_20261207', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/pXvWxNEm/daily-shifts/20261207', '2026-12-01T01:25:01.222877+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_pXvWxNEm_20261208', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/pXvWxNEm/daily-shifts/20261208', '2026-12-01T01:25:01.385144+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_pXvWxNEm_20261209', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/pXvWxNEm/daily-shifts/20261209', '2026-12-01T01:25:01.558904+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_DETAIL_q240eO15', 'resmi', 'https://tiketwisata.surabaya.go.id/destination/jpa-jamboree-playland', '2026-12-01T01:25:01.656565+07:00', 'terverifikasi_snapshot').
source('SRC_PORTAL_API_q240eO15_20261201', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/q240eO15/daily-shifts/20261201', '2026-12-01T01:25:01.718122+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_q240eO15_20261202', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/q240eO15/daily-shifts/20261202', '2026-12-01T01:25:01.781577+07:00', 'terverifikasi_api_bertanggal').
source('SRC_PORTAL_API_q240eO15_20261203', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/q240eO15/daily-shifts/20261203', '2026-12-01T01:25:01.937722+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_q240eO15_20261204', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/q240eO15/daily-shifts/20261204', '2026-12-01T01:25:02.093558+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_q240eO15_20261205', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/q240eO15/daily-shifts/20261205', '2026-12-01T01:25:02.255074+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_q240eO15_20261206', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/q240eO15/daily-shifts/20261206', '2026-12-01T01:25:02.417038+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_q240eO15_20261207', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/q240eO15/daily-shifts/20261207', '2026-12-01T01:25:02.583679+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_q240eO15_20261208', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/q240eO15/daily-shifts/20261208', '2026-12-01T01:25:02.743341+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_PORTAL_API_q240eO15_20261209', 'resmi', 'https://tiketwisata.surabaya.go.id/api/destination/q240eO15/daily-shifts/20261209', '2026-12-01T01:25:02.904778+07:00', 'tanggal_tidak_tersedia_di_api').
source('SRC_OSRM_20261130T183217010227', 'estimasi', 'https://router.project-osrm.org/table/v1/driving/112.738895,-7.259180;112.737810,-7.246926;112.737995,-7.256297;112.737899,-7.245437;112.795538,-7.237800;112.735345,-7.250906;112.742964,-7.256217;112.737887,-7.252557;112.753797,-7.250618;112.731069,-7.286727;112.745285,-7.263933;112.743844,-7.261127;112.740651,-7.250859?annotations=duration', '2026-11-30T18:32:17.010227+00:00', 'estimasi_osrm').
source('SRC_MAPS_JAMBOREE_20261201', 'komunitas', 'https://www.google.com/maps/place/Jamboree+Playland/data=!4m7!3m6!1s0x2dd7fb0490ad93cb:0xa8afdc482d85f157!8m2!3d-7.3198122!4d112.7187174!16s%2Fg%2F11j91p6fqh!19sChIJy5OtkAT71y0RV_GFLUjcr6g', '2026-12-01T02:14:21.278769+07:00', 'identitas_poi_dicocokkan_belum_verifikasi_akses').
source('SRC_OSRM_20261130T191426347171', 'estimasi', 'https://router.project-osrm.org/table/v1/driving/112.738895,-7.259180;112.737810,-7.246926;112.737995,-7.256297;112.737899,-7.245437;112.795538,-7.237800;112.735345,-7.250906;112.742964,-7.256217;112.737887,-7.252557;112.753797,-7.250618;112.731069,-7.286727;112.745285,-7.263933;112.743844,-7.261127;112.740651,-7.250859;112.718717,-7.319812?annotations=duration', '2026-11-30T19:14:26.347171+00:00', 'estimasi_osrm').
source('SRC_SISPARNAS_KENJERAN_20261203', 'resmi', 'https://sisparnas.kemenpar.go.id/p/85810', '2026-12-03', 'terverifikasi_halaman_resmi').
source('SRC_SISPARNAS_HOS_20261203', 'resmi', 'https://sisparnas.kemenpar.go.id/p/92202', '2026-12-03', 'terverifikasi_halaman_resmi').
source('SRC_SISPARNAS_MUSEUM_OLAHRAGA_92203_20261203', 'resmi', 'https://sisparnas.kemenpar.go.id/p/92203', '2026-12-03', 'terverifikasi_halaman_resmi').
source('SRC_SISPARNAS_MUSEUM_OLAHRAGA_62919_20261203', 'resmi', 'https://sisparnas.kemenpar.go.id/p/62919', '2026-12-03', 'terverifikasi_halaman_resmi').
source('SRC_JURNAL_KENJERAN_20261203', 'komunitas', 'https://ojs.daarulhuda.or.id/index.php/Socius/article/download/2121/2272', '2026-12-03', 'bukti_artikel_akademik').
source('SRC_DETIK_KENJERAN_ANAK_20261203', 'komunitas', 'https://www.detik.com/jatim/wisata/d-7855036/warga-masih-sesaki-thp-kenjeran-di-momen-libur-lebaran', '2026-12-03', 'bukti_media').
source('SRC_DELIKJATIM_HOS_ANAK_20261203', 'komunitas', 'https://delikjatim.com/2025/11/guru-bangsa-dalam-kenangan-tk-aisyiyah-01-surabaya-teladani-hos-tjokroaminoto-lewat-kunjungan-museum/', '2026-12-03', 'bukti_media').
source('SRC_BERITAJATIM_OLAHRAGA_ANAK_20261203', 'komunitas', 'https://beritajatim.com/melihat-lebih-dekat-museum-olahraga-surabaya-tempat-bersejarah-prestasi-indonesia', '2026-12-03', 'bukti_media').

:- dynamic location/4.
location('LOC001', 'Jalan Tunjungan', -7.25918000729017, 112.73889475303784).
location('LOC002', 'Lokasi destinasi Monumen Tugu Pahlawan', -7.246926, 112.73781).
location('LOC003', 'Lokasi destinasi Museum Surabaya Gedung Siola', -7.2562972, 112.7379955).
location('LOC004', 'Lokasi destinasi Museum Sepuluh November', -7.2454369, 112.7378985).
location('LOC005', 'Lokasi Taman Hiburan Pantai Kenjeran', -7.2378, 112.795538).
location('LOC006', 'Lokasi Museum Dr. Soetomo', -7.2509058, 112.7353452).
location('LOC007', 'Lokasi Museum Pendidikan', -7.256217, 112.7429642).
location('LOC008', 'Lokasi Museum H.O.S Tjokroaminoto', -7.252557, 112.737887).
location('LOC009', 'Lokasi Museum W.R. Soepratman', -7.2506178, 112.753797).
location('LOC010', 'Lokasi Museum Olahraga', -7.2867273, 112.7310688).
location('LOC011', 'Titik keberangkatan dan kembali Bus SSCT - Balai Pemuda (Surabaya Sightseeing and City Tour)', -7.2639334, 112.7452851).
location('LOC012', 'Titik keberangkatan dan kembali Wisata Perahu Kalimas Rute Taman Prestasi - MONKASEL', -7.261127, 112.7438437).
location('LOC013', 'Lokasi Rumah Kelahiran Bung Karno', -7.2508586, 112.7406507).
location('LOC014', 'Lokasi Jamboree Playland', -7.3198122, 112.7187174).

:- dynamic destination/4.
destination('DEST001', 'Monumen Tugu Pahlawan', 'LOC002', 'outdoor').
destination('DEST002', 'Museum Sepuluh November', 'LOC004', 'indoor').
destination('DEST003', 'Museum Surabaya Gedung Siola', 'LOC003', 'indoor').
destination('DEST004', 'Taman Hiburan Pantai Kenjeran', 'LOC005', 'outdoor').
destination('DEST005', 'Museum Dr. Soetomo', 'LOC006', 'indoor').
destination('DEST006', 'Museum Pendidikan', 'LOC007', 'indoor').
destination('DEST007', 'Museum H.O.S Tjokroaminoto', 'LOC008', 'indoor').
destination('DEST008', 'Museum W.R. Soepratman', 'LOC009', 'indoor').
destination('DEST009', 'Museum Olahraga', 'LOC010', 'indoor').
destination('DEST010', 'Bus SSCT - Balai Pemuda (Surabaya Sightseeing and City Tour)', 'LOC011', 'mixed').
destination('DEST011', 'Wisata Perahu Kalimas Rute Taman Prestasi - MONKASEL', 'LOC012', 'outdoor').
destination('DEST012', 'Rumah Kelahiran Bung Karno', 'LOC013', 'indoor').
destination('DEST013', 'Jamboree Playland', 'LOC014', unknown).

:- dynamic category/2.
category('DEST001', 'budaya').
category('DEST001', 'edukasi').
category('DEST002', 'budaya').
category('DEST002', 'edukasi').
category('DEST003', 'budaya').
category('DEST003', 'edukasi').
category('DEST004', 'alam').
category('DEST004', 'rekreasi').
category('DEST004', 'kuliner').
category('DEST005', 'budaya').
category('DEST005', 'edukasi').
category('DEST006', 'budaya').
category('DEST006', 'edukasi').
category('DEST007', 'budaya').
category('DEST007', 'edukasi').
category('DEST008', 'budaya').
category('DEST008', 'edukasi').
category('DEST009', 'budaya').
category('DEST009', 'edukasi').
category('DEST009', 'olahraga').
category('DEST010', 'rekreasi').
category('DEST010', 'budaya').
category('DEST011', 'rekreasi').
category('DEST011', 'alam').
category('DEST012', 'budaya').
category('DEST012', 'edukasi').
category('DEST013', 'rekreasi').
category('DEST013', 'keluarga').

:- dynamic facility/3.
facility('DEST001', 'akses_kursi_roda', unknown).
facility('DEST001', 'tempat_ibadah', unknown).
facility('DEST001', 'ramah_anak', true).
facility('DEST002', 'akses_kursi_roda', unknown).
facility('DEST002', 'tempat_ibadah', unknown).
facility('DEST002', 'ramah_anak', true).
facility('DEST003', 'akses_kursi_roda', unknown).
facility('DEST003', 'tempat_ibadah', unknown).
facility('DEST003', 'ramah_anak', unknown).
facility('DEST004', 'akses_kursi_roda', true).
facility('DEST004', 'tempat_ibadah', true).
facility('DEST004', 'ramah_anak', true).
facility('DEST004', 'gazebo', true).
facility('DEST004', 'anjungan', true).
facility('DEST004', 'toilet_disabilitas', true).
facility('DEST004', 'jalur_landai_disabilitas', true).
facility('DEST005', 'akses_kursi_roda', unknown).
facility('DEST005', 'tempat_ibadah', unknown).
facility('DEST005', 'ramah_anak', unknown).
facility('DEST006', 'akses_kursi_roda', unknown).
facility('DEST006', 'tempat_ibadah', unknown).
facility('DEST006', 'ramah_anak', unknown).
facility('DEST007', 'akses_kursi_roda', unknown).
facility('DEST007', 'tempat_ibadah', true).
facility('DEST007', 'ramah_anak', true).
facility('DEST007', 'toilet_disabilitas', true).
facility('DEST008', 'akses_kursi_roda', unknown).
facility('DEST008', 'tempat_ibadah', unknown).
facility('DEST008', 'ramah_anak', unknown).
facility('DEST009', 'akses_kursi_roda', true).
facility('DEST009', 'tempat_ibadah', unknown).
facility('DEST009', 'ramah_anak', true).
facility('DEST009', 'tactile_paving', true).
facility('DEST009', 'toilet_disabilitas', true).
facility('DEST010', 'akses_kursi_roda', unknown).
facility('DEST010', 'tempat_ibadah', unknown).
facility('DEST010', 'ramah_anak', unknown).
facility('DEST011', 'akses_kursi_roda', unknown).
facility('DEST011', 'tempat_ibadah', unknown).
facility('DEST011', 'ramah_anak', unknown).
facility('DEST012', 'akses_kursi_roda', unknown).
facility('DEST012', 'tempat_ibadah', unknown).
facility('DEST012', 'ramah_anak', unknown).
facility('DEST013', 'akses_kursi_roda', unknown).
facility('DEST013', 'tempat_ibadah', unknown).
facility('DEST013', 'ramah_anak', true).
facility('DEST013', 'kolam_renang', true).
facility('DEST013', 'toilet', true).
facility('DEST013', 'ruang_ganti', true).
facility('DEST013', 'toilet_disabilitas', true).
facility('DEST013', 'taman_sensorik', true).

:- dynamic payment_method/2.
payment_method('DEST001', 'tunai').
payment_method('DEST001', 'qris').
payment_method('DEST002', 'tunai').
payment_method('DEST002', 'qris').
payment_method('DEST003', 'qris').
payment_method('DEST004', 'tunai').
payment_method('DEST004', 'qris').
payment_method('DEST005', 'qris').
payment_method('DEST006', 'qris').
payment_method('DEST007', 'qris').
payment_method('DEST008', 'qris').
payment_method('DEST009', 'qris').
payment_method('DEST010', 'qris').
payment_method('DEST011', 'qris').
payment_method('DEST012', 'qris').
payment_method('DEST013', 'qris').

:- dynamic payment_list_complete/2.
payment_list_complete('DEST001', true).
payment_list_complete('DEST002', true).
payment_list_complete('DEST003', true).
payment_list_complete('DEST004', true).
payment_list_complete('DEST005', true).
payment_list_complete('DEST006', true).
payment_list_complete('DEST007', true).
payment_list_complete('DEST008', true).
payment_list_complete('DEST009', true).
payment_list_complete('DEST010', true).
payment_list_complete('DEST011', true).
payment_list_complete('DEST012', true).
payment_list_complete('DEST013', true).

:- dynamic schedule/8.
schedule('SCH_DEST001_20261201', 'DEST001', '2026-12-01', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST001_20261202', 'DEST001', '2026-12-02', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST001_20261203', 'DEST001', '2026-12-03', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST001_20261204', 'DEST001', '2026-12-04', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST001_20261205', 'DEST001', '2026-12-05', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST001_20261206', 'DEST001', '2026-12-06', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST001_20261207', 'DEST001', '2026-12-07', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST002_20261201', 'DEST002', '2026-12-01', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST002_20261202', 'DEST002', '2026-12-02', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST002_20261203', 'DEST002', '2026-12-03', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST002_20261204', 'DEST002', '2026-12-04', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST002_20261205', 'DEST002', '2026-12-05', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST002_20261206', 'DEST002', '2026-12-06', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST002_20261207', 'DEST002', '2026-12-07', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST003_20261201', 'DEST003', '2026-12-01', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST003_20261202', 'DEST003', '2026-12-02', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST003_20261203', 'DEST003', '2026-12-03', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST003_20261204', 'DEST003', '2026-12-04', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST003_20261205', 'DEST003', '2026-12-05', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST003_20261206', 'DEST003', '2026-12-06', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST003_20261207', 'DEST003', '2026-12-07', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST004_20261201', 'DEST004', '2026-12-01', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST004_20261202', 'DEST004', '2026-12-02', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST004_20261203', 'DEST004', '2026-12-03', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST004_20261204', 'DEST004', '2026-12-04', unknown, unknown, unknown, unknown, false).
schedule('SCH_DEST004_20261205', 'DEST004', '2026-12-05', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST004_20261206', 'DEST004', '2026-12-06', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST004_20261207', 'DEST004', '2026-12-07', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST005_20261201', 'DEST005', '2026-12-01', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST005_20261202', 'DEST005', '2026-12-02', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST005_20261203', 'DEST005', '2026-12-03', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST005_20261204', 'DEST005', '2026-12-04', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST005_20261205', 'DEST005', '2026-12-05', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST005_20261206', 'DEST005', '2026-12-06', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST005_20261207', 'DEST005', '2026-12-07', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST006_20261201', 'DEST006', '2026-12-01', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST006_20261202', 'DEST006', '2026-12-02', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST006_20261203', 'DEST006', '2026-12-03', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST006_20261204', 'DEST006', '2026-12-04', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST006_20261205', 'DEST006', '2026-12-05', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST006_20261206', 'DEST006', '2026-12-06', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST006_20261207', 'DEST006', '2026-12-07', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST007_20261201', 'DEST007', '2026-12-01', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST007_20261202', 'DEST007', '2026-12-02', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST007_20261203', 'DEST007', '2026-12-03', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST007_20261204', 'DEST007', '2026-12-04', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST007_20261205', 'DEST007', '2026-12-05', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST007_20261206', 'DEST007', '2026-12-06', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST007_20261207', 'DEST007', '2026-12-07', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST008_20261201', 'DEST008', '2026-12-01', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST008_20261202', 'DEST008', '2026-12-02', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST008_20261203', 'DEST008', '2026-12-03', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST008_20261204', 'DEST008', '2026-12-04', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST008_20261205', 'DEST008', '2026-12-05', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST008_20261206', 'DEST008', '2026-12-06', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST008_20261207', 'DEST008', '2026-12-07', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST009_20261201', 'DEST009', '2026-12-01', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST009_20261202', 'DEST009', '2026-12-02', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST009_20261203', 'DEST009', '2026-12-03', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST009_20261204', 'DEST009', '2026-12-04', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST009_20261205', 'DEST009', '2026-12-05', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST009_20261206', 'DEST009', '2026-12-06', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST009_20261207', 'DEST009', '2026-12-07', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST010_20261201', 'DEST010', '2026-12-01', unknown, unknown, unknown, unknown, false).
schedule('SCH_DEST010_20261202', 'DEST010', '2026-12-02', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST010_20261203', 'DEST010', '2026-12-03', unknown, unknown, unknown, unknown, false).
schedule('SCH_DEST010_20261204', 'DEST010', '2026-12-04', unknown, unknown, unknown, unknown, false).
schedule('SCH_DEST010_20261205', 'DEST010', '2026-12-05', unknown, unknown, unknown, unknown, false).
schedule('SCH_DEST010_20261206', 'DEST010', '2026-12-06', unknown, unknown, unknown, unknown, false).
schedule('SCH_DEST010_20261207', 'DEST010', '2026-12-07', unknown, unknown, unknown, unknown, false).
schedule('SCH_DEST011_20261201', 'DEST011', '2026-12-01', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST011_20261202', 'DEST011', '2026-12-02', unknown, unknown, unknown, unknown, false).
schedule('SCH_DEST011_20261203', 'DEST011', '2026-12-03', unknown, unknown, unknown, unknown, false).
schedule('SCH_DEST011_20261204', 'DEST011', '2026-12-04', unknown, unknown, unknown, unknown, false).
schedule('SCH_DEST011_20261205', 'DEST011', '2026-12-05', unknown, unknown, unknown, unknown, false).
schedule('SCH_DEST011_20261206', 'DEST011', '2026-12-06', unknown, unknown, unknown, unknown, false).
schedule('SCH_DEST011_20261207', 'DEST011', '2026-12-07', unknown, unknown, unknown, unknown, false).
schedule('SCH_DEST012_20261201', 'DEST012', '2026-12-01', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST012_20261202', 'DEST012', '2026-12-02', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST012_20261203', 'DEST012', '2026-12-03', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST012_20261204', 'DEST012', '2026-12-04', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST012_20261205', 'DEST012', '2026-12-05', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST012_20261206', 'DEST012', '2026-12-06', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST012_20261207', 'DEST012', '2026-12-07', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST013_20261201', 'DEST013', '2026-12-01', unknown, unknown, unknown, unknown, false).
schedule('SCH_DEST013_20261202', 'DEST013', '2026-12-02', unknown, unknown, unknown, unknown, false).
schedule('SCH_DEST013_20261203', 'DEST013', '2026-12-03', unknown, unknown, unknown, unknown, false).
schedule('SCH_DEST013_20261204', 'DEST013', '2026-12-04', unknown, unknown, unknown, unknown, false).
schedule('SCH_DEST013_20261205', 'DEST013', '2026-12-05', unknown, unknown, unknown, unknown, false).
schedule('SCH_DEST013_20261206', 'DEST013', '2026-12-06', unknown, unknown, unknown, unknown, false).
schedule('SCH_DEST013_20261207', 'DEST013', '2026-12-07', unknown, unknown, unknown, unknown, false).

:- dynamic visit_window/3.
visit_window('SCH_DEST003_20261201', 480, 600).
visit_window('SCH_DEST003_20261201', 600, 720).
visit_window('SCH_DEST003_20261201', 720, 900).
visit_window('SCH_DEST003_20261202', 480, 600).
visit_window('SCH_DEST003_20261202', 600, 720).
visit_window('SCH_DEST003_20261202', 720, 900).
visit_window('SCH_DEST003_20261203', 480, 600).
visit_window('SCH_DEST003_20261203', 600, 720).
visit_window('SCH_DEST003_20261203', 720, 900).
visit_window('SCH_DEST003_20261204', 480, 600).
visit_window('SCH_DEST003_20261204', 600, 720).
visit_window('SCH_DEST003_20261204', 720, 900).
visit_window('SCH_DEST003_20261205', 480, 600).
visit_window('SCH_DEST003_20261205', 600, 720).
visit_window('SCH_DEST003_20261205', 720, 900).
visit_window('SCH_DEST003_20261206', 480, 600).
visit_window('SCH_DEST003_20261206', 600, 720).
visit_window('SCH_DEST003_20261206', 720, 900).
visit_window('SCH_DEST004_20261201', 420, 960).
visit_window('SCH_DEST004_20261202', 420, 990).
visit_window('SCH_DEST004_20261203', 420, 960).
visit_window('SCH_DEST004_20261205', 420, 960).
visit_window('SCH_DEST004_20261206', 420, 960).
visit_window('SCH_DEST004_20261207', 420, 960).
visit_window('SCH_DEST006_20261201', 480, 600).
visit_window('SCH_DEST006_20261201', 600, 720).
visit_window('SCH_DEST006_20261201', 720, 900).
visit_window('SCH_DEST006_20261201', 900, 1260).
visit_window('SCH_DEST006_20261202', 480, 600).
visit_window('SCH_DEST006_20261202', 600, 720).
visit_window('SCH_DEST006_20261202', 720, 900).
visit_window('SCH_DEST006_20261202', 900, 1260).
visit_window('SCH_DEST006_20261203', 480, 600).
visit_window('SCH_DEST006_20261203', 600, 720).
visit_window('SCH_DEST006_20261203', 720, 900).
visit_window('SCH_DEST006_20261203', 900, 1260).
visit_window('SCH_DEST006_20261204', 480, 600).
visit_window('SCH_DEST006_20261204', 600, 720).
visit_window('SCH_DEST006_20261204', 720, 900).
visit_window('SCH_DEST006_20261204', 900, 1260).
visit_window('SCH_DEST006_20261205', 480, 600).
visit_window('SCH_DEST006_20261205', 600, 720).
visit_window('SCH_DEST006_20261205', 720, 900).
visit_window('SCH_DEST006_20261205', 900, 1260).
visit_window('SCH_DEST006_20261206', 480, 600).
visit_window('SCH_DEST006_20261206', 600, 720).
visit_window('SCH_DEST006_20261206', 720, 900).
visit_window('SCH_DEST006_20261206', 900, 1260).
visit_window('SCH_DEST007_20261201', 480, 600).
visit_window('SCH_DEST007_20261201', 600, 720).
visit_window('SCH_DEST007_20261201', 720, 900).
visit_window('SCH_DEST007_20261202', 480, 600).
visit_window('SCH_DEST007_20261202', 600, 720).
visit_window('SCH_DEST007_20261202', 720, 900).
visit_window('SCH_DEST007_20261203', 480, 600).
visit_window('SCH_DEST007_20261203', 600, 720).
visit_window('SCH_DEST007_20261203', 720, 900).
visit_window('SCH_DEST007_20261204', 480, 600).
visit_window('SCH_DEST007_20261204', 600, 720).
visit_window('SCH_DEST007_20261204', 720, 900).
visit_window('SCH_DEST007_20261205', 480, 600).
visit_window('SCH_DEST007_20261205', 600, 720).
visit_window('SCH_DEST007_20261205', 720, 900).
visit_window('SCH_DEST007_20261206', 480, 600).
visit_window('SCH_DEST007_20261206', 600, 720).
visit_window('SCH_DEST007_20261206', 720, 900).
visit_window('SCH_DEST007_20261207', 600, 720).
visit_window('SCH_DEST009_20261201', 480, 600).
visit_window('SCH_DEST009_20261201', 600, 720).
visit_window('SCH_DEST009_20261201', 720, 900).
visit_window('SCH_DEST009_20261202', 480, 600).
visit_window('SCH_DEST009_20261202', 600, 720).
visit_window('SCH_DEST009_20261202', 720, 900).
visit_window('SCH_DEST009_20261203', 480, 600).
visit_window('SCH_DEST009_20261203', 600, 720).
visit_window('SCH_DEST009_20261203', 720, 900).
visit_window('SCH_DEST009_20261204', 480, 600).
visit_window('SCH_DEST009_20261204', 600, 720).
visit_window('SCH_DEST009_20261204', 720, 900).
visit_window('SCH_DEST009_20261205', 480, 600).
visit_window('SCH_DEST009_20261205', 600, 720).
visit_window('SCH_DEST009_20261205', 720, 900).
visit_window('SCH_DEST009_20261206', 480, 600).
visit_window('SCH_DEST009_20261206', 600, 720).
visit_window('SCH_DEST009_20261206', 720, 900).
visit_window('SCH_DEST012_20261201', 480, 600).
visit_window('SCH_DEST012_20261201', 600, 780).
visit_window('SCH_DEST012_20261201', 780, 900).
visit_window('SCH_DEST012_20261202', 480, 600).
visit_window('SCH_DEST012_20261202', 600, 780).
visit_window('SCH_DEST012_20261202', 780, 900).
visit_window('SCH_DEST012_20261203', 480, 600).
visit_window('SCH_DEST012_20261203', 600, 780).
visit_window('SCH_DEST012_20261203', 780, 900).
visit_window('SCH_DEST012_20261204', 480, 600).
visit_window('SCH_DEST012_20261204', 600, 780).
visit_window('SCH_DEST012_20261204', 780, 900).
visit_window('SCH_DEST012_20261205', 480, 600).
visit_window('SCH_DEST012_20261205', 600, 780).
visit_window('SCH_DEST012_20261205', 780, 900).
visit_window('SCH_DEST012_20261206', 480, 600).
visit_window('SCH_DEST012_20261206', 600, 780).
visit_window('SCH_DEST012_20261206', 780, 900).

:- dynamic tariff/8.
tariff('TAR_DEST001_UMUM', 'DEST001', 'umum', unknown, unknown, '2026-12-01', '2026-12-06', 5000).
tariff('TAR_DEST002_UMUM', 'DEST002', 'umum', unknown, unknown, '2026-12-01', '2026-12-07', 8000).
tariff('TAR_DEST002_PELAJAR_SURABAYA', 'DEST002', 'pelajar_surabaya', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST003_WNI_UMUM', 'DEST003', 'wni_umum', unknown, unknown, '2026-12-01', '2026-12-06', 7000).
tariff('TAR_DEST003_PELAJAR_SURABAYA', 'DEST003', 'pelajar_surabaya', unknown, unknown, '2026-12-01', '2026-12-06', 0).
tariff('TAR_DEST003_PELAJAR_NON_SURABAYA', 'DEST003', 'pelajar_non_surabaya', unknown, unknown, '2026-12-01', '2026-12-06', 3500).
tariff('TAR_DEST003_WNA_UMUM', 'DEST003', 'wna_umum', unknown, unknown, '2026-12-01', '2026-12-06', 15000).
tariff('TAR_DEST001_UMUM_20261207', 'DEST001', 'umum', '2026-12-07', unknown, unknown, unknown, 500).
tariff('TAR_DEST002_PELAJAR_NON_SURABAYA', 'DEST002', 'pelajar_non_surabaya', unknown, unknown, '2026-12-01', '2026-12-07', 3000).
tariff('TAR_DEST004_WNI_UMUM_20261201', 'DEST004', 'wni_umum', '2026-12-01', unknown, unknown, unknown, 10000).
tariff('TAR_DEST004_WNA_UMUM_20261201', 'DEST004', 'wna_umum', '2026-12-01', unknown, unknown, unknown, 10000).
tariff('TAR_DEST004_WNI_UMUM_20261202', 'DEST004', 'wni_umum', '2026-12-02', unknown, unknown, unknown, 10000).
tariff('TAR_DEST004_WNA_UMUM_20261202', 'DEST004', 'wna_umum', '2026-12-02', unknown, unknown, unknown, 10000).
tariff('TAR_DEST004_WNI_UMUM_20261203', 'DEST004', 'wni_umum', '2026-12-03', unknown, unknown, unknown, 10000).
tariff('TAR_DEST004_WNA_UMUM_20261203', 'DEST004', 'wna_umum', '2026-12-03', unknown, unknown, unknown, 10000).
tariff('TAR_DEST004_WNI_UMUM_20261204', 'DEST004', 'wni_umum', '2026-12-04', unknown, unknown, unknown, 10000).
tariff('TAR_DEST004_WNA_UMUM_20261204', 'DEST004', 'wna_umum', '2026-12-04', unknown, unknown, unknown, 10000).
tariff('TAR_DEST004_WNI_UMUM_20261205', 'DEST004', 'wni_umum', '2026-12-05', unknown, unknown, unknown, 15000).
tariff('TAR_DEST004_WNA_UMUM_20261205', 'DEST004', 'wna_umum', '2026-12-05', unknown, unknown, unknown, 15000).
tariff('TAR_DEST004_WNI_UMUM_20261206', 'DEST004', 'wni_umum', '2026-12-06', unknown, unknown, unknown, 15000).
tariff('TAR_DEST004_WNA_UMUM_20261206', 'DEST004', 'wna_umum', '2026-12-06', unknown, unknown, unknown, 15000).
tariff('TAR_DEST004_WNI_UMUM_20261207', 'DEST004', 'wni_umum', '2026-12-07', unknown, unknown, unknown, 10000).
tariff('TAR_DEST004_WNA_UMUM_20261207', 'DEST004', 'wna_umum', '2026-12-07', unknown, unknown, unknown, 10000).
tariff('TAR_DEST005_WNI_UMUM_20261201', 'DEST005', 'wni_umum', '2026-12-01', unknown, unknown, unknown, 5000).
tariff('TAR_DEST005_PELAJAR_SURABAYA_20261201', 'DEST005', 'pelajar_surabaya', '2026-12-01', unknown, unknown, unknown, 0).
tariff('TAR_DEST005_PELAJAR_NON_SURABAYA_20261201', 'DEST005', 'pelajar_non_surabaya', '2026-12-01', unknown, unknown, unknown, 3000).
tariff('TAR_DEST005_WNA_UMUM_20261201', 'DEST005', 'wna_umum', '2026-12-01', unknown, unknown, unknown, 5000).
tariff('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261201', 'DEST005', 'wna_pelajar_surabaya', '2026-12-01', unknown, unknown, unknown, 0).
tariff('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261201', 'DEST005', 'wna_pelajar_non_surabaya', '2026-12-01', unknown, unknown, unknown, 3000).
tariff('TAR_DEST005_WNI_UMUM_20261202', 'DEST005', 'wni_umum', '2026-12-02', unknown, unknown, unknown, 5000).
tariff('TAR_DEST005_PELAJAR_SURABAYA_20261202', 'DEST005', 'pelajar_surabaya', '2026-12-02', unknown, unknown, unknown, 0).
tariff('TAR_DEST005_PELAJAR_NON_SURABAYA_20261202', 'DEST005', 'pelajar_non_surabaya', '2026-12-02', unknown, unknown, unknown, 3000).
tariff('TAR_DEST005_WNA_UMUM_20261202', 'DEST005', 'wna_umum', '2026-12-02', unknown, unknown, unknown, 5000).
tariff('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261202', 'DEST005', 'wna_pelajar_surabaya', '2026-12-02', unknown, unknown, unknown, 0).
tariff('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261202', 'DEST005', 'wna_pelajar_non_surabaya', '2026-12-02', unknown, unknown, unknown, 3000).
tariff('TAR_DEST005_WNI_UMUM_20261203', 'DEST005', 'wni_umum', '2026-12-03', unknown, unknown, unknown, 5000).
tariff('TAR_DEST005_PELAJAR_SURABAYA_20261203', 'DEST005', 'pelajar_surabaya', '2026-12-03', unknown, unknown, unknown, 0).
tariff('TAR_DEST005_PELAJAR_NON_SURABAYA_20261203', 'DEST005', 'pelajar_non_surabaya', '2026-12-03', unknown, unknown, unknown, 3000).
tariff('TAR_DEST005_WNA_UMUM_20261203', 'DEST005', 'wna_umum', '2026-12-03', unknown, unknown, unknown, 5000).
tariff('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261203', 'DEST005', 'wna_pelajar_surabaya', '2026-12-03', unknown, unknown, unknown, 0).
tariff('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261203', 'DEST005', 'wna_pelajar_non_surabaya', '2026-12-03', unknown, unknown, unknown, 3000).
tariff('TAR_DEST005_WNI_UMUM_20261204', 'DEST005', 'wni_umum', '2026-12-04', unknown, unknown, unknown, 5000).
tariff('TAR_DEST005_PELAJAR_SURABAYA_20261204', 'DEST005', 'pelajar_surabaya', '2026-12-04', unknown, unknown, unknown, 0).
tariff('TAR_DEST005_PELAJAR_NON_SURABAYA_20261204', 'DEST005', 'pelajar_non_surabaya', '2026-12-04', unknown, unknown, unknown, 3000).
tariff('TAR_DEST005_WNA_UMUM_20261204', 'DEST005', 'wna_umum', '2026-12-04', unknown, unknown, unknown, 5000).
tariff('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261204', 'DEST005', 'wna_pelajar_surabaya', '2026-12-04', unknown, unknown, unknown, 0).
tariff('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261204', 'DEST005', 'wna_pelajar_non_surabaya', '2026-12-04', unknown, unknown, unknown, 3000).
tariff('TAR_DEST005_WNI_UMUM_20261205', 'DEST005', 'wni_umum', '2026-12-05', unknown, unknown, unknown, 5000).
tariff('TAR_DEST005_PELAJAR_SURABAYA_20261205', 'DEST005', 'pelajar_surabaya', '2026-12-05', unknown, unknown, unknown, 0).
tariff('TAR_DEST005_PELAJAR_NON_SURABAYA_20261205', 'DEST005', 'pelajar_non_surabaya', '2026-12-05', unknown, unknown, unknown, 3000).
tariff('TAR_DEST005_WNA_UMUM_20261205', 'DEST005', 'wna_umum', '2026-12-05', unknown, unknown, unknown, 5000).
tariff('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261205', 'DEST005', 'wna_pelajar_surabaya', '2026-12-05', unknown, unknown, unknown, 0).
tariff('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261205', 'DEST005', 'wna_pelajar_non_surabaya', '2026-12-05', unknown, unknown, unknown, 3000).
tariff('TAR_DEST005_WNI_UMUM_20261206', 'DEST005', 'wni_umum', '2026-12-06', unknown, unknown, unknown, 5000).
tariff('TAR_DEST005_PELAJAR_SURABAYA_20261206', 'DEST005', 'pelajar_surabaya', '2026-12-06', unknown, unknown, unknown, 0).
tariff('TAR_DEST005_PELAJAR_NON_SURABAYA_20261206', 'DEST005', 'pelajar_non_surabaya', '2026-12-06', unknown, unknown, unknown, 3000).
tariff('TAR_DEST005_WNA_UMUM_20261206', 'DEST005', 'wna_umum', '2026-12-06', unknown, unknown, unknown, 5000).
tariff('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261206', 'DEST005', 'wna_pelajar_surabaya', '2026-12-06', unknown, unknown, unknown, 0).
tariff('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261206', 'DEST005', 'wna_pelajar_non_surabaya', '2026-12-06', unknown, unknown, unknown, 3000).
tariff('TAR_DEST005_WNI_UMUM_20261207', 'DEST005', 'wni_umum', '2026-12-07', unknown, unknown, unknown, 5000).
tariff('TAR_DEST005_PELAJAR_SURABAYA_20261207', 'DEST005', 'pelajar_surabaya', '2026-12-07', unknown, unknown, unknown, 0).
tariff('TAR_DEST005_PELAJAR_NON_SURABAYA_20261207', 'DEST005', 'pelajar_non_surabaya', '2026-12-07', unknown, unknown, unknown, 3000).
tariff('TAR_DEST005_WNA_UMUM_20261207', 'DEST005', 'wna_umum', '2026-12-07', unknown, unknown, unknown, 5000).
tariff('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261207', 'DEST005', 'wna_pelajar_surabaya', '2026-12-07', unknown, unknown, unknown, 0).
tariff('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261207', 'DEST005', 'wna_pelajar_non_surabaya', '2026-12-07', unknown, unknown, unknown, 3000).
tariff('TAR_DEST006_WNI_UMUM_20261201', 'DEST006', 'wni_umum', '2026-12-01', unknown, unknown, unknown, 5000).
tariff('TAR_DEST006_PELAJAR_SURABAYA_20261201', 'DEST006', 'pelajar_surabaya', '2026-12-01', unknown, unknown, unknown, 0).
tariff('TAR_DEST006_PELAJAR_NON_SURABAYA_20261201', 'DEST006', 'pelajar_non_surabaya', '2026-12-01', unknown, unknown, unknown, 3000).
tariff('TAR_DEST006_WNA_UMUM_20261201', 'DEST006', 'wna_umum', '2026-12-01', unknown, unknown, unknown, 15000).
tariff('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261201', 'DEST006', 'wna_pelajar_surabaya', '2026-12-01', unknown, unknown, unknown, 0).
tariff('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261201', 'DEST006', 'wna_pelajar_non_surabaya', '2026-12-01', unknown, unknown, unknown, 3000).
tariff('TAR_DEST006_WNI_UMUM_20261202', 'DEST006', 'wni_umum', '2026-12-02', unknown, unknown, unknown, 5000).
tariff('TAR_DEST006_PELAJAR_SURABAYA_20261202', 'DEST006', 'pelajar_surabaya', '2026-12-02', unknown, unknown, unknown, 0).
tariff('TAR_DEST006_PELAJAR_NON_SURABAYA_20261202', 'DEST006', 'pelajar_non_surabaya', '2026-12-02', unknown, unknown, unknown, 3000).
tariff('TAR_DEST006_WNA_UMUM_20261202', 'DEST006', 'wna_umum', '2026-12-02', unknown, unknown, unknown, 15000).
tariff('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261202', 'DEST006', 'wna_pelajar_surabaya', '2026-12-02', unknown, unknown, unknown, 0).
tariff('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261202', 'DEST006', 'wna_pelajar_non_surabaya', '2026-12-02', unknown, unknown, unknown, 3000).
tariff('TAR_DEST006_WNI_UMUM_20261203', 'DEST006', 'wni_umum', '2026-12-03', unknown, unknown, unknown, 5000).
tariff('TAR_DEST006_PELAJAR_SURABAYA_20261203', 'DEST006', 'pelajar_surabaya', '2026-12-03', unknown, unknown, unknown, 0).
tariff('TAR_DEST006_PELAJAR_NON_SURABAYA_20261203', 'DEST006', 'pelajar_non_surabaya', '2026-12-03', unknown, unknown, unknown, 3000).
tariff('TAR_DEST006_WNA_UMUM_20261203', 'DEST006', 'wna_umum', '2026-12-03', unknown, unknown, unknown, 15000).
tariff('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261203', 'DEST006', 'wna_pelajar_surabaya', '2026-12-03', unknown, unknown, unknown, 0).
tariff('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261203', 'DEST006', 'wna_pelajar_non_surabaya', '2026-12-03', unknown, unknown, unknown, 3000).
tariff('TAR_DEST006_WNI_UMUM_20261204', 'DEST006', 'wni_umum', '2026-12-04', unknown, unknown, unknown, 5000).
tariff('TAR_DEST006_PELAJAR_SURABAYA_20261204', 'DEST006', 'pelajar_surabaya', '2026-12-04', unknown, unknown, unknown, 0).
tariff('TAR_DEST006_PELAJAR_NON_SURABAYA_20261204', 'DEST006', 'pelajar_non_surabaya', '2026-12-04', unknown, unknown, unknown, 3000).
tariff('TAR_DEST006_WNA_UMUM_20261204', 'DEST006', 'wna_umum', '2026-12-04', unknown, unknown, unknown, 15000).
tariff('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261204', 'DEST006', 'wna_pelajar_surabaya', '2026-12-04', unknown, unknown, unknown, 0).
tariff('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261204', 'DEST006', 'wna_pelajar_non_surabaya', '2026-12-04', unknown, unknown, unknown, 3000).
tariff('TAR_DEST006_WNI_UMUM_20261205', 'DEST006', 'wni_umum', '2026-12-05', unknown, unknown, unknown, 5000).
tariff('TAR_DEST006_PELAJAR_SURABAYA_20261205', 'DEST006', 'pelajar_surabaya', '2026-12-05', unknown, unknown, unknown, 0).
tariff('TAR_DEST006_PELAJAR_NON_SURABAYA_20261205', 'DEST006', 'pelajar_non_surabaya', '2026-12-05', unknown, unknown, unknown, 3000).
tariff('TAR_DEST006_WNA_UMUM_20261205', 'DEST006', 'wna_umum', '2026-12-05', unknown, unknown, unknown, 15000).
tariff('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261205', 'DEST006', 'wna_pelajar_surabaya', '2026-12-05', unknown, unknown, unknown, 0).
tariff('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261205', 'DEST006', 'wna_pelajar_non_surabaya', '2026-12-05', unknown, unknown, unknown, 3000).
tariff('TAR_DEST006_WNI_UMUM_20261206', 'DEST006', 'wni_umum', '2026-12-06', unknown, unknown, unknown, 5000).
tariff('TAR_DEST006_PELAJAR_SURABAYA_20261206', 'DEST006', 'pelajar_surabaya', '2026-12-06', unknown, unknown, unknown, 0).
tariff('TAR_DEST006_PELAJAR_NON_SURABAYA_20261206', 'DEST006', 'pelajar_non_surabaya', '2026-12-06', unknown, unknown, unknown, 3000).
tariff('TAR_DEST006_WNA_UMUM_20261206', 'DEST006', 'wna_umum', '2026-12-06', unknown, unknown, unknown, 15000).
tariff('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261206', 'DEST006', 'wna_pelajar_surabaya', '2026-12-06', unknown, unknown, unknown, 0).
tariff('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261206', 'DEST006', 'wna_pelajar_non_surabaya', '2026-12-06', unknown, unknown, unknown, 3000).
tariff('TAR_DEST007_WNI_UMUM_20261201', 'DEST007', 'wni_umum', '2026-12-01', unknown, unknown, unknown, 5000).
tariff('TAR_DEST007_PELAJAR_SURABAYA_20261201', 'DEST007', 'pelajar_surabaya', '2026-12-01', unknown, unknown, unknown, 0).
tariff('TAR_DEST007_PELAJAR_NON_SURABAYA_20261201', 'DEST007', 'pelajar_non_surabaya', '2026-12-01', unknown, unknown, unknown, 3000).
tariff('TAR_DEST007_WNA_UMUM_20261201', 'DEST007', 'wna_umum', '2026-12-01', unknown, unknown, unknown, 15000).
tariff('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261201', 'DEST007', 'wna_pelajar_surabaya', '2026-12-01', unknown, unknown, unknown, 0).
tariff('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261201', 'DEST007', 'wna_pelajar_non_surabaya', '2026-12-01', unknown, unknown, unknown, 3000).
tariff('TAR_DEST007_WNI_UMUM_20261202', 'DEST007', 'wni_umum', '2026-12-02', unknown, unknown, unknown, 5000).
tariff('TAR_DEST007_PELAJAR_SURABAYA_20261202', 'DEST007', 'pelajar_surabaya', '2026-12-02', unknown, unknown, unknown, 0).
tariff('TAR_DEST007_PELAJAR_NON_SURABAYA_20261202', 'DEST007', 'pelajar_non_surabaya', '2026-12-02', unknown, unknown, unknown, 3000).
tariff('TAR_DEST007_WNA_UMUM_20261202', 'DEST007', 'wna_umum', '2026-12-02', unknown, unknown, unknown, 15000).
tariff('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261202', 'DEST007', 'wna_pelajar_surabaya', '2026-12-02', unknown, unknown, unknown, 0).
tariff('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261202', 'DEST007', 'wna_pelajar_non_surabaya', '2026-12-02', unknown, unknown, unknown, 3000).
tariff('TAR_DEST007_WNI_UMUM_20261203', 'DEST007', 'wni_umum', '2026-12-03', unknown, unknown, unknown, 5000).
tariff('TAR_DEST007_PELAJAR_SURABAYA_20261203', 'DEST007', 'pelajar_surabaya', '2026-12-03', unknown, unknown, unknown, 0).
tariff('TAR_DEST007_PELAJAR_NON_SURABAYA_20261203', 'DEST007', 'pelajar_non_surabaya', '2026-12-03', unknown, unknown, unknown, 3000).
tariff('TAR_DEST007_WNA_UMUM_20261203', 'DEST007', 'wna_umum', '2026-12-03', unknown, unknown, unknown, 15000).
tariff('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261203', 'DEST007', 'wna_pelajar_surabaya', '2026-12-03', unknown, unknown, unknown, 0).
tariff('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261203', 'DEST007', 'wna_pelajar_non_surabaya', '2026-12-03', unknown, unknown, unknown, 3000).
tariff('TAR_DEST007_WNI_UMUM_20261204', 'DEST007', 'wni_umum', '2026-12-04', unknown, unknown, unknown, 5000).
tariff('TAR_DEST007_PELAJAR_SURABAYA_20261204', 'DEST007', 'pelajar_surabaya', '2026-12-04', unknown, unknown, unknown, 0).
tariff('TAR_DEST007_PELAJAR_NON_SURABAYA_20261204', 'DEST007', 'pelajar_non_surabaya', '2026-12-04', unknown, unknown, unknown, 3000).
tariff('TAR_DEST007_WNA_UMUM_20261204', 'DEST007', 'wna_umum', '2026-12-04', unknown, unknown, unknown, 15000).
tariff('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261204', 'DEST007', 'wna_pelajar_surabaya', '2026-12-04', unknown, unknown, unknown, 0).
tariff('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261204', 'DEST007', 'wna_pelajar_non_surabaya', '2026-12-04', unknown, unknown, unknown, 3000).
tariff('TAR_DEST007_WNI_UMUM_20261205', 'DEST007', 'wni_umum', '2026-12-05', unknown, unknown, unknown, 5000).
tariff('TAR_DEST007_PELAJAR_SURABAYA_20261205', 'DEST007', 'pelajar_surabaya', '2026-12-05', unknown, unknown, unknown, 0).
tariff('TAR_DEST007_PELAJAR_NON_SURABAYA_20261205', 'DEST007', 'pelajar_non_surabaya', '2026-12-05', unknown, unknown, unknown, 3000).
tariff('TAR_DEST007_WNA_UMUM_20261205', 'DEST007', 'wna_umum', '2026-12-05', unknown, unknown, unknown, 15000).
tariff('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261205', 'DEST007', 'wna_pelajar_surabaya', '2026-12-05', unknown, unknown, unknown, 0).
tariff('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261205', 'DEST007', 'wna_pelajar_non_surabaya', '2026-12-05', unknown, unknown, unknown, 3000).
tariff('TAR_DEST007_WNI_UMUM_20261206', 'DEST007', 'wni_umum', '2026-12-06', unknown, unknown, unknown, 5000).
tariff('TAR_DEST007_PELAJAR_SURABAYA_20261206', 'DEST007', 'pelajar_surabaya', '2026-12-06', unknown, unknown, unknown, 0).
tariff('TAR_DEST007_PELAJAR_NON_SURABAYA_20261206', 'DEST007', 'pelajar_non_surabaya', '2026-12-06', unknown, unknown, unknown, 3000).
tariff('TAR_DEST007_WNA_UMUM_20261206', 'DEST007', 'wna_umum', '2026-12-06', unknown, unknown, unknown, 15000).
tariff('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261206', 'DEST007', 'wna_pelajar_surabaya', '2026-12-06', unknown, unknown, unknown, 0).
tariff('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261206', 'DEST007', 'wna_pelajar_non_surabaya', '2026-12-06', unknown, unknown, unknown, 3000).
tariff('TAR_DEST007_WNI_UMUM_20261207', 'DEST007', 'wni_umum', '2026-12-07', unknown, unknown, unknown, 5000).
tariff('TAR_DEST007_PELAJAR_SURABAYA_20261207', 'DEST007', 'pelajar_surabaya', '2026-12-07', unknown, unknown, unknown, 0).
tariff('TAR_DEST007_PELAJAR_NON_SURABAYA_20261207', 'DEST007', 'pelajar_non_surabaya', '2026-12-07', unknown, unknown, unknown, 3000).
tariff('TAR_DEST007_WNA_UMUM_20261207', 'DEST007', 'wna_umum', '2026-12-07', unknown, unknown, unknown, 15000).
tariff('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261207', 'DEST007', 'wna_pelajar_surabaya', '2026-12-07', unknown, unknown, unknown, 0).
tariff('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261207', 'DEST007', 'wna_pelajar_non_surabaya', '2026-12-07', unknown, unknown, unknown, 3000).
tariff('TAR_DEST008_WNI_UMUM_20261201', 'DEST008', 'wni_umum', '2026-12-01', unknown, unknown, unknown, 5000).
tariff('TAR_DEST008_PELAJAR_SURABAYA_20261201', 'DEST008', 'pelajar_surabaya', '2026-12-01', unknown, unknown, unknown, 0).
tariff('TAR_DEST008_PELAJAR_NON_SURABAYA_20261201', 'DEST008', 'pelajar_non_surabaya', '2026-12-01', unknown, unknown, unknown, 3000).
tariff('TAR_DEST008_WNA_UMUM_20261201', 'DEST008', 'wna_umum', '2026-12-01', unknown, unknown, unknown, 5000).
tariff('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261201', 'DEST008', 'wna_pelajar_surabaya', '2026-12-01', unknown, unknown, unknown, 0).
tariff('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261201', 'DEST008', 'wna_pelajar_non_surabaya', '2026-12-01', unknown, unknown, unknown, 3000).
tariff('TAR_DEST008_WNI_UMUM_20261202', 'DEST008', 'wni_umum', '2026-12-02', unknown, unknown, unknown, 5000).
tariff('TAR_DEST008_PELAJAR_SURABAYA_20261202', 'DEST008', 'pelajar_surabaya', '2026-12-02', unknown, unknown, unknown, 0).
tariff('TAR_DEST008_PELAJAR_NON_SURABAYA_20261202', 'DEST008', 'pelajar_non_surabaya', '2026-12-02', unknown, unknown, unknown, 3000).
tariff('TAR_DEST008_WNA_UMUM_20261202', 'DEST008', 'wna_umum', '2026-12-02', unknown, unknown, unknown, 5000).
tariff('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261202', 'DEST008', 'wna_pelajar_surabaya', '2026-12-02', unknown, unknown, unknown, 0).
tariff('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261202', 'DEST008', 'wna_pelajar_non_surabaya', '2026-12-02', unknown, unknown, unknown, 3000).
tariff('TAR_DEST008_WNI_UMUM_20261203', 'DEST008', 'wni_umum', '2026-12-03', unknown, unknown, unknown, 5000).
tariff('TAR_DEST008_PELAJAR_SURABAYA_20261203', 'DEST008', 'pelajar_surabaya', '2026-12-03', unknown, unknown, unknown, 0).
tariff('TAR_DEST008_PELAJAR_NON_SURABAYA_20261203', 'DEST008', 'pelajar_non_surabaya', '2026-12-03', unknown, unknown, unknown, 3000).
tariff('TAR_DEST008_WNA_UMUM_20261203', 'DEST008', 'wna_umum', '2026-12-03', unknown, unknown, unknown, 5000).
tariff('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261203', 'DEST008', 'wna_pelajar_surabaya', '2026-12-03', unknown, unknown, unknown, 0).
tariff('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261203', 'DEST008', 'wna_pelajar_non_surabaya', '2026-12-03', unknown, unknown, unknown, 3000).
tariff('TAR_DEST008_WNI_UMUM_20261204', 'DEST008', 'wni_umum', '2026-12-04', unknown, unknown, unknown, 5000).
tariff('TAR_DEST008_PELAJAR_SURABAYA_20261204', 'DEST008', 'pelajar_surabaya', '2026-12-04', unknown, unknown, unknown, 0).
tariff('TAR_DEST008_PELAJAR_NON_SURABAYA_20261204', 'DEST008', 'pelajar_non_surabaya', '2026-12-04', unknown, unknown, unknown, 3000).
tariff('TAR_DEST008_WNA_UMUM_20261204', 'DEST008', 'wna_umum', '2026-12-04', unknown, unknown, unknown, 5000).
tariff('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261204', 'DEST008', 'wna_pelajar_surabaya', '2026-12-04', unknown, unknown, unknown, 0).
tariff('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261204', 'DEST008', 'wna_pelajar_non_surabaya', '2026-12-04', unknown, unknown, unknown, 3000).
tariff('TAR_DEST008_WNI_UMUM_20261205', 'DEST008', 'wni_umum', '2026-12-05', unknown, unknown, unknown, 5000).
tariff('TAR_DEST008_PELAJAR_SURABAYA_20261205', 'DEST008', 'pelajar_surabaya', '2026-12-05', unknown, unknown, unknown, 0).
tariff('TAR_DEST008_PELAJAR_NON_SURABAYA_20261205', 'DEST008', 'pelajar_non_surabaya', '2026-12-05', unknown, unknown, unknown, 3000).
tariff('TAR_DEST008_WNA_UMUM_20261205', 'DEST008', 'wna_umum', '2026-12-05', unknown, unknown, unknown, 5000).
tariff('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261205', 'DEST008', 'wna_pelajar_surabaya', '2026-12-05', unknown, unknown, unknown, 0).
tariff('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261205', 'DEST008', 'wna_pelajar_non_surabaya', '2026-12-05', unknown, unknown, unknown, 3000).
tariff('TAR_DEST008_WNI_UMUM_20261206', 'DEST008', 'wni_umum', '2026-12-06', unknown, unknown, unknown, 5000).
tariff('TAR_DEST008_PELAJAR_SURABAYA_20261206', 'DEST008', 'pelajar_surabaya', '2026-12-06', unknown, unknown, unknown, 0).
tariff('TAR_DEST008_PELAJAR_NON_SURABAYA_20261206', 'DEST008', 'pelajar_non_surabaya', '2026-12-06', unknown, unknown, unknown, 3000).
tariff('TAR_DEST008_WNA_UMUM_20261206', 'DEST008', 'wna_umum', '2026-12-06', unknown, unknown, unknown, 5000).
tariff('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261206', 'DEST008', 'wna_pelajar_surabaya', '2026-12-06', unknown, unknown, unknown, 0).
tariff('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261206', 'DEST008', 'wna_pelajar_non_surabaya', '2026-12-06', unknown, unknown, unknown, 3000).
tariff('TAR_DEST008_WNI_UMUM_20261207', 'DEST008', 'wni_umum', '2026-12-07', unknown, unknown, unknown, 5000).
tariff('TAR_DEST008_PELAJAR_SURABAYA_20261207', 'DEST008', 'pelajar_surabaya', '2026-12-07', unknown, unknown, unknown, 0).
tariff('TAR_DEST008_PELAJAR_NON_SURABAYA_20261207', 'DEST008', 'pelajar_non_surabaya', '2026-12-07', unknown, unknown, unknown, 3000).
tariff('TAR_DEST008_WNA_UMUM_20261207', 'DEST008', 'wna_umum', '2026-12-07', unknown, unknown, unknown, 5000).
tariff('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261207', 'DEST008', 'wna_pelajar_surabaya', '2026-12-07', unknown, unknown, unknown, 0).
tariff('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261207', 'DEST008', 'wna_pelajar_non_surabaya', '2026-12-07', unknown, unknown, unknown, 3000).
tariff('TAR_DEST009_WNI_UMUM_20261201', 'DEST009', 'wni_umum', '2026-12-01', unknown, unknown, unknown, 5000).
tariff('TAR_DEST009_PELAJAR_SURABAYA_20261201', 'DEST009', 'pelajar_surabaya', '2026-12-01', unknown, unknown, unknown, 0).
tariff('TAR_DEST009_PELAJAR_NON_SURABAYA_20261201', 'DEST009', 'pelajar_non_surabaya', '2026-12-01', unknown, unknown, unknown, 3000).
tariff('TAR_DEST009_WNA_UMUM_20261201', 'DEST009', 'wna_umum', '2026-12-01', unknown, unknown, unknown, 15000).
tariff('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261201', 'DEST009', 'wna_pelajar_surabaya', '2026-12-01', unknown, unknown, unknown, 15000).
tariff('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261201', 'DEST009', 'wna_pelajar_non_surabaya', '2026-12-01', unknown, unknown, unknown, 15000).
tariff('TAR_DEST009_WNI_UMUM_20261202', 'DEST009', 'wni_umum', '2026-12-02', unknown, unknown, unknown, 5000).
tariff('TAR_DEST009_PELAJAR_SURABAYA_20261202', 'DEST009', 'pelajar_surabaya', '2026-12-02', unknown, unknown, unknown, 0).
tariff('TAR_DEST009_PELAJAR_NON_SURABAYA_20261202', 'DEST009', 'pelajar_non_surabaya', '2026-12-02', unknown, unknown, unknown, 3000).
tariff('TAR_DEST009_WNA_UMUM_20261202', 'DEST009', 'wna_umum', '2026-12-02', unknown, unknown, unknown, 15000).
tariff('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261202', 'DEST009', 'wna_pelajar_surabaya', '2026-12-02', unknown, unknown, unknown, 15000).
tariff('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261202', 'DEST009', 'wna_pelajar_non_surabaya', '2026-12-02', unknown, unknown, unknown, 15000).
tariff('TAR_DEST009_WNI_UMUM_20261203', 'DEST009', 'wni_umum', '2026-12-03', unknown, unknown, unknown, 5000).
tariff('TAR_DEST009_PELAJAR_SURABAYA_20261203', 'DEST009', 'pelajar_surabaya', '2026-12-03', unknown, unknown, unknown, 0).
tariff('TAR_DEST009_PELAJAR_NON_SURABAYA_20261203', 'DEST009', 'pelajar_non_surabaya', '2026-12-03', unknown, unknown, unknown, 3000).
tariff('TAR_DEST009_WNA_UMUM_20261203', 'DEST009', 'wna_umum', '2026-12-03', unknown, unknown, unknown, 15000).
tariff('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261203', 'DEST009', 'wna_pelajar_surabaya', '2026-12-03', unknown, unknown, unknown, 15000).
tariff('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261203', 'DEST009', 'wna_pelajar_non_surabaya', '2026-12-03', unknown, unknown, unknown, 15000).
tariff('TAR_DEST009_WNI_UMUM_20261204', 'DEST009', 'wni_umum', '2026-12-04', unknown, unknown, unknown, 5000).
tariff('TAR_DEST009_PELAJAR_SURABAYA_20261204', 'DEST009', 'pelajar_surabaya', '2026-12-04', unknown, unknown, unknown, 0).
tariff('TAR_DEST009_PELAJAR_NON_SURABAYA_20261204', 'DEST009', 'pelajar_non_surabaya', '2026-12-04', unknown, unknown, unknown, 3000).
tariff('TAR_DEST009_WNA_UMUM_20261204', 'DEST009', 'wna_umum', '2026-12-04', unknown, unknown, unknown, 15000).
tariff('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261204', 'DEST009', 'wna_pelajar_surabaya', '2026-12-04', unknown, unknown, unknown, 15000).
tariff('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261204', 'DEST009', 'wna_pelajar_non_surabaya', '2026-12-04', unknown, unknown, unknown, 15000).
tariff('TAR_DEST009_WNI_UMUM_20261205', 'DEST009', 'wni_umum', '2026-12-05', unknown, unknown, unknown, 5000).
tariff('TAR_DEST009_PELAJAR_SURABAYA_20261205', 'DEST009', 'pelajar_surabaya', '2026-12-05', unknown, unknown, unknown, 0).
tariff('TAR_DEST009_PELAJAR_NON_SURABAYA_20261205', 'DEST009', 'pelajar_non_surabaya', '2026-12-05', unknown, unknown, unknown, 3000).
tariff('TAR_DEST009_WNA_UMUM_20261205', 'DEST009', 'wna_umum', '2026-12-05', unknown, unknown, unknown, 15000).
tariff('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261205', 'DEST009', 'wna_pelajar_surabaya', '2026-12-05', unknown, unknown, unknown, 15000).
tariff('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261205', 'DEST009', 'wna_pelajar_non_surabaya', '2026-12-05', unknown, unknown, unknown, 15000).
tariff('TAR_DEST009_WNI_UMUM_20261206', 'DEST009', 'wni_umum', '2026-12-06', unknown, unknown, unknown, 5000).
tariff('TAR_DEST009_PELAJAR_SURABAYA_20261206', 'DEST009', 'pelajar_surabaya', '2026-12-06', unknown, unknown, unknown, 0).
tariff('TAR_DEST009_PELAJAR_NON_SURABAYA_20261206', 'DEST009', 'pelajar_non_surabaya', '2026-12-06', unknown, unknown, unknown, 3000).
tariff('TAR_DEST009_WNA_UMUM_20261206', 'DEST009', 'wna_umum', '2026-12-06', unknown, unknown, unknown, 15000).
tariff('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261206', 'DEST009', 'wna_pelajar_surabaya', '2026-12-06', unknown, unknown, unknown, 15000).
tariff('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261206', 'DEST009', 'wna_pelajar_non_surabaya', '2026-12-06', unknown, unknown, unknown, 15000).
tariff('TAR_DEST009_WNI_UMUM_20261207', 'DEST009', 'wni_umum', '2026-12-07', unknown, unknown, unknown, 5000).
tariff('TAR_DEST009_PELAJAR_SURABAYA_20261207', 'DEST009', 'pelajar_surabaya', '2026-12-07', unknown, unknown, unknown, 0).
tariff('TAR_DEST009_PELAJAR_NON_SURABAYA_20261207', 'DEST009', 'pelajar_non_surabaya', '2026-12-07', unknown, unknown, unknown, 3000).
tariff('TAR_DEST009_WNA_UMUM_20261207', 'DEST009', 'wna_umum', '2026-12-07', unknown, unknown, unknown, 5000).
tariff('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261207', 'DEST009', 'wna_pelajar_surabaya', '2026-12-07', unknown, unknown, unknown, 0).
tariff('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261207', 'DEST009', 'wna_pelajar_non_surabaya', '2026-12-07', unknown, unknown, unknown, 3000).
tariff('TAR_DEST010_WNI_UMUM_20261201', 'DEST010', 'wni_umum', '2026-12-01', unknown, unknown, unknown, 10000).
tariff('TAR_DEST010_WNA_UMUM_20261201', 'DEST010', 'wna_umum', '2026-12-01', unknown, unknown, unknown, 10000).
tariff('TAR_DEST010_WNI_UMUM_20261202', 'DEST010', 'wni_umum', '2026-12-02', unknown, unknown, unknown, 10000).
tariff('TAR_DEST010_WNA_UMUM_20261202', 'DEST010', 'wna_umum', '2026-12-02', unknown, unknown, unknown, 10000).
tariff('TAR_DEST010_WNI_UMUM_20261203', 'DEST010', 'wni_umum', '2026-12-03', unknown, unknown, unknown, 10000).
tariff('TAR_DEST010_WNA_UMUM_20261203', 'DEST010', 'wna_umum', '2026-12-03', unknown, unknown, unknown, 10000).
tariff('TAR_DEST010_WNI_UMUM_20261204', 'DEST010', 'wni_umum', '2026-12-04', unknown, unknown, unknown, 10000).
tariff('TAR_DEST010_WNA_UMUM_20261204', 'DEST010', 'wna_umum', '2026-12-04', unknown, unknown, unknown, 10000).
tariff('TAR_DEST010_WNI_UMUM_20261205', 'DEST010', 'wni_umum', '2026-12-05', unknown, unknown, unknown, 10000).
tariff('TAR_DEST010_WNA_UMUM_20261205', 'DEST010', 'wna_umum', '2026-12-05', unknown, unknown, unknown, 10000).
tariff('TAR_DEST010_WNI_UMUM_20261206', 'DEST010', 'wni_umum', '2026-12-06', unknown, unknown, unknown, 10000).
tariff('TAR_DEST010_WNA_UMUM_20261206', 'DEST010', 'wna_umum', '2026-12-06', unknown, unknown, unknown, 10000).
tariff('TAR_DEST010_WNI_UMUM_20261207', 'DEST010', 'wni_umum', '2026-12-07', unknown, unknown, unknown, 10000).
tariff('TAR_DEST010_WNA_UMUM_20261207', 'DEST010', 'wna_umum', '2026-12-07', unknown, unknown, unknown, 10000).
tariff('TAR_DEST011_WNI_UMUM_20261201', 'DEST011', 'wni_umum', '2026-12-01', unknown, unknown, unknown, 10000).
tariff('TAR_DEST011_WNA_UMUM_20261201', 'DEST011', 'wna_umum', '2026-12-01', unknown, unknown, unknown, 10000).
tariff('TAR_DEST011_WNI_UMUM_20261202', 'DEST011', 'wni_umum', '2026-12-02', unknown, unknown, unknown, 10000).
tariff('TAR_DEST011_WNA_UMUM_20261202', 'DEST011', 'wna_umum', '2026-12-02', unknown, unknown, unknown, 10000).
tariff('TAR_DEST011_WNI_UMUM_20261203', 'DEST011', 'wni_umum', '2026-12-03', unknown, unknown, unknown, 10000).
tariff('TAR_DEST011_WNA_UMUM_20261203', 'DEST011', 'wna_umum', '2026-12-03', unknown, unknown, unknown, 10000).
tariff('TAR_DEST011_WNI_UMUM_20261204', 'DEST011', 'wni_umum', '2026-12-04', unknown, unknown, unknown, 10000).
tariff('TAR_DEST011_WNA_UMUM_20261204', 'DEST011', 'wna_umum', '2026-12-04', unknown, unknown, unknown, 10000).
tariff('TAR_DEST011_WNI_UMUM_20261205', 'DEST011', 'wni_umum', '2026-12-05', unknown, unknown, unknown, 10000).
tariff('TAR_DEST011_WNA_UMUM_20261205', 'DEST011', 'wna_umum', '2026-12-05', unknown, unknown, unknown, 10000).
tariff('TAR_DEST011_WNI_UMUM_20261206', 'DEST011', 'wni_umum', '2026-12-06', unknown, unknown, unknown, 10000).
tariff('TAR_DEST011_WNA_UMUM_20261206', 'DEST011', 'wna_umum', '2026-12-06', unknown, unknown, unknown, 10000).
tariff('TAR_DEST011_WNI_UMUM_20261207', 'DEST011', 'wni_umum', '2026-12-07', unknown, unknown, unknown, 10000).
tariff('TAR_DEST011_WNA_UMUM_20261207', 'DEST011', 'wna_umum', '2026-12-07', unknown, unknown, unknown, 10000).
tariff('TAR_DEST012_WNI_UMUM_20261201', 'DEST012', 'wni_umum', '2026-12-01', unknown, unknown, unknown, 5000).
tariff('TAR_DEST012_PELAJAR_SURABAYA_20261201', 'DEST012', 'pelajar_surabaya', '2026-12-01', unknown, unknown, unknown, 0).
tariff('TAR_DEST012_PELAJAR_NON_SURABAYA_20261201', 'DEST012', 'pelajar_non_surabaya', '2026-12-01', unknown, unknown, unknown, 2500).
tariff('TAR_DEST012_WNA_UMUM_20261201', 'DEST012', 'wna_umum', '2026-12-01', unknown, unknown, unknown, 15000).
tariff('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261201', 'DEST012', 'wna_pelajar_surabaya', '2026-12-01', unknown, unknown, unknown, 15000).
tariff('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261201', 'DEST012', 'wna_pelajar_non_surabaya', '2026-12-01', unknown, unknown, unknown, 15000).
tariff('TAR_DEST012_WNI_UMUM_20261202', 'DEST012', 'wni_umum', '2026-12-02', unknown, unknown, unknown, 5000).
tariff('TAR_DEST012_PELAJAR_SURABAYA_20261202', 'DEST012', 'pelajar_surabaya', '2026-12-02', unknown, unknown, unknown, 0).
tariff('TAR_DEST012_PELAJAR_NON_SURABAYA_20261202', 'DEST012', 'pelajar_non_surabaya', '2026-12-02', unknown, unknown, unknown, 2500).
tariff('TAR_DEST012_WNA_UMUM_20261202', 'DEST012', 'wna_umum', '2026-12-02', unknown, unknown, unknown, 15000).
tariff('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261202', 'DEST012', 'wna_pelajar_surabaya', '2026-12-02', unknown, unknown, unknown, 15000).
tariff('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261202', 'DEST012', 'wna_pelajar_non_surabaya', '2026-12-02', unknown, unknown, unknown, 15000).
tariff('TAR_DEST012_WNI_UMUM_20261203', 'DEST012', 'wni_umum', '2026-12-03', unknown, unknown, unknown, 5000).
tariff('TAR_DEST012_PELAJAR_SURABAYA_20261203', 'DEST012', 'pelajar_surabaya', '2026-12-03', unknown, unknown, unknown, 0).
tariff('TAR_DEST012_PELAJAR_NON_SURABAYA_20261203', 'DEST012', 'pelajar_non_surabaya', '2026-12-03', unknown, unknown, unknown, 2500).
tariff('TAR_DEST012_WNA_UMUM_20261203', 'DEST012', 'wna_umum', '2026-12-03', unknown, unknown, unknown, 15000).
tariff('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261203', 'DEST012', 'wna_pelajar_surabaya', '2026-12-03', unknown, unknown, unknown, 15000).
tariff('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261203', 'DEST012', 'wna_pelajar_non_surabaya', '2026-12-03', unknown, unknown, unknown, 15000).
tariff('TAR_DEST012_WNI_UMUM_20261204', 'DEST012', 'wni_umum', '2026-12-04', unknown, unknown, unknown, 5000).
tariff('TAR_DEST012_PELAJAR_SURABAYA_20261204', 'DEST012', 'pelajar_surabaya', '2026-12-04', unknown, unknown, unknown, 0).
tariff('TAR_DEST012_PELAJAR_NON_SURABAYA_20261204', 'DEST012', 'pelajar_non_surabaya', '2026-12-04', unknown, unknown, unknown, 2500).
tariff('TAR_DEST012_WNA_UMUM_20261204', 'DEST012', 'wna_umum', '2026-12-04', unknown, unknown, unknown, 15000).
tariff('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261204', 'DEST012', 'wna_pelajar_surabaya', '2026-12-04', unknown, unknown, unknown, 15000).
tariff('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261204', 'DEST012', 'wna_pelajar_non_surabaya', '2026-12-04', unknown, unknown, unknown, 15000).
tariff('TAR_DEST012_WNI_UMUM_20261205', 'DEST012', 'wni_umum', '2026-12-05', unknown, unknown, unknown, 5000).
tariff('TAR_DEST012_PELAJAR_SURABAYA_20261205', 'DEST012', 'pelajar_surabaya', '2026-12-05', unknown, unknown, unknown, 0).
tariff('TAR_DEST012_PELAJAR_NON_SURABAYA_20261205', 'DEST012', 'pelajar_non_surabaya', '2026-12-05', unknown, unknown, unknown, 2500).
tariff('TAR_DEST012_WNA_UMUM_20261205', 'DEST012', 'wna_umum', '2026-12-05', unknown, unknown, unknown, 15000).
tariff('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261205', 'DEST012', 'wna_pelajar_surabaya', '2026-12-05', unknown, unknown, unknown, 0).
tariff('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261205', 'DEST012', 'wna_pelajar_non_surabaya', '2026-12-05', unknown, unknown, unknown, 2500).
tariff('TAR_DEST012_WNI_UMUM_20261206', 'DEST012', 'wni_umum', '2026-12-06', unknown, unknown, unknown, 5000).
tariff('TAR_DEST012_PELAJAR_SURABAYA_20261206', 'DEST012', 'pelajar_surabaya', '2026-12-06', unknown, unknown, unknown, 0).
tariff('TAR_DEST012_PELAJAR_NON_SURABAYA_20261206', 'DEST012', 'pelajar_non_surabaya', '2026-12-06', unknown, unknown, unknown, 2500).
tariff('TAR_DEST012_WNA_UMUM_20261206', 'DEST012', 'wna_umum', '2026-12-06', unknown, unknown, unknown, 15000).
tariff('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261206', 'DEST012', 'wna_pelajar_surabaya', '2026-12-06', unknown, unknown, unknown, 0).
tariff('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261206', 'DEST012', 'wna_pelajar_non_surabaya', '2026-12-06', unknown, unknown, unknown, 2500).
tariff('TAR_DEST012_WNI_UMUM_20261207', 'DEST012', 'wni_umum', '2026-12-07', unknown, unknown, unknown, 5000).
tariff('TAR_DEST012_PELAJAR_SURABAYA_20261207', 'DEST012', 'pelajar_surabaya', '2026-12-07', unknown, unknown, unknown, 0).
tariff('TAR_DEST012_PELAJAR_NON_SURABAYA_20261207', 'DEST012', 'pelajar_non_surabaya', '2026-12-07', unknown, unknown, unknown, 2500).
tariff('TAR_DEST012_WNA_UMUM_20261207', 'DEST012', 'wna_umum', '2026-12-07', unknown, unknown, unknown, 5000).
tariff('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261207', 'DEST012', 'wna_pelajar_surabaya', '2026-12-07', unknown, unknown, unknown, 0).
tariff('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261207', 'DEST012', 'wna_pelajar_non_surabaya', '2026-12-07', unknown, unknown, unknown, 2500).
tariff('TAR_DEST013_WNI_DEWASA_20261201', 'DEST013', 'wni_dewasa', '2026-12-01', unknown, unknown, unknown, 20000).
tariff('TAR_DEST013_WNA_DEWASA_20261201', 'DEST013', 'wna_dewasa', '2026-12-01', unknown, unknown, unknown, 20000).
tariff('TAR_DEST013_WNI_DEWASA_20261202', 'DEST013', 'wni_dewasa', '2026-12-02', unknown, unknown, unknown, 20000).
tariff('TAR_DEST013_WNA_DEWASA_20261202', 'DEST013', 'wna_dewasa', '2026-12-02', unknown, unknown, unknown, 20000).
tariff('TAR_DEST013_WNI_DEWASA_20261203', 'DEST013', 'wni_dewasa', '2026-12-03', unknown, unknown, unknown, 20000).
tariff('TAR_DEST013_WNA_DEWASA_20261203', 'DEST013', 'wna_dewasa', '2026-12-03', unknown, unknown, unknown, 20000).
tariff('TAR_DEST013_WNI_DEWASA_20261204', 'DEST013', 'wni_dewasa', '2026-12-04', unknown, unknown, unknown, 20000).
tariff('TAR_DEST013_WNA_DEWASA_20261204', 'DEST013', 'wna_dewasa', '2026-12-04', unknown, unknown, unknown, 20000).
tariff('TAR_DEST013_WNI_DEWASA_20261205', 'DEST013', 'wni_dewasa', '2026-12-05', unknown, unknown, unknown, 20000).
tariff('TAR_DEST013_WNA_DEWASA_20261205', 'DEST013', 'wna_dewasa', '2026-12-05', unknown, unknown, unknown, 20000).
tariff('TAR_DEST013_WNI_DEWASA_20261206', 'DEST013', 'wni_dewasa', '2026-12-06', unknown, unknown, unknown, 20000).
tariff('TAR_DEST013_WNA_DEWASA_20261206', 'DEST013', 'wna_dewasa', '2026-12-06', unknown, unknown, unknown, 20000).
tariff('TAR_DEST013_WNI_DEWASA_20261207', 'DEST013', 'wni_dewasa', '2026-12-07', unknown, unknown, unknown, 20000).
tariff('TAR_DEST013_WNA_DEWASA_20261207', 'DEST013', 'wna_dewasa', '2026-12-07', unknown, unknown, unknown, 20000).
tariff('TAR_DEST013_WNI_ANAK_20261201', 'DEST013', 'wni_anak', '2026-12-01', unknown, unknown, unknown, 5000).
tariff('TAR_DEST013_WNA_ANAK_20261201', 'DEST013', 'wna_anak', '2026-12-01', unknown, unknown, unknown, 5000).
tariff('TAR_DEST013_WNI_ANAK_20261202', 'DEST013', 'wni_anak', '2026-12-02', unknown, unknown, unknown, 5000).
tariff('TAR_DEST013_WNA_ANAK_20261202', 'DEST013', 'wna_anak', '2026-12-02', unknown, unknown, unknown, 5000).
tariff('TAR_DEST013_WNI_ANAK_20261203', 'DEST013', 'wni_anak', '2026-12-03', unknown, unknown, unknown, 5000).
tariff('TAR_DEST013_WNA_ANAK_20261203', 'DEST013', 'wna_anak', '2026-12-03', unknown, unknown, unknown, 5000).
tariff('TAR_DEST013_WNI_ANAK_20261204', 'DEST013', 'wni_anak', '2026-12-04', unknown, unknown, unknown, 5000).
tariff('TAR_DEST013_WNA_ANAK_20261204', 'DEST013', 'wna_anak', '2026-12-04', unknown, unknown, unknown, 5000).
tariff('TAR_DEST013_WNI_ANAK_20261205', 'DEST013', 'wni_anak', '2026-12-05', unknown, unknown, unknown, 5000).
tariff('TAR_DEST013_WNA_ANAK_20261205', 'DEST013', 'wna_anak', '2026-12-05', unknown, unknown, unknown, 5000).
tariff('TAR_DEST013_WNI_ANAK_20261206', 'DEST013', 'wni_anak', '2026-12-06', unknown, unknown, unknown, 5000).
tariff('TAR_DEST013_WNA_ANAK_20261206', 'DEST013', 'wna_anak', '2026-12-06', unknown, unknown, unknown, 5000).
tariff('TAR_DEST013_WNI_ANAK_20261207', 'DEST013', 'wni_anak', '2026-12-07', unknown, unknown, unknown, 5000).
tariff('TAR_DEST013_WNA_ANAK_20261207', 'DEST013', 'wna_anak', '2026-12-07', unknown, unknown, unknown, 5000).
tariff('TAR_DEST003_WNI_UMUM_20261207', 'DEST003', 'wni_umum', '2026-12-07', unknown, unknown, unknown, 7000).
tariff('TAR_DEST003_PELAJAR_SURABAYA_20261207', 'DEST003', 'pelajar_surabaya', '2026-12-07', unknown, unknown, unknown, 0).
tariff('TAR_DEST003_PELAJAR_NON_SURABAYA_20261207', 'DEST003', 'pelajar_non_surabaya', '2026-12-07', unknown, unknown, unknown, 3500).
tariff('TAR_DEST003_WNA_UMUM_20261207', 'DEST003', 'wna_umum', '2026-12-07', unknown, unknown, unknown, 7000).

:- dynamic tariff_conditions/2.
tariff_conditions('TAR_DEST001_UMUM', []).
tariff_conditions('TAR_DEST002_UMUM', []).
tariff_conditions('TAR_DEST002_PELAJAR_SURABAYA', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST003_WNI_UMUM', []).
tariff_conditions('TAR_DEST003_PELAJAR_SURABAYA', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST003_PELAJAR_NON_SURABAYA', []).
tariff_conditions('TAR_DEST003_WNA_UMUM', []).
tariff_conditions('TAR_DEST001_UMUM_20261207', []).
tariff_conditions('TAR_DEST002_PELAJAR_NON_SURABAYA', []).
tariff_conditions('TAR_DEST004_WNI_UMUM_20261201', []).
tariff_conditions('TAR_DEST004_WNA_UMUM_20261201', []).
tariff_conditions('TAR_DEST004_WNI_UMUM_20261202', []).
tariff_conditions('TAR_DEST004_WNA_UMUM_20261202', []).
tariff_conditions('TAR_DEST004_WNI_UMUM_20261203', []).
tariff_conditions('TAR_DEST004_WNA_UMUM_20261203', []).
tariff_conditions('TAR_DEST004_WNI_UMUM_20261204', []).
tariff_conditions('TAR_DEST004_WNA_UMUM_20261204', []).
tariff_conditions('TAR_DEST004_WNI_UMUM_20261205', []).
tariff_conditions('TAR_DEST004_WNA_UMUM_20261205', []).
tariff_conditions('TAR_DEST004_WNI_UMUM_20261206', []).
tariff_conditions('TAR_DEST004_WNA_UMUM_20261206', []).
tariff_conditions('TAR_DEST004_WNI_UMUM_20261207', []).
tariff_conditions('TAR_DEST004_WNA_UMUM_20261207', []).
tariff_conditions('TAR_DEST005_WNI_UMUM_20261201', []).
tariff_conditions('TAR_DEST005_PELAJAR_SURABAYA_20261201', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST005_PELAJAR_NON_SURABAYA_20261201', []).
tariff_conditions('TAR_DEST005_WNA_UMUM_20261201', []).
tariff_conditions('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261201', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261201', []).
tariff_conditions('TAR_DEST005_WNI_UMUM_20261202', []).
tariff_conditions('TAR_DEST005_PELAJAR_SURABAYA_20261202', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST005_PELAJAR_NON_SURABAYA_20261202', []).
tariff_conditions('TAR_DEST005_WNA_UMUM_20261202', []).
tariff_conditions('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261202', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261202', []).
tariff_conditions('TAR_DEST005_WNI_UMUM_20261203', []).
tariff_conditions('TAR_DEST005_PELAJAR_SURABAYA_20261203', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST005_PELAJAR_NON_SURABAYA_20261203', []).
tariff_conditions('TAR_DEST005_WNA_UMUM_20261203', []).
tariff_conditions('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261203', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261203', []).
tariff_conditions('TAR_DEST005_WNI_UMUM_20261204', []).
tariff_conditions('TAR_DEST005_PELAJAR_SURABAYA_20261204', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST005_PELAJAR_NON_SURABAYA_20261204', []).
tariff_conditions('TAR_DEST005_WNA_UMUM_20261204', []).
tariff_conditions('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261204', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261204', []).
tariff_conditions('TAR_DEST005_WNI_UMUM_20261205', []).
tariff_conditions('TAR_DEST005_PELAJAR_SURABAYA_20261205', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST005_PELAJAR_NON_SURABAYA_20261205', []).
tariff_conditions('TAR_DEST005_WNA_UMUM_20261205', []).
tariff_conditions('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261205', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261205', []).
tariff_conditions('TAR_DEST005_WNI_UMUM_20261206', []).
tariff_conditions('TAR_DEST005_PELAJAR_SURABAYA_20261206', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST005_PELAJAR_NON_SURABAYA_20261206', []).
tariff_conditions('TAR_DEST005_WNA_UMUM_20261206', []).
tariff_conditions('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261206', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261206', []).
tariff_conditions('TAR_DEST005_WNI_UMUM_20261207', []).
tariff_conditions('TAR_DEST005_PELAJAR_SURABAYA_20261207', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST005_PELAJAR_NON_SURABAYA_20261207', []).
tariff_conditions('TAR_DEST005_WNA_UMUM_20261207', []).
tariff_conditions('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261207', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261207', []).
tariff_conditions('TAR_DEST006_WNI_UMUM_20261201', []).
tariff_conditions('TAR_DEST006_PELAJAR_SURABAYA_20261201', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST006_PELAJAR_NON_SURABAYA_20261201', []).
tariff_conditions('TAR_DEST006_WNA_UMUM_20261201', []).
tariff_conditions('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261201', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261201', []).
tariff_conditions('TAR_DEST006_WNI_UMUM_20261202', []).
tariff_conditions('TAR_DEST006_PELAJAR_SURABAYA_20261202', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST006_PELAJAR_NON_SURABAYA_20261202', []).
tariff_conditions('TAR_DEST006_WNA_UMUM_20261202', []).
tariff_conditions('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261202', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261202', []).
tariff_conditions('TAR_DEST006_WNI_UMUM_20261203', []).
tariff_conditions('TAR_DEST006_PELAJAR_SURABAYA_20261203', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST006_PELAJAR_NON_SURABAYA_20261203', []).
tariff_conditions('TAR_DEST006_WNA_UMUM_20261203', []).
tariff_conditions('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261203', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261203', []).
tariff_conditions('TAR_DEST006_WNI_UMUM_20261204', []).
tariff_conditions('TAR_DEST006_PELAJAR_SURABAYA_20261204', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST006_PELAJAR_NON_SURABAYA_20261204', []).
tariff_conditions('TAR_DEST006_WNA_UMUM_20261204', []).
tariff_conditions('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261204', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261204', []).
tariff_conditions('TAR_DEST006_WNI_UMUM_20261205', []).
tariff_conditions('TAR_DEST006_PELAJAR_SURABAYA_20261205', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST006_PELAJAR_NON_SURABAYA_20261205', []).
tariff_conditions('TAR_DEST006_WNA_UMUM_20261205', []).
tariff_conditions('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261205', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261205', []).
tariff_conditions('TAR_DEST006_WNI_UMUM_20261206', []).
tariff_conditions('TAR_DEST006_PELAJAR_SURABAYA_20261206', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST006_PELAJAR_NON_SURABAYA_20261206', []).
tariff_conditions('TAR_DEST006_WNA_UMUM_20261206', []).
tariff_conditions('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261206', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261206', []).
tariff_conditions('TAR_DEST007_WNI_UMUM_20261201', []).
tariff_conditions('TAR_DEST007_PELAJAR_SURABAYA_20261201', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST007_PELAJAR_NON_SURABAYA_20261201', []).
tariff_conditions('TAR_DEST007_WNA_UMUM_20261201', []).
tariff_conditions('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261201', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261201', []).
tariff_conditions('TAR_DEST007_WNI_UMUM_20261202', []).
tariff_conditions('TAR_DEST007_PELAJAR_SURABAYA_20261202', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST007_PELAJAR_NON_SURABAYA_20261202', []).
tariff_conditions('TAR_DEST007_WNA_UMUM_20261202', []).
tariff_conditions('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261202', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261202', []).
tariff_conditions('TAR_DEST007_WNI_UMUM_20261203', []).
tariff_conditions('TAR_DEST007_PELAJAR_SURABAYA_20261203', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST007_PELAJAR_NON_SURABAYA_20261203', []).
tariff_conditions('TAR_DEST007_WNA_UMUM_20261203', []).
tariff_conditions('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261203', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261203', []).
tariff_conditions('TAR_DEST007_WNI_UMUM_20261204', []).
tariff_conditions('TAR_DEST007_PELAJAR_SURABAYA_20261204', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST007_PELAJAR_NON_SURABAYA_20261204', []).
tariff_conditions('TAR_DEST007_WNA_UMUM_20261204', []).
tariff_conditions('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261204', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261204', []).
tariff_conditions('TAR_DEST007_WNI_UMUM_20261205', []).
tariff_conditions('TAR_DEST007_PELAJAR_SURABAYA_20261205', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST007_PELAJAR_NON_SURABAYA_20261205', []).
tariff_conditions('TAR_DEST007_WNA_UMUM_20261205', []).
tariff_conditions('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261205', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261205', []).
tariff_conditions('TAR_DEST007_WNI_UMUM_20261206', []).
tariff_conditions('TAR_DEST007_PELAJAR_SURABAYA_20261206', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST007_PELAJAR_NON_SURABAYA_20261206', []).
tariff_conditions('TAR_DEST007_WNA_UMUM_20261206', []).
tariff_conditions('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261206', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261206', []).
tariff_conditions('TAR_DEST007_WNI_UMUM_20261207', []).
tariff_conditions('TAR_DEST007_PELAJAR_SURABAYA_20261207', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST007_PELAJAR_NON_SURABAYA_20261207', []).
tariff_conditions('TAR_DEST007_WNA_UMUM_20261207', []).
tariff_conditions('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261207', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261207', []).
tariff_conditions('TAR_DEST008_WNI_UMUM_20261201', []).
tariff_conditions('TAR_DEST008_PELAJAR_SURABAYA_20261201', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST008_PELAJAR_NON_SURABAYA_20261201', []).
tariff_conditions('TAR_DEST008_WNA_UMUM_20261201', []).
tariff_conditions('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261201', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261201', []).
tariff_conditions('TAR_DEST008_WNI_UMUM_20261202', []).
tariff_conditions('TAR_DEST008_PELAJAR_SURABAYA_20261202', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST008_PELAJAR_NON_SURABAYA_20261202', []).
tariff_conditions('TAR_DEST008_WNA_UMUM_20261202', []).
tariff_conditions('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261202', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261202', []).
tariff_conditions('TAR_DEST008_WNI_UMUM_20261203', []).
tariff_conditions('TAR_DEST008_PELAJAR_SURABAYA_20261203', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST008_PELAJAR_NON_SURABAYA_20261203', []).
tariff_conditions('TAR_DEST008_WNA_UMUM_20261203', []).
tariff_conditions('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261203', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261203', []).
tariff_conditions('TAR_DEST008_WNI_UMUM_20261204', []).
tariff_conditions('TAR_DEST008_PELAJAR_SURABAYA_20261204', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST008_PELAJAR_NON_SURABAYA_20261204', []).
tariff_conditions('TAR_DEST008_WNA_UMUM_20261204', []).
tariff_conditions('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261204', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261204', []).
tariff_conditions('TAR_DEST008_WNI_UMUM_20261205', []).
tariff_conditions('TAR_DEST008_PELAJAR_SURABAYA_20261205', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST008_PELAJAR_NON_SURABAYA_20261205', []).
tariff_conditions('TAR_DEST008_WNA_UMUM_20261205', []).
tariff_conditions('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261205', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261205', []).
tariff_conditions('TAR_DEST008_WNI_UMUM_20261206', []).
tariff_conditions('TAR_DEST008_PELAJAR_SURABAYA_20261206', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST008_PELAJAR_NON_SURABAYA_20261206', []).
tariff_conditions('TAR_DEST008_WNA_UMUM_20261206', []).
tariff_conditions('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261206', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261206', []).
tariff_conditions('TAR_DEST008_WNI_UMUM_20261207', []).
tariff_conditions('TAR_DEST008_PELAJAR_SURABAYA_20261207', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST008_PELAJAR_NON_SURABAYA_20261207', []).
tariff_conditions('TAR_DEST008_WNA_UMUM_20261207', []).
tariff_conditions('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261207', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261207', []).
tariff_conditions('TAR_DEST009_WNI_UMUM_20261201', []).
tariff_conditions('TAR_DEST009_PELAJAR_SURABAYA_20261201', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST009_PELAJAR_NON_SURABAYA_20261201', []).
tariff_conditions('TAR_DEST009_WNA_UMUM_20261201', []).
tariff_conditions('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261201', []).
tariff_conditions('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261201', []).
tariff_conditions('TAR_DEST009_WNI_UMUM_20261202', []).
tariff_conditions('TAR_DEST009_PELAJAR_SURABAYA_20261202', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST009_PELAJAR_NON_SURABAYA_20261202', []).
tariff_conditions('TAR_DEST009_WNA_UMUM_20261202', []).
tariff_conditions('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261202', []).
tariff_conditions('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261202', []).
tariff_conditions('TAR_DEST009_WNI_UMUM_20261203', []).
tariff_conditions('TAR_DEST009_PELAJAR_SURABAYA_20261203', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST009_PELAJAR_NON_SURABAYA_20261203', []).
tariff_conditions('TAR_DEST009_WNA_UMUM_20261203', []).
tariff_conditions('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261203', []).
tariff_conditions('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261203', []).
tariff_conditions('TAR_DEST009_WNI_UMUM_20261204', []).
tariff_conditions('TAR_DEST009_PELAJAR_SURABAYA_20261204', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST009_PELAJAR_NON_SURABAYA_20261204', []).
tariff_conditions('TAR_DEST009_WNA_UMUM_20261204', []).
tariff_conditions('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261204', []).
tariff_conditions('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261204', []).
tariff_conditions('TAR_DEST009_WNI_UMUM_20261205', []).
tariff_conditions('TAR_DEST009_PELAJAR_SURABAYA_20261205', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST009_PELAJAR_NON_SURABAYA_20261205', []).
tariff_conditions('TAR_DEST009_WNA_UMUM_20261205', []).
tariff_conditions('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261205', []).
tariff_conditions('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261205', []).
tariff_conditions('TAR_DEST009_WNI_UMUM_20261206', []).
tariff_conditions('TAR_DEST009_PELAJAR_SURABAYA_20261206', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST009_PELAJAR_NON_SURABAYA_20261206', []).
tariff_conditions('TAR_DEST009_WNA_UMUM_20261206', []).
tariff_conditions('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261206', []).
tariff_conditions('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261206', []).
tariff_conditions('TAR_DEST009_WNI_UMUM_20261207', []).
tariff_conditions('TAR_DEST009_PELAJAR_SURABAYA_20261207', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST009_PELAJAR_NON_SURABAYA_20261207', []).
tariff_conditions('TAR_DEST009_WNA_UMUM_20261207', []).
tariff_conditions('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261207', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261207', []).
tariff_conditions('TAR_DEST010_WNI_UMUM_20261201', []).
tariff_conditions('TAR_DEST010_WNA_UMUM_20261201', []).
tariff_conditions('TAR_DEST010_WNI_UMUM_20261202', []).
tariff_conditions('TAR_DEST010_WNA_UMUM_20261202', []).
tariff_conditions('TAR_DEST010_WNI_UMUM_20261203', []).
tariff_conditions('TAR_DEST010_WNA_UMUM_20261203', []).
tariff_conditions('TAR_DEST010_WNI_UMUM_20261204', []).
tariff_conditions('TAR_DEST010_WNA_UMUM_20261204', []).
tariff_conditions('TAR_DEST010_WNI_UMUM_20261205', []).
tariff_conditions('TAR_DEST010_WNA_UMUM_20261205', []).
tariff_conditions('TAR_DEST010_WNI_UMUM_20261206', []).
tariff_conditions('TAR_DEST010_WNA_UMUM_20261206', []).
tariff_conditions('TAR_DEST010_WNI_UMUM_20261207', []).
tariff_conditions('TAR_DEST010_WNA_UMUM_20261207', []).
tariff_conditions('TAR_DEST011_WNI_UMUM_20261201', []).
tariff_conditions('TAR_DEST011_WNA_UMUM_20261201', []).
tariff_conditions('TAR_DEST011_WNI_UMUM_20261202', []).
tariff_conditions('TAR_DEST011_WNA_UMUM_20261202', []).
tariff_conditions('TAR_DEST011_WNI_UMUM_20261203', []).
tariff_conditions('TAR_DEST011_WNA_UMUM_20261203', []).
tariff_conditions('TAR_DEST011_WNI_UMUM_20261204', []).
tariff_conditions('TAR_DEST011_WNA_UMUM_20261204', []).
tariff_conditions('TAR_DEST011_WNI_UMUM_20261205', []).
tariff_conditions('TAR_DEST011_WNA_UMUM_20261205', []).
tariff_conditions('TAR_DEST011_WNI_UMUM_20261206', []).
tariff_conditions('TAR_DEST011_WNA_UMUM_20261206', []).
tariff_conditions('TAR_DEST011_WNI_UMUM_20261207', []).
tariff_conditions('TAR_DEST011_WNA_UMUM_20261207', []).
tariff_conditions('TAR_DEST012_WNI_UMUM_20261201', []).
tariff_conditions('TAR_DEST012_PELAJAR_SURABAYA_20261201', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST012_PELAJAR_NON_SURABAYA_20261201', []).
tariff_conditions('TAR_DEST012_WNA_UMUM_20261201', []).
tariff_conditions('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261201', []).
tariff_conditions('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261201', []).
tariff_conditions('TAR_DEST012_WNI_UMUM_20261202', []).
tariff_conditions('TAR_DEST012_PELAJAR_SURABAYA_20261202', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST012_PELAJAR_NON_SURABAYA_20261202', []).
tariff_conditions('TAR_DEST012_WNA_UMUM_20261202', []).
tariff_conditions('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261202', []).
tariff_conditions('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261202', []).
tariff_conditions('TAR_DEST012_WNI_UMUM_20261203', []).
tariff_conditions('TAR_DEST012_PELAJAR_SURABAYA_20261203', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST012_PELAJAR_NON_SURABAYA_20261203', []).
tariff_conditions('TAR_DEST012_WNA_UMUM_20261203', []).
tariff_conditions('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261203', []).
tariff_conditions('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261203', []).
tariff_conditions('TAR_DEST012_WNI_UMUM_20261204', []).
tariff_conditions('TAR_DEST012_PELAJAR_SURABAYA_20261204', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST012_PELAJAR_NON_SURABAYA_20261204', []).
tariff_conditions('TAR_DEST012_WNA_UMUM_20261204', []).
tariff_conditions('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261204', []).
tariff_conditions('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261204', []).
tariff_conditions('TAR_DEST012_WNI_UMUM_20261205', []).
tariff_conditions('TAR_DEST012_PELAJAR_SURABAYA_20261205', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST012_PELAJAR_NON_SURABAYA_20261205', []).
tariff_conditions('TAR_DEST012_WNA_UMUM_20261205', []).
tariff_conditions('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261205', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261205', []).
tariff_conditions('TAR_DEST012_WNI_UMUM_20261206', []).
tariff_conditions('TAR_DEST012_PELAJAR_SURABAYA_20261206', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST012_PELAJAR_NON_SURABAYA_20261206', []).
tariff_conditions('TAR_DEST012_WNA_UMUM_20261206', []).
tariff_conditions('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261206', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261206', []).
tariff_conditions('TAR_DEST012_WNI_UMUM_20261207', []).
tariff_conditions('TAR_DEST012_PELAJAR_SURABAYA_20261207', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST012_PELAJAR_NON_SURABAYA_20261207', []).
tariff_conditions('TAR_DEST012_WNA_UMUM_20261207', []).
tariff_conditions('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261207', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261207', []).
tariff_conditions('TAR_DEST013_WNI_DEWASA_20261201', []).
tariff_conditions('TAR_DEST013_WNA_DEWASA_20261201', []).
tariff_conditions('TAR_DEST013_WNI_DEWASA_20261202', []).
tariff_conditions('TAR_DEST013_WNA_DEWASA_20261202', []).
tariff_conditions('TAR_DEST013_WNI_DEWASA_20261203', []).
tariff_conditions('TAR_DEST013_WNA_DEWASA_20261203', []).
tariff_conditions('TAR_DEST013_WNI_DEWASA_20261204', []).
tariff_conditions('TAR_DEST013_WNA_DEWASA_20261204', []).
tariff_conditions('TAR_DEST013_WNI_DEWASA_20261205', []).
tariff_conditions('TAR_DEST013_WNA_DEWASA_20261205', []).
tariff_conditions('TAR_DEST013_WNI_DEWASA_20261206', []).
tariff_conditions('TAR_DEST013_WNA_DEWASA_20261206', []).
tariff_conditions('TAR_DEST013_WNI_DEWASA_20261207', []).
tariff_conditions('TAR_DEST013_WNA_DEWASA_20261207', []).
tariff_conditions('TAR_DEST013_WNI_ANAK_20261201', []).
tariff_conditions('TAR_DEST013_WNA_ANAK_20261201', []).
tariff_conditions('TAR_DEST013_WNI_ANAK_20261202', []).
tariff_conditions('TAR_DEST013_WNA_ANAK_20261202', []).
tariff_conditions('TAR_DEST013_WNI_ANAK_20261203', []).
tariff_conditions('TAR_DEST013_WNA_ANAK_20261203', []).
tariff_conditions('TAR_DEST013_WNI_ANAK_20261204', []).
tariff_conditions('TAR_DEST013_WNA_ANAK_20261204', []).
tariff_conditions('TAR_DEST013_WNI_ANAK_20261205', []).
tariff_conditions('TAR_DEST013_WNA_ANAK_20261205', []).
tariff_conditions('TAR_DEST013_WNI_ANAK_20261206', []).
tariff_conditions('TAR_DEST013_WNA_ANAK_20261206', []).
tariff_conditions('TAR_DEST013_WNI_ANAK_20261207', []).
tariff_conditions('TAR_DEST013_WNA_ANAK_20261207', []).
tariff_conditions('TAR_DEST003_WNI_UMUM_20261207', []).
tariff_conditions('TAR_DEST003_PELAJAR_SURABAYA_20261207', ['pelajar_asal_surabaya_atau_bersekolah_di_surabaya', 'verifikasi_petugas_loket']).
tariff_conditions('TAR_DEST003_PELAJAR_NON_SURABAYA_20261207', []).
tariff_conditions('TAR_DEST003_WNA_UMUM_20261207', []).

:- dynamic tariff_registration_note/2.
tariff_registration_note('TAR_DEST001_UMUM', 'Anak di atas 2 tahun wajib didaftarkan sendiri.').
tariff_registration_note('TAR_DEST001_UMUM_20261207', 'Anak di atas 2 tahun wajib didaftarkan sendiri.').
tariff_registration_note('TAR_DEST010_WNI_UMUM_20261201', 'Pemesanan H-1 mulai pukul 09.00 WIB; registrasi di TIC Balai Pemuda 30 menit sebelum keberangkatan. Wisatawan mengikuti tur hingga kembali ke Alun-alun Surabaya. Tiket bus tidak termasuk HTM destinasi berbayar. Rute dan durasi pada deskripsi berlaku 6–29 November 2026; sesi serta durasi Desember perlu dikonfirmasi. Jam operasional umum tidak sama dengan jadwal keberangkatan.').
tariff_registration_note('TAR_DEST010_WNA_UMUM_20261201', 'Pemesanan H-1 mulai pukul 09.00 WIB; registrasi di TIC Balai Pemuda 30 menit sebelum keberangkatan. Wisatawan mengikuti tur hingga kembali ke Alun-alun Surabaya. Tiket bus tidak termasuk HTM destinasi berbayar. Rute dan durasi pada deskripsi berlaku 6–29 November 2026; sesi serta durasi Desember perlu dikonfirmasi. Jam operasional umum tidak sama dengan jadwal keberangkatan.').
tariff_registration_note('TAR_DEST010_WNI_UMUM_20261202', 'Pemesanan H-1 mulai pukul 09.00 WIB; registrasi di TIC Balai Pemuda 30 menit sebelum keberangkatan. Wisatawan mengikuti tur hingga kembali ke Alun-alun Surabaya. Tiket bus tidak termasuk HTM destinasi berbayar. Rute dan durasi pada deskripsi berlaku 6–29 November 2026; sesi serta durasi Desember perlu dikonfirmasi. Jam operasional umum tidak sama dengan jadwal keberangkatan.').
tariff_registration_note('TAR_DEST010_WNA_UMUM_20261202', 'Pemesanan H-1 mulai pukul 09.00 WIB; registrasi di TIC Balai Pemuda 30 menit sebelum keberangkatan. Wisatawan mengikuti tur hingga kembali ke Alun-alun Surabaya. Tiket bus tidak termasuk HTM destinasi berbayar. Rute dan durasi pada deskripsi berlaku 6–29 November 2026; sesi serta durasi Desember perlu dikonfirmasi. Jam operasional umum tidak sama dengan jadwal keberangkatan.').
tariff_registration_note('TAR_DEST010_WNI_UMUM_20261203', 'Pemesanan H-1 mulai pukul 09.00 WIB; registrasi di TIC Balai Pemuda 30 menit sebelum keberangkatan. Wisatawan mengikuti tur hingga kembali ke Alun-alun Surabaya. Tiket bus tidak termasuk HTM destinasi berbayar. Rute dan durasi pada deskripsi berlaku 6–29 November 2026; sesi serta durasi Desember perlu dikonfirmasi. Jam operasional umum tidak sama dengan jadwal keberangkatan.').
tariff_registration_note('TAR_DEST010_WNA_UMUM_20261203', 'Pemesanan H-1 mulai pukul 09.00 WIB; registrasi di TIC Balai Pemuda 30 menit sebelum keberangkatan. Wisatawan mengikuti tur hingga kembali ke Alun-alun Surabaya. Tiket bus tidak termasuk HTM destinasi berbayar. Rute dan durasi pada deskripsi berlaku 6–29 November 2026; sesi serta durasi Desember perlu dikonfirmasi. Jam operasional umum tidak sama dengan jadwal keberangkatan.').
tariff_registration_note('TAR_DEST010_WNI_UMUM_20261204', 'Pemesanan H-1 mulai pukul 09.00 WIB; registrasi di TIC Balai Pemuda 30 menit sebelum keberangkatan. Wisatawan mengikuti tur hingga kembali ke Alun-alun Surabaya. Tiket bus tidak termasuk HTM destinasi berbayar. Rute dan durasi pada deskripsi berlaku 6–29 November 2026; sesi serta durasi Desember perlu dikonfirmasi. Jam operasional umum tidak sama dengan jadwal keberangkatan.').
tariff_registration_note('TAR_DEST010_WNA_UMUM_20261204', 'Pemesanan H-1 mulai pukul 09.00 WIB; registrasi di TIC Balai Pemuda 30 menit sebelum keberangkatan. Wisatawan mengikuti tur hingga kembali ke Alun-alun Surabaya. Tiket bus tidak termasuk HTM destinasi berbayar. Rute dan durasi pada deskripsi berlaku 6–29 November 2026; sesi serta durasi Desember perlu dikonfirmasi. Jam operasional umum tidak sama dengan jadwal keberangkatan.').
tariff_registration_note('TAR_DEST010_WNI_UMUM_20261205', 'Pemesanan H-1 mulai pukul 09.00 WIB; registrasi di TIC Balai Pemuda 30 menit sebelum keberangkatan. Wisatawan mengikuti tur hingga kembali ke Alun-alun Surabaya. Tiket bus tidak termasuk HTM destinasi berbayar. Rute dan durasi pada deskripsi berlaku 6–29 November 2026; sesi serta durasi Desember perlu dikonfirmasi. Jam operasional umum tidak sama dengan jadwal keberangkatan.').
tariff_registration_note('TAR_DEST010_WNA_UMUM_20261205', 'Pemesanan H-1 mulai pukul 09.00 WIB; registrasi di TIC Balai Pemuda 30 menit sebelum keberangkatan. Wisatawan mengikuti tur hingga kembali ke Alun-alun Surabaya. Tiket bus tidak termasuk HTM destinasi berbayar. Rute dan durasi pada deskripsi berlaku 6–29 November 2026; sesi serta durasi Desember perlu dikonfirmasi. Jam operasional umum tidak sama dengan jadwal keberangkatan.').
tariff_registration_note('TAR_DEST010_WNI_UMUM_20261206', 'Pemesanan H-1 mulai pukul 09.00 WIB; registrasi di TIC Balai Pemuda 30 menit sebelum keberangkatan. Wisatawan mengikuti tur hingga kembali ke Alun-alun Surabaya. Tiket bus tidak termasuk HTM destinasi berbayar. Rute dan durasi pada deskripsi berlaku 6–29 November 2026; sesi serta durasi Desember perlu dikonfirmasi. Jam operasional umum tidak sama dengan jadwal keberangkatan.').
tariff_registration_note('TAR_DEST010_WNA_UMUM_20261206', 'Pemesanan H-1 mulai pukul 09.00 WIB; registrasi di TIC Balai Pemuda 30 menit sebelum keberangkatan. Wisatawan mengikuti tur hingga kembali ke Alun-alun Surabaya. Tiket bus tidak termasuk HTM destinasi berbayar. Rute dan durasi pada deskripsi berlaku 6–29 November 2026; sesi serta durasi Desember perlu dikonfirmasi. Jam operasional umum tidak sama dengan jadwal keberangkatan.').
tariff_registration_note('TAR_DEST010_WNI_UMUM_20261207', 'Pemesanan H-1 mulai pukul 09.00 WIB; registrasi di TIC Balai Pemuda 30 menit sebelum keberangkatan. Wisatawan mengikuti tur hingga kembali ke Alun-alun Surabaya. Tiket bus tidak termasuk HTM destinasi berbayar. Rute dan durasi pada deskripsi berlaku 6–29 November 2026; sesi serta durasi Desember perlu dikonfirmasi. Jam operasional umum tidak sama dengan jadwal keberangkatan.').
tariff_registration_note('TAR_DEST010_WNA_UMUM_20261207', 'Pemesanan H-1 mulai pukul 09.00 WIB; registrasi di TIC Balai Pemuda 30 menit sebelum keberangkatan. Wisatawan mengikuti tur hingga kembali ke Alun-alun Surabaya. Tiket bus tidak termasuk HTM destinasi berbayar. Rute dan durasi pada deskripsi berlaku 6–29 November 2026; sesi serta durasi Desember perlu dikonfirmasi. Jam operasional umum tidak sama dengan jadwal keberangkatan.').
tariff_registration_note('TAR_DEST011_WNI_UMUM_20261201', 'Penjualan pada hari kunjungan: pukul 07.50, 12.50, dan 17.50 untuk layanan pagi, siang, dan malam; keberangkatan mengikuti sesi tiket. Titik awal dan kembali di Taman Prestasi. Operasi bergantung debit air dan cuaca; sesi tanggal kunjungan serta durasi satu putaran perlu dikonfirmasi. Rentang layanan bukan lama satu perjalanan.').
tariff_registration_note('TAR_DEST011_WNA_UMUM_20261201', 'Penjualan pada hari kunjungan: pukul 07.50, 12.50, dan 17.50 untuk layanan pagi, siang, dan malam; keberangkatan mengikuti sesi tiket. Titik awal dan kembali di Taman Prestasi. Operasi bergantung debit air dan cuaca; sesi tanggal kunjungan serta durasi satu putaran perlu dikonfirmasi. Rentang layanan bukan lama satu perjalanan.').
tariff_registration_note('TAR_DEST011_WNI_UMUM_20261202', 'Penjualan pada hari kunjungan: pukul 07.50, 12.50, dan 17.50 untuk layanan pagi, siang, dan malam; keberangkatan mengikuti sesi tiket. Titik awal dan kembali di Taman Prestasi. Operasi bergantung debit air dan cuaca; sesi tanggal kunjungan serta durasi satu putaran perlu dikonfirmasi. Rentang layanan bukan lama satu perjalanan.').
tariff_registration_note('TAR_DEST011_WNA_UMUM_20261202', 'Penjualan pada hari kunjungan: pukul 07.50, 12.50, dan 17.50 untuk layanan pagi, siang, dan malam; keberangkatan mengikuti sesi tiket. Titik awal dan kembali di Taman Prestasi. Operasi bergantung debit air dan cuaca; sesi tanggal kunjungan serta durasi satu putaran perlu dikonfirmasi. Rentang layanan bukan lama satu perjalanan.').
tariff_registration_note('TAR_DEST011_WNI_UMUM_20261203', 'Penjualan pada hari kunjungan: pukul 07.50, 12.50, dan 17.50 untuk layanan pagi, siang, dan malam; keberangkatan mengikuti sesi tiket. Titik awal dan kembali di Taman Prestasi. Operasi bergantung debit air dan cuaca; sesi tanggal kunjungan serta durasi satu putaran perlu dikonfirmasi. Rentang layanan bukan lama satu perjalanan.').
tariff_registration_note('TAR_DEST011_WNA_UMUM_20261203', 'Penjualan pada hari kunjungan: pukul 07.50, 12.50, dan 17.50 untuk layanan pagi, siang, dan malam; keberangkatan mengikuti sesi tiket. Titik awal dan kembali di Taman Prestasi. Operasi bergantung debit air dan cuaca; sesi tanggal kunjungan serta durasi satu putaran perlu dikonfirmasi. Rentang layanan bukan lama satu perjalanan.').
tariff_registration_note('TAR_DEST011_WNI_UMUM_20261204', 'Penjualan pada hari kunjungan: pukul 07.50, 12.50, dan 17.50 untuk layanan pagi, siang, dan malam; keberangkatan mengikuti sesi tiket. Titik awal dan kembali di Taman Prestasi. Operasi bergantung debit air dan cuaca; sesi tanggal kunjungan serta durasi satu putaran perlu dikonfirmasi. Rentang layanan bukan lama satu perjalanan.').
tariff_registration_note('TAR_DEST011_WNA_UMUM_20261204', 'Penjualan pada hari kunjungan: pukul 07.50, 12.50, dan 17.50 untuk layanan pagi, siang, dan malam; keberangkatan mengikuti sesi tiket. Titik awal dan kembali di Taman Prestasi. Operasi bergantung debit air dan cuaca; sesi tanggal kunjungan serta durasi satu putaran perlu dikonfirmasi. Rentang layanan bukan lama satu perjalanan.').
tariff_registration_note('TAR_DEST011_WNI_UMUM_20261205', 'Penjualan pada hari kunjungan: pukul 07.50, 12.50, dan 17.50 untuk layanan pagi, siang, dan malam; keberangkatan mengikuti sesi tiket. Titik awal dan kembali di Taman Prestasi. Operasi bergantung debit air dan cuaca; sesi tanggal kunjungan serta durasi satu putaran perlu dikonfirmasi. Rentang layanan bukan lama satu perjalanan.').
tariff_registration_note('TAR_DEST011_WNA_UMUM_20261205', 'Penjualan pada hari kunjungan: pukul 07.50, 12.50, dan 17.50 untuk layanan pagi, siang, dan malam; keberangkatan mengikuti sesi tiket. Titik awal dan kembali di Taman Prestasi. Operasi bergantung debit air dan cuaca; sesi tanggal kunjungan serta durasi satu putaran perlu dikonfirmasi. Rentang layanan bukan lama satu perjalanan.').
tariff_registration_note('TAR_DEST011_WNI_UMUM_20261206', 'Penjualan pada hari kunjungan: pukul 07.50, 12.50, dan 17.50 untuk layanan pagi, siang, dan malam; keberangkatan mengikuti sesi tiket. Titik awal dan kembali di Taman Prestasi. Operasi bergantung debit air dan cuaca; sesi tanggal kunjungan serta durasi satu putaran perlu dikonfirmasi. Rentang layanan bukan lama satu perjalanan.').
tariff_registration_note('TAR_DEST011_WNA_UMUM_20261206', 'Penjualan pada hari kunjungan: pukul 07.50, 12.50, dan 17.50 untuk layanan pagi, siang, dan malam; keberangkatan mengikuti sesi tiket. Titik awal dan kembali di Taman Prestasi. Operasi bergantung debit air dan cuaca; sesi tanggal kunjungan serta durasi satu putaran perlu dikonfirmasi. Rentang layanan bukan lama satu perjalanan.').
tariff_registration_note('TAR_DEST011_WNI_UMUM_20261207', 'Penjualan pada hari kunjungan: pukul 07.50, 12.50, dan 17.50 untuk layanan pagi, siang, dan malam; keberangkatan mengikuti sesi tiket. Titik awal dan kembali di Taman Prestasi. Operasi bergantung debit air dan cuaca; sesi tanggal kunjungan serta durasi satu putaran perlu dikonfirmasi. Rentang layanan bukan lama satu perjalanan.').
tariff_registration_note('TAR_DEST011_WNA_UMUM_20261207', 'Penjualan pada hari kunjungan: pukul 07.50, 12.50, dan 17.50 untuk layanan pagi, siang, dan malam; keberangkatan mengikuti sesi tiket. Titik awal dan kembali di Taman Prestasi. Operasi bergantung debit air dan cuaca; sesi tanggal kunjungan serta durasi satu putaran perlu dikonfirmasi. Rentang layanan bukan lama satu perjalanan.').

:- dynamic travel_time/6.
travel_time('TT_OSRM_mobil_LOC001_LOC002', 'LOC001', 'LOC002', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC001_LOC003', 'LOC001', 'LOC003', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC001_LOC004', 'LOC001', 'LOC004', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC001_LOC005', 'LOC001', 'LOC005', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC001_LOC006', 'LOC001', 'LOC006', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC001_LOC007', 'LOC001', 'LOC007', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC001_LOC008', 'LOC001', 'LOC008', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC001_LOC009', 'LOC001', 'LOC009', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC001_LOC010', 'LOC001', 'LOC010', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC001_LOC011', 'LOC001', 'LOC011', 'mobil', 'estimated', 1).
travel_time('TT_OSRM_mobil_LOC001_LOC012', 'LOC001', 'LOC012', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC001_LOC013', 'LOC001', 'LOC013', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC001_LOC014', 'LOC001', 'LOC014', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC002_LOC001', 'LOC002', 'LOC001', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC002_LOC003', 'LOC002', 'LOC003', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC002_LOC004', 'LOC002', 'LOC004', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC002_LOC005', 'LOC002', 'LOC005', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC002_LOC006', 'LOC002', 'LOC006', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC002_LOC007', 'LOC002', 'LOC007', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC002_LOC008', 'LOC002', 'LOC008', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC002_LOC009', 'LOC002', 'LOC009', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC002_LOC010', 'LOC002', 'LOC010', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC002_LOC011', 'LOC002', 'LOC011', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC002_LOC012', 'LOC002', 'LOC012', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC002_LOC013', 'LOC002', 'LOC013', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC002_LOC014', 'LOC002', 'LOC014', 'mobil', 'estimated', 14).
travel_time('TT_OSRM_mobil_LOC003_LOC001', 'LOC003', 'LOC001', 'mobil', 'estimated', 1).
travel_time('TT_OSRM_mobil_LOC003_LOC002', 'LOC003', 'LOC002', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC003_LOC004', 'LOC003', 'LOC004', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC003_LOC005', 'LOC003', 'LOC005', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC003_LOC006', 'LOC003', 'LOC006', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC003_LOC007', 'LOC003', 'LOC007', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC003_LOC008', 'LOC003', 'LOC008', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC003_LOC009', 'LOC003', 'LOC009', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC003_LOC010', 'LOC003', 'LOC010', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC003_LOC011', 'LOC003', 'LOC011', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC003_LOC012', 'LOC003', 'LOC012', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC003_LOC013', 'LOC003', 'LOC013', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC003_LOC014', 'LOC003', 'LOC014', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC004_LOC001', 'LOC004', 'LOC001', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC004_LOC002', 'LOC004', 'LOC002', 'mobil', 'estimated', 1).
travel_time('TT_OSRM_mobil_LOC004_LOC003', 'LOC004', 'LOC003', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC004_LOC005', 'LOC004', 'LOC005', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC004_LOC006', 'LOC004', 'LOC006', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC004_LOC007', 'LOC004', 'LOC007', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC004_LOC008', 'LOC004', 'LOC008', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC004_LOC009', 'LOC004', 'LOC009', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC004_LOC010', 'LOC004', 'LOC010', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC004_LOC011', 'LOC004', 'LOC011', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC004_LOC012', 'LOC004', 'LOC012', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC004_LOC013', 'LOC004', 'LOC013', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC004_LOC014', 'LOC004', 'LOC014', 'mobil', 'estimated', 13).
travel_time('TT_OSRM_mobil_LOC005_LOC001', 'LOC005', 'LOC001', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC005_LOC002', 'LOC005', 'LOC002', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC005_LOC003', 'LOC005', 'LOC003', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC005_LOC004', 'LOC005', 'LOC004', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC005_LOC006', 'LOC005', 'LOC006', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC005_LOC007', 'LOC005', 'LOC007', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC005_LOC008', 'LOC005', 'LOC008', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC005_LOC009', 'LOC005', 'LOC009', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC005_LOC010', 'LOC005', 'LOC010', 'mobil', 'estimated', 14).
travel_time('TT_OSRM_mobil_LOC005_LOC011', 'LOC005', 'LOC011', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC005_LOC012', 'LOC005', 'LOC012', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC005_LOC013', 'LOC005', 'LOC013', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC005_LOC014', 'LOC005', 'LOC014', 'mobil', 'estimated', 20).
travel_time('TT_OSRM_mobil_LOC006_LOC001', 'LOC006', 'LOC001', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC006_LOC002', 'LOC006', 'LOC002', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC006_LOC003', 'LOC006', 'LOC003', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC006_LOC004', 'LOC006', 'LOC004', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC006_LOC005', 'LOC006', 'LOC005', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC006_LOC007', 'LOC006', 'LOC007', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC006_LOC008', 'LOC006', 'LOC008', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC006_LOC009', 'LOC006', 'LOC009', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC006_LOC010', 'LOC006', 'LOC010', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC006_LOC011', 'LOC006', 'LOC011', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC006_LOC012', 'LOC006', 'LOC012', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC006_LOC013', 'LOC006', 'LOC013', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC006_LOC014', 'LOC006', 'LOC014', 'mobil', 'estimated', 14).
travel_time('TT_OSRM_mobil_LOC007_LOC001', 'LOC007', 'LOC001', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC007_LOC002', 'LOC007', 'LOC002', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC007_LOC003', 'LOC007', 'LOC003', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC007_LOC004', 'LOC007', 'LOC004', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC007_LOC005', 'LOC007', 'LOC005', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC007_LOC006', 'LOC007', 'LOC006', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC007_LOC008', 'LOC007', 'LOC008', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC007_LOC009', 'LOC007', 'LOC009', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC007_LOC010', 'LOC007', 'LOC010', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC007_LOC011', 'LOC007', 'LOC011', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC007_LOC012', 'LOC007', 'LOC012', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC007_LOC013', 'LOC007', 'LOC013', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC007_LOC014', 'LOC007', 'LOC014', 'mobil', 'estimated', 13).
travel_time('TT_OSRM_mobil_LOC008_LOC001', 'LOC008', 'LOC001', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC008_LOC002', 'LOC008', 'LOC002', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC008_LOC003', 'LOC008', 'LOC003', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC008_LOC004', 'LOC008', 'LOC004', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC008_LOC005', 'LOC008', 'LOC005', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC008_LOC006', 'LOC008', 'LOC006', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC008_LOC007', 'LOC008', 'LOC007', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC008_LOC009', 'LOC008', 'LOC009', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC008_LOC010', 'LOC008', 'LOC010', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC008_LOC011', 'LOC008', 'LOC011', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC008_LOC012', 'LOC008', 'LOC012', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC008_LOC013', 'LOC008', 'LOC013', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC008_LOC014', 'LOC008', 'LOC014', 'mobil', 'estimated', 13).
travel_time('TT_OSRM_mobil_LOC009_LOC001', 'LOC009', 'LOC001', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC009_LOC002', 'LOC009', 'LOC002', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC009_LOC003', 'LOC009', 'LOC003', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC009_LOC004', 'LOC009', 'LOC004', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC009_LOC005', 'LOC009', 'LOC005', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC009_LOC006', 'LOC009', 'LOC006', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC009_LOC007', 'LOC009', 'LOC007', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC009_LOC008', 'LOC009', 'LOC008', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC009_LOC010', 'LOC009', 'LOC010', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC009_LOC011', 'LOC009', 'LOC011', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC009_LOC012', 'LOC009', 'LOC012', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC009_LOC013', 'LOC009', 'LOC013', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC009_LOC014', 'LOC009', 'LOC014', 'mobil', 'estimated', 13).
travel_time('TT_OSRM_mobil_LOC010_LOC001', 'LOC010', 'LOC001', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC010_LOC002', 'LOC010', 'LOC002', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC010_LOC003', 'LOC010', 'LOC003', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC010_LOC004', 'LOC010', 'LOC004', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC010_LOC005', 'LOC010', 'LOC005', 'mobil', 'estimated', 14).
travel_time('TT_OSRM_mobil_LOC010_LOC006', 'LOC010', 'LOC006', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC010_LOC007', 'LOC010', 'LOC007', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC010_LOC008', 'LOC010', 'LOC008', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC010_LOC009', 'LOC010', 'LOC009', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC010_LOC011', 'LOC010', 'LOC011', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC010_LOC012', 'LOC010', 'LOC012', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC010_LOC013', 'LOC010', 'LOC013', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC010_LOC014', 'LOC010', 'LOC014', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC011_LOC001', 'LOC011', 'LOC001', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC011_LOC002', 'LOC011', 'LOC002', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC011_LOC003', 'LOC011', 'LOC003', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC011_LOC004', 'LOC011', 'LOC004', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC011_LOC005', 'LOC011', 'LOC005', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC011_LOC006', 'LOC011', 'LOC006', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC011_LOC007', 'LOC011', 'LOC007', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC011_LOC008', 'LOC011', 'LOC008', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC011_LOC009', 'LOC011', 'LOC009', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC011_LOC010', 'LOC011', 'LOC010', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC011_LOC012', 'LOC011', 'LOC012', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC011_LOC013', 'LOC011', 'LOC013', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC011_LOC014', 'LOC011', 'LOC014', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC012_LOC001', 'LOC012', 'LOC001', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC012_LOC002', 'LOC012', 'LOC002', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC012_LOC003', 'LOC012', 'LOC003', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC012_LOC004', 'LOC012', 'LOC004', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC012_LOC005', 'LOC012', 'LOC005', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC012_LOC006', 'LOC012', 'LOC006', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC012_LOC007', 'LOC012', 'LOC007', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC012_LOC008', 'LOC012', 'LOC008', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC012_LOC009', 'LOC012', 'LOC009', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC012_LOC010', 'LOC012', 'LOC010', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC012_LOC011', 'LOC012', 'LOC011', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC012_LOC013', 'LOC012', 'LOC013', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC012_LOC014', 'LOC012', 'LOC014', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC013_LOC001', 'LOC013', 'LOC001', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC013_LOC002', 'LOC013', 'LOC002', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC013_LOC003', 'LOC013', 'LOC003', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC013_LOC004', 'LOC013', 'LOC004', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC013_LOC005', 'LOC013', 'LOC005', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC013_LOC006', 'LOC013', 'LOC006', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC013_LOC007', 'LOC013', 'LOC007', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC013_LOC008', 'LOC013', 'LOC008', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC013_LOC009', 'LOC013', 'LOC009', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC013_LOC010', 'LOC013', 'LOC010', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC013_LOC011', 'LOC013', 'LOC011', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC013_LOC012', 'LOC013', 'LOC012', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC013_LOC014', 'LOC013', 'LOC014', 'mobil', 'estimated', 13).
travel_time('TT_OSRM_mobil_LOC014_LOC001', 'LOC014', 'LOC001', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC014_LOC002', 'LOC014', 'LOC002', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC014_LOC003', 'LOC014', 'LOC003', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC014_LOC004', 'LOC014', 'LOC004', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC014_LOC005', 'LOC014', 'LOC005', 'mobil', 'estimated', 19).
travel_time('TT_OSRM_mobil_LOC014_LOC006', 'LOC014', 'LOC006', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC014_LOC007', 'LOC014', 'LOC007', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC014_LOC008', 'LOC014', 'LOC008', 'mobil', 'estimated', 13).
travel_time('TT_OSRM_mobil_LOC014_LOC009', 'LOC014', 'LOC009', 'mobil', 'estimated', 13).
travel_time('TT_OSRM_mobil_LOC014_LOC010', 'LOC014', 'LOC010', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC014_LOC011', 'LOC014', 'LOC011', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC014_LOC012', 'LOC014', 'LOC012', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC014_LOC013', 'LOC014', 'LOC013', 'mobil', 'estimated', 12).

:- dynamic fact_source/2.
fact_source('LOC001', 'SRC009').
fact_source('LOC002', 'SRC002').
fact_source('LOC003', 'SRC002').
fact_source('LOC004', 'SRC002').
fact_source('LOC005', 'SRC_PORTAL_SIS_KENJERAN_20261201').
fact_source('LOC006', 'SRC_PORTAL_OSM_20261201').
fact_source('LOC007', 'SRC_PORTAL_OSM_20261201').
fact_source('LOC008', 'SRC_PORTAL_SIS_HOS_20261201').
fact_source('LOC009', 'SRC_PORTAL_OSM_20261201').
fact_source('LOC010', 'SRC_PORTAL_OSM_20261201').
fact_source('LOC011', 'SRC_PORTAL_OSM_20261201').
fact_source('LOC012', 'SRC_PORTAL_OSM_20261201').
fact_source('LOC013', 'SRC_PORTAL_OSM_20261201').
fact_source('LOC014', 'SRC_MAPS_JAMBOREE_20261201').
fact_source('LOC014', 'SRC_PORTAL_DETAIL_pXvWxNEm').
fact_source('LOC014', 'SRC_PORTAL_DETAIL_q240eO15').
fact_source('DEST001', 'SRC001').
fact_source('DEST001', 'SRC007').
fact_source('DEST001', 'SRC008').
fact_source('DEST001', 'SRC011').
fact_source('DEST001', 'SRC_PORTAL_DETAIL_oDOPbN7g').
fact_source('DEST002', 'SRC004').
fact_source('DEST002', 'SRC007').
fact_source('DEST002', 'SRC008').
fact_source('DEST002', 'SRC012').
fact_source('DEST002', 'SRC_PORTAL_DETAIL_354e7v6l').
fact_source('DEST003', 'SRC003').
fact_source('DEST003', 'SRC013').
fact_source('DEST003', 'SRC_PORTAL_DETAIL_9yOkPv8Z').
fact_source('DEST004', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
fact_source('DEST005', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('DEST006', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('DEST007', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('DEST007', 'SRC_PORTAL_SIS_HOS_20261201').
fact_source('DEST008', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('DEST009', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('DEST009', 'SRC_PORTAL_OSM_20261201').
fact_source('DEST010', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
fact_source('DEST011', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
fact_source('DEST012', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('DEST013', 'SRC_PORTAL_DETAIL_pXvWxNEm').
fact_source('DEST013', 'SRC_PORTAL_DETAIL_q240eO15').
fact_source('SCH_DEST001_20261201', 'SRC014_20261201').
fact_source('SCH_DEST001_20261202', 'SRC014_20261202').
fact_source('SCH_DEST001_20261203', 'SRC014_20261203').
fact_source('SCH_DEST001_20261204', 'SRC014_20261204').
fact_source('SCH_DEST001_20261205', 'SRC014_20261205').
fact_source('SCH_DEST001_20261206', 'SRC014_20261206').
fact_source('SCH_DEST001_20261207', 'SRC014_20261207').
fact_source('SCH_DEST002_20261201', 'SRC015_20261201').
fact_source('SCH_DEST002_20261202', 'SRC015_20261202').
fact_source('SCH_DEST002_20261203', 'SRC015_20261203').
fact_source('SCH_DEST002_20261204', 'SRC015_20261204').
fact_source('SCH_DEST002_20261205', 'SRC015_20261205').
fact_source('SCH_DEST002_20261206', 'SRC015_20261206').
fact_source('SCH_DEST002_20261207', 'SRC015_20261207').
fact_source('SCH_DEST003_20261201', 'SRC016_20261201').
fact_source('SCH_DEST003_20261202', 'SRC016_20261202').
fact_source('SCH_DEST003_20261203', 'SRC016_20261203').
fact_source('SCH_DEST003_20261204', 'SRC016_20261204').
fact_source('SCH_DEST003_20261205', 'SRC016_20261205').
fact_source('SCH_DEST003_20261206', 'SRC016_20261206').
fact_source('SCH_DEST003_20261207', 'SRC016_20261207').
fact_source('SCH_DEST004_20261201', 'SRC_PORTAL_API_0L4ZJ4lM_20261201').
fact_source('SCH_DEST004_20261202', 'SRC_PORTAL_API_0L4ZJ4lM_20261202').
fact_source('SCH_DEST004_20261203', 'SRC_PORTAL_API_0L4ZJ4lM_20261203').
fact_source('SCH_DEST004_20261204', 'SRC_PORTAL_API_0L4ZJ4lM_20261204').
fact_source('SCH_DEST004_20261205', 'SRC_PORTAL_API_0L4ZJ4lM_20261205').
fact_source('SCH_DEST004_20261206', 'SRC_PORTAL_API_0L4ZJ4lM_20261206').
fact_source('SCH_DEST004_20261207', 'SRC_PORTAL_API_0L4ZJ4lM_20261207').
fact_source('SCH_DEST005_20261201', 'SRC_PORTAL_API_k0NoQOQB_20261201').
fact_source('SCH_DEST005_20261202', 'SRC_PORTAL_API_k0NoQOQB_20261202').
fact_source('SCH_DEST005_20261203', 'SRC_PORTAL_API_k0NoQOQB_20261203').
fact_source('SCH_DEST005_20261204', 'SRC_PORTAL_API_k0NoQOQB_20261204').
fact_source('SCH_DEST005_20261205', 'SRC_PORTAL_API_k0NoQOQB_20261205').
fact_source('SCH_DEST005_20261206', 'SRC_PORTAL_API_k0NoQOQB_20261206').
fact_source('SCH_DEST005_20261207', 'SRC_PORTAL_API_k0NoQOQB_20261207').
fact_source('SCH_DEST006_20261201', 'SRC_PORTAL_API_RWv5k4ED_20261201').
fact_source('SCH_DEST006_20261202', 'SRC_PORTAL_API_RWv5k4ED_20261202').
fact_source('SCH_DEST006_20261203', 'SRC_PORTAL_API_RWv5k4ED_20261203').
fact_source('SCH_DEST006_20261204', 'SRC_PORTAL_API_RWv5k4ED_20261204').
fact_source('SCH_DEST006_20261205', 'SRC_PORTAL_API_RWv5k4ED_20261205').
fact_source('SCH_DEST006_20261206', 'SRC_PORTAL_API_RWv5k4ED_20261206').
fact_source('SCH_DEST006_20261207', 'SRC_PORTAL_API_RWv5k4ED_20261207').
fact_source('SCH_DEST007_20261201', 'SRC_PORTAL_API_Ykv7dNZ6_20261201').
fact_source('SCH_DEST007_20261202', 'SRC_PORTAL_API_Ykv7dNZ6_20261202').
fact_source('SCH_DEST007_20261203', 'SRC_PORTAL_API_Ykv7dNZ6_20261203').
fact_source('SCH_DEST007_20261204', 'SRC_PORTAL_API_Ykv7dNZ6_20261204').
fact_source('SCH_DEST007_20261205', 'SRC_PORTAL_API_Ykv7dNZ6_20261205').
fact_source('SCH_DEST007_20261206', 'SRC_PORTAL_API_Ykv7dNZ6_20261206').
fact_source('SCH_DEST007_20261207', 'SRC_PORTAL_API_Ykv7dNZ6_20261207').
fact_source('SCH_DEST008_20261201', 'SRC_PORTAL_API_zV4xJv8y_20261201').
fact_source('SCH_DEST008_20261202', 'SRC_PORTAL_API_zV4xJv8y_20261202').
fact_source('SCH_DEST008_20261203', 'SRC_PORTAL_API_zV4xJv8y_20261203').
fact_source('SCH_DEST008_20261204', 'SRC_PORTAL_API_zV4xJv8y_20261204').
fact_source('SCH_DEST008_20261205', 'SRC_PORTAL_API_zV4xJv8y_20261205').
fact_source('SCH_DEST008_20261206', 'SRC_PORTAL_API_zV4xJv8y_20261206').
fact_source('SCH_DEST008_20261207', 'SRC_PORTAL_API_zV4xJv8y_20261207').
fact_source('SCH_DEST009_20261201', 'SRC_PORTAL_API_rn4dGN87_20261201').
fact_source('SCH_DEST009_20261202', 'SRC_PORTAL_API_rn4dGN87_20261202').
fact_source('SCH_DEST009_20261203', 'SRC_PORTAL_API_rn4dGN87_20261203').
fact_source('SCH_DEST009_20261204', 'SRC_PORTAL_API_rn4dGN87_20261204').
fact_source('SCH_DEST009_20261205', 'SRC_PORTAL_API_rn4dGN87_20261205').
fact_source('SCH_DEST009_20261206', 'SRC_PORTAL_API_rn4dGN87_20261206').
fact_source('SCH_DEST009_20261207', 'SRC_PORTAL_API_rn4dGN87_20261207').
fact_source('SCH_DEST010_20261201', 'SRC_PORTAL_API_yZNJ2Nal_20261201').
fact_source('SCH_DEST010_20261202', 'SRC_PORTAL_API_yZNJ2Nal_20261202').
fact_source('SCH_DEST010_20261203', 'SRC_PORTAL_API_yZNJ2Nal_20261203').
fact_source('SCH_DEST010_20261204', 'SRC_PORTAL_API_yZNJ2Nal_20261204').
fact_source('SCH_DEST010_20261205', 'SRC_PORTAL_API_yZNJ2Nal_20261205').
fact_source('SCH_DEST010_20261206', 'SRC_PORTAL_API_yZNJ2Nal_20261206').
fact_source('SCH_DEST010_20261207', 'SRC_PORTAL_API_yZNJ2Nal_20261207').
fact_source('SCH_DEST011_20261201', 'SRC_PORTAL_API_n9OVm4KJ_20261201').
fact_source('SCH_DEST011_20261202', 'SRC_PORTAL_API_n9OVm4KJ_20261202').
fact_source('SCH_DEST011_20261203', 'SRC_PORTAL_API_n9OVm4KJ_20261203').
fact_source('SCH_DEST011_20261204', 'SRC_PORTAL_API_n9OVm4KJ_20261204').
fact_source('SCH_DEST011_20261205', 'SRC_PORTAL_API_n9OVm4KJ_20261205').
fact_source('SCH_DEST011_20261206', 'SRC_PORTAL_API_n9OVm4KJ_20261206').
fact_source('SCH_DEST011_20261207', 'SRC_PORTAL_API_n9OVm4KJ_20261207').
fact_source('SCH_DEST012_20261201', 'SRC_PORTAL_API_0gv2ZvxQ_20261201').
fact_source('SCH_DEST012_20261202', 'SRC_PORTAL_API_0gv2ZvxQ_20261202').
fact_source('SCH_DEST012_20261203', 'SRC_PORTAL_API_0gv2ZvxQ_20261203').
fact_source('SCH_DEST012_20261204', 'SRC_PORTAL_API_0gv2ZvxQ_20261204').
fact_source('SCH_DEST012_20261205', 'SRC_PORTAL_API_0gv2ZvxQ_20261205').
fact_source('SCH_DEST012_20261206', 'SRC_PORTAL_API_0gv2ZvxQ_20261206').
fact_source('SCH_DEST012_20261207', 'SRC_PORTAL_API_0gv2ZvxQ_20261207').
fact_source('SCH_DEST013_20261201', 'SRC_PORTAL_API_pXvWxNEm_20261201').
fact_source('SCH_DEST013_20261201', 'SRC_PORTAL_API_q240eO15_20261201').
fact_source('SCH_DEST013_20261202', 'SRC_PORTAL_API_pXvWxNEm_20261202').
fact_source('SCH_DEST013_20261202', 'SRC_PORTAL_API_q240eO15_20261202').
fact_source('SCH_DEST013_20261203', 'SRC_PORTAL_API_pXvWxNEm_20261203').
fact_source('SCH_DEST013_20261203', 'SRC_PORTAL_API_q240eO15_20261203').
fact_source('SCH_DEST013_20261204', 'SRC_PORTAL_API_pXvWxNEm_20261204').
fact_source('SCH_DEST013_20261204', 'SRC_PORTAL_API_q240eO15_20261204').
fact_source('SCH_DEST013_20261205', 'SRC_PORTAL_API_pXvWxNEm_20261205').
fact_source('SCH_DEST013_20261205', 'SRC_PORTAL_API_q240eO15_20261205').
fact_source('SCH_DEST013_20261206', 'SRC_PORTAL_API_pXvWxNEm_20261206').
fact_source('SCH_DEST013_20261206', 'SRC_PORTAL_API_q240eO15_20261206').
fact_source('SCH_DEST013_20261207', 'SRC_PORTAL_API_pXvWxNEm_20261207').
fact_source('SCH_DEST013_20261207', 'SRC_PORTAL_API_q240eO15_20261207').
fact_source('TAR_DEST001_UMUM', 'SRC010').
fact_source('TAR_DEST001_UMUM', 'SRC011').
fact_source('TAR_DEST002_UMUM', 'SRC010').
fact_source('TAR_DEST002_UMUM', 'SRC012').
fact_source('TAR_DEST002_PELAJAR_SURABAYA', 'SRC010').
fact_source('TAR_DEST002_PELAJAR_SURABAYA', 'SRC012').
fact_source('TAR_DEST003_WNI_UMUM', 'SRC016_20261201').
fact_source('TAR_DEST003_WNI_UMUM', 'SRC016_20261202').
fact_source('TAR_DEST003_WNI_UMUM', 'SRC016_20261203').
fact_source('TAR_DEST003_WNI_UMUM', 'SRC016_20261204').
fact_source('TAR_DEST003_WNI_UMUM', 'SRC016_20261205').
fact_source('TAR_DEST003_WNI_UMUM', 'SRC016_20261206').
fact_source('TAR_DEST003_WNI_UMUM', 'SRC013').
fact_source('TAR_DEST003_PELAJAR_SURABAYA', 'SRC016_20261201').
fact_source('TAR_DEST003_PELAJAR_SURABAYA', 'SRC016_20261202').
fact_source('TAR_DEST003_PELAJAR_SURABAYA', 'SRC016_20261203').
fact_source('TAR_DEST003_PELAJAR_SURABAYA', 'SRC016_20261204').
fact_source('TAR_DEST003_PELAJAR_SURABAYA', 'SRC016_20261205').
fact_source('TAR_DEST003_PELAJAR_SURABAYA', 'SRC016_20261206').
fact_source('TAR_DEST003_PELAJAR_SURABAYA', 'SRC013').
fact_source('TAR_DEST003_PELAJAR_NON_SURABAYA', 'SRC016_20261201').
fact_source('TAR_DEST003_PELAJAR_NON_SURABAYA', 'SRC016_20261202').
fact_source('TAR_DEST003_PELAJAR_NON_SURABAYA', 'SRC016_20261203').
fact_source('TAR_DEST003_PELAJAR_NON_SURABAYA', 'SRC016_20261204').
fact_source('TAR_DEST003_PELAJAR_NON_SURABAYA', 'SRC016_20261205').
fact_source('TAR_DEST003_PELAJAR_NON_SURABAYA', 'SRC016_20261206').
fact_source('TAR_DEST003_PELAJAR_NON_SURABAYA', 'SRC013').
fact_source('TAR_DEST003_WNA_UMUM', 'SRC016_20261201').
fact_source('TAR_DEST003_WNA_UMUM', 'SRC016_20261202').
fact_source('TAR_DEST003_WNA_UMUM', 'SRC016_20261203').
fact_source('TAR_DEST003_WNA_UMUM', 'SRC016_20261204').
fact_source('TAR_DEST003_WNA_UMUM', 'SRC016_20261205').
fact_source('TAR_DEST003_WNA_UMUM', 'SRC016_20261206').
fact_source('TAR_DEST003_WNA_UMUM', 'SRC013').
fact_source('TAR_DEST001_UMUM_20261207', 'SRC010').
fact_source('TAR_DEST001_UMUM_20261207', 'SRC011').
fact_source('TAR_DEST002_PELAJAR_NON_SURABAYA', 'SRC010').
fact_source('TAR_DEST002_PELAJAR_NON_SURABAYA', 'SRC012').
fact_source('TAR_DEST004_WNI_UMUM_20261201', 'SRC_PORTAL_API_0L4ZJ4lM_20261201').
fact_source('TAR_DEST004_WNI_UMUM_20261201', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
fact_source('TAR_DEST004_WNA_UMUM_20261201', 'SRC_PORTAL_API_0L4ZJ4lM_20261201').
fact_source('TAR_DEST004_WNA_UMUM_20261201', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
fact_source('TAR_DEST004_WNI_UMUM_20261202', 'SRC_PORTAL_API_0L4ZJ4lM_20261202').
fact_source('TAR_DEST004_WNI_UMUM_20261202', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
fact_source('TAR_DEST004_WNA_UMUM_20261202', 'SRC_PORTAL_API_0L4ZJ4lM_20261202').
fact_source('TAR_DEST004_WNA_UMUM_20261202', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
fact_source('TAR_DEST004_WNI_UMUM_20261203', 'SRC_PORTAL_API_0L4ZJ4lM_20261203').
fact_source('TAR_DEST004_WNI_UMUM_20261203', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
fact_source('TAR_DEST004_WNA_UMUM_20261203', 'SRC_PORTAL_API_0L4ZJ4lM_20261203').
fact_source('TAR_DEST004_WNA_UMUM_20261203', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
fact_source('TAR_DEST004_WNI_UMUM_20261204', 'SRC_PORTAL_API_0L4ZJ4lM_20261204').
fact_source('TAR_DEST004_WNI_UMUM_20261204', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
fact_source('TAR_DEST004_WNA_UMUM_20261204', 'SRC_PORTAL_API_0L4ZJ4lM_20261204').
fact_source('TAR_DEST004_WNA_UMUM_20261204', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
fact_source('TAR_DEST004_WNI_UMUM_20261205', 'SRC_PORTAL_API_0L4ZJ4lM_20261205').
fact_source('TAR_DEST004_WNI_UMUM_20261205', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
fact_source('TAR_DEST004_WNA_UMUM_20261205', 'SRC_PORTAL_API_0L4ZJ4lM_20261205').
fact_source('TAR_DEST004_WNA_UMUM_20261205', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
fact_source('TAR_DEST004_WNI_UMUM_20261206', 'SRC_PORTAL_API_0L4ZJ4lM_20261206').
fact_source('TAR_DEST004_WNI_UMUM_20261206', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
fact_source('TAR_DEST004_WNA_UMUM_20261206', 'SRC_PORTAL_API_0L4ZJ4lM_20261206').
fact_source('TAR_DEST004_WNA_UMUM_20261206', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
fact_source('TAR_DEST004_WNI_UMUM_20261207', 'SRC_PORTAL_API_0L4ZJ4lM_20261207').
fact_source('TAR_DEST004_WNI_UMUM_20261207', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
fact_source('TAR_DEST004_WNA_UMUM_20261207', 'SRC_PORTAL_API_0L4ZJ4lM_20261207').
fact_source('TAR_DEST004_WNA_UMUM_20261207', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
fact_source('TAR_DEST005_WNI_UMUM_20261201', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNI_UMUM_20261201', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_PELAJAR_SURABAYA_20261201', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_PELAJAR_SURABAYA_20261201', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261201', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261201', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNA_UMUM_20261201', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNA_UMUM_20261201', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261201', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261201', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261201', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261201', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNI_UMUM_20261202', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNI_UMUM_20261202', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_PELAJAR_SURABAYA_20261202', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_PELAJAR_SURABAYA_20261202', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261202', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261202', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNA_UMUM_20261202', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNA_UMUM_20261202', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261202', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261202', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261202', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261202', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNI_UMUM_20261203', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNI_UMUM_20261203', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_PELAJAR_SURABAYA_20261203', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_PELAJAR_SURABAYA_20261203', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261203', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261203', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNA_UMUM_20261203', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNA_UMUM_20261203', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261203', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261203', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261203', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261203', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNI_UMUM_20261204', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNI_UMUM_20261204', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_PELAJAR_SURABAYA_20261204', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_PELAJAR_SURABAYA_20261204', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261204', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261204', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNA_UMUM_20261204', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNA_UMUM_20261204', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261204', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261204', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261204', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261204', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNI_UMUM_20261205', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNI_UMUM_20261205', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_PELAJAR_SURABAYA_20261205', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_PELAJAR_SURABAYA_20261205', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261205', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261205', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNA_UMUM_20261205', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNA_UMUM_20261205', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261205', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261205', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261205', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261205', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNI_UMUM_20261206', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNI_UMUM_20261206', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_PELAJAR_SURABAYA_20261206', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_PELAJAR_SURABAYA_20261206', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261206', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261206', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNA_UMUM_20261206', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNA_UMUM_20261206', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261206', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261206', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261206', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261206', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNI_UMUM_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNI_UMUM_20261207', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_PELAJAR_SURABAYA_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_PELAJAR_SURABAYA_20261207', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261207', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNA_UMUM_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNA_UMUM_20261207', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261207', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261207', 'SRC_PORTAL_DETAIL_k0NoQOQB').
fact_source('TAR_DEST006_WNI_UMUM_20261201', 'SRC_PORTAL_API_RWv5k4ED_20261201').
fact_source('TAR_DEST006_WNI_UMUM_20261201', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_PELAJAR_SURABAYA_20261201', 'SRC_PORTAL_API_RWv5k4ED_20261201').
fact_source('TAR_DEST006_PELAJAR_SURABAYA_20261201', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_PELAJAR_NON_SURABAYA_20261201', 'SRC_PORTAL_API_RWv5k4ED_20261201').
fact_source('TAR_DEST006_PELAJAR_NON_SURABAYA_20261201', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_WNA_UMUM_20261201', 'SRC_PORTAL_API_RWv5k4ED_20261201').
fact_source('TAR_DEST006_WNA_UMUM_20261201', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261201', 'SRC_PORTAL_API_RWv5k4ED_20261201').
fact_source('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261201', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261201', 'SRC_PORTAL_API_RWv5k4ED_20261201').
fact_source('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261201', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_WNI_UMUM_20261202', 'SRC_PORTAL_API_RWv5k4ED_20261202').
fact_source('TAR_DEST006_WNI_UMUM_20261202', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_PELAJAR_SURABAYA_20261202', 'SRC_PORTAL_API_RWv5k4ED_20261202').
fact_source('TAR_DEST006_PELAJAR_SURABAYA_20261202', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_PELAJAR_NON_SURABAYA_20261202', 'SRC_PORTAL_API_RWv5k4ED_20261202').
fact_source('TAR_DEST006_PELAJAR_NON_SURABAYA_20261202', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_WNA_UMUM_20261202', 'SRC_PORTAL_API_RWv5k4ED_20261202').
fact_source('TAR_DEST006_WNA_UMUM_20261202', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261202', 'SRC_PORTAL_API_RWv5k4ED_20261202').
fact_source('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261202', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261202', 'SRC_PORTAL_API_RWv5k4ED_20261202').
fact_source('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261202', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_WNI_UMUM_20261203', 'SRC_PORTAL_API_RWv5k4ED_20261203').
fact_source('TAR_DEST006_WNI_UMUM_20261203', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_PELAJAR_SURABAYA_20261203', 'SRC_PORTAL_API_RWv5k4ED_20261203').
fact_source('TAR_DEST006_PELAJAR_SURABAYA_20261203', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_PELAJAR_NON_SURABAYA_20261203', 'SRC_PORTAL_API_RWv5k4ED_20261203').
fact_source('TAR_DEST006_PELAJAR_NON_SURABAYA_20261203', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_WNA_UMUM_20261203', 'SRC_PORTAL_API_RWv5k4ED_20261203').
fact_source('TAR_DEST006_WNA_UMUM_20261203', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261203', 'SRC_PORTAL_API_RWv5k4ED_20261203').
fact_source('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261203', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261203', 'SRC_PORTAL_API_RWv5k4ED_20261203').
fact_source('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261203', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_WNI_UMUM_20261204', 'SRC_PORTAL_API_RWv5k4ED_20261204').
fact_source('TAR_DEST006_WNI_UMUM_20261204', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_PELAJAR_SURABAYA_20261204', 'SRC_PORTAL_API_RWv5k4ED_20261204').
fact_source('TAR_DEST006_PELAJAR_SURABAYA_20261204', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_PELAJAR_NON_SURABAYA_20261204', 'SRC_PORTAL_API_RWv5k4ED_20261204').
fact_source('TAR_DEST006_PELAJAR_NON_SURABAYA_20261204', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_WNA_UMUM_20261204', 'SRC_PORTAL_API_RWv5k4ED_20261204').
fact_source('TAR_DEST006_WNA_UMUM_20261204', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261204', 'SRC_PORTAL_API_RWv5k4ED_20261204').
fact_source('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261204', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261204', 'SRC_PORTAL_API_RWv5k4ED_20261204').
fact_source('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261204', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_WNI_UMUM_20261205', 'SRC_PORTAL_API_RWv5k4ED_20261205').
fact_source('TAR_DEST006_WNI_UMUM_20261205', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_PELAJAR_SURABAYA_20261205', 'SRC_PORTAL_API_RWv5k4ED_20261205').
fact_source('TAR_DEST006_PELAJAR_SURABAYA_20261205', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_PELAJAR_NON_SURABAYA_20261205', 'SRC_PORTAL_API_RWv5k4ED_20261205').
fact_source('TAR_DEST006_PELAJAR_NON_SURABAYA_20261205', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_WNA_UMUM_20261205', 'SRC_PORTAL_API_RWv5k4ED_20261205').
fact_source('TAR_DEST006_WNA_UMUM_20261205', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261205', 'SRC_PORTAL_API_RWv5k4ED_20261205').
fact_source('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261205', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261205', 'SRC_PORTAL_API_RWv5k4ED_20261205').
fact_source('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261205', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_WNI_UMUM_20261206', 'SRC_PORTAL_API_RWv5k4ED_20261206').
fact_source('TAR_DEST006_WNI_UMUM_20261206', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_PELAJAR_SURABAYA_20261206', 'SRC_PORTAL_API_RWv5k4ED_20261206').
fact_source('TAR_DEST006_PELAJAR_SURABAYA_20261206', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_PELAJAR_NON_SURABAYA_20261206', 'SRC_PORTAL_API_RWv5k4ED_20261206').
fact_source('TAR_DEST006_PELAJAR_NON_SURABAYA_20261206', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_WNA_UMUM_20261206', 'SRC_PORTAL_API_RWv5k4ED_20261206').
fact_source('TAR_DEST006_WNA_UMUM_20261206', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261206', 'SRC_PORTAL_API_RWv5k4ED_20261206').
fact_source('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261206', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261206', 'SRC_PORTAL_API_RWv5k4ED_20261206').
fact_source('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261206', 'SRC_PORTAL_DETAIL_RWv5k4ED').
fact_source('TAR_DEST007_WNI_UMUM_20261201', 'SRC_PORTAL_API_Ykv7dNZ6_20261201').
fact_source('TAR_DEST007_WNI_UMUM_20261201', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_PELAJAR_SURABAYA_20261201', 'SRC_PORTAL_API_Ykv7dNZ6_20261201').
fact_source('TAR_DEST007_PELAJAR_SURABAYA_20261201', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261201', 'SRC_PORTAL_API_Ykv7dNZ6_20261201').
fact_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261201', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNA_UMUM_20261201', 'SRC_PORTAL_API_Ykv7dNZ6_20261201').
fact_source('TAR_DEST007_WNA_UMUM_20261201', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261201', 'SRC_PORTAL_API_Ykv7dNZ6_20261201').
fact_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261201', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261201', 'SRC_PORTAL_API_Ykv7dNZ6_20261201').
fact_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261201', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNI_UMUM_20261202', 'SRC_PORTAL_API_Ykv7dNZ6_20261202').
fact_source('TAR_DEST007_WNI_UMUM_20261202', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_PELAJAR_SURABAYA_20261202', 'SRC_PORTAL_API_Ykv7dNZ6_20261202').
fact_source('TAR_DEST007_PELAJAR_SURABAYA_20261202', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261202', 'SRC_PORTAL_API_Ykv7dNZ6_20261202').
fact_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261202', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNA_UMUM_20261202', 'SRC_PORTAL_API_Ykv7dNZ6_20261202').
fact_source('TAR_DEST007_WNA_UMUM_20261202', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261202', 'SRC_PORTAL_API_Ykv7dNZ6_20261202').
fact_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261202', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261202', 'SRC_PORTAL_API_Ykv7dNZ6_20261202').
fact_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261202', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNI_UMUM_20261203', 'SRC_PORTAL_API_Ykv7dNZ6_20261203').
fact_source('TAR_DEST007_WNI_UMUM_20261203', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_PELAJAR_SURABAYA_20261203', 'SRC_PORTAL_API_Ykv7dNZ6_20261203').
fact_source('TAR_DEST007_PELAJAR_SURABAYA_20261203', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261203', 'SRC_PORTAL_API_Ykv7dNZ6_20261203').
fact_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261203', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNA_UMUM_20261203', 'SRC_PORTAL_API_Ykv7dNZ6_20261203').
fact_source('TAR_DEST007_WNA_UMUM_20261203', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261203', 'SRC_PORTAL_API_Ykv7dNZ6_20261203').
fact_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261203', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261203', 'SRC_PORTAL_API_Ykv7dNZ6_20261203').
fact_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261203', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNI_UMUM_20261204', 'SRC_PORTAL_API_Ykv7dNZ6_20261204').
fact_source('TAR_DEST007_WNI_UMUM_20261204', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_PELAJAR_SURABAYA_20261204', 'SRC_PORTAL_API_Ykv7dNZ6_20261204').
fact_source('TAR_DEST007_PELAJAR_SURABAYA_20261204', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261204', 'SRC_PORTAL_API_Ykv7dNZ6_20261204').
fact_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261204', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNA_UMUM_20261204', 'SRC_PORTAL_API_Ykv7dNZ6_20261204').
fact_source('TAR_DEST007_WNA_UMUM_20261204', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261204', 'SRC_PORTAL_API_Ykv7dNZ6_20261204').
fact_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261204', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261204', 'SRC_PORTAL_API_Ykv7dNZ6_20261204').
fact_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261204', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNI_UMUM_20261205', 'SRC_PORTAL_API_Ykv7dNZ6_20261205').
fact_source('TAR_DEST007_WNI_UMUM_20261205', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_PELAJAR_SURABAYA_20261205', 'SRC_PORTAL_API_Ykv7dNZ6_20261205').
fact_source('TAR_DEST007_PELAJAR_SURABAYA_20261205', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261205', 'SRC_PORTAL_API_Ykv7dNZ6_20261205').
fact_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261205', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNA_UMUM_20261205', 'SRC_PORTAL_API_Ykv7dNZ6_20261205').
fact_source('TAR_DEST007_WNA_UMUM_20261205', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261205', 'SRC_PORTAL_API_Ykv7dNZ6_20261205').
fact_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261205', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261205', 'SRC_PORTAL_API_Ykv7dNZ6_20261205').
fact_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261205', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNI_UMUM_20261206', 'SRC_PORTAL_API_Ykv7dNZ6_20261206').
fact_source('TAR_DEST007_WNI_UMUM_20261206', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_PELAJAR_SURABAYA_20261206', 'SRC_PORTAL_API_Ykv7dNZ6_20261206').
fact_source('TAR_DEST007_PELAJAR_SURABAYA_20261206', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261206', 'SRC_PORTAL_API_Ykv7dNZ6_20261206').
fact_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261206', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNA_UMUM_20261206', 'SRC_PORTAL_API_Ykv7dNZ6_20261206').
fact_source('TAR_DEST007_WNA_UMUM_20261206', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261206', 'SRC_PORTAL_API_Ykv7dNZ6_20261206').
fact_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261206', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261206', 'SRC_PORTAL_API_Ykv7dNZ6_20261206').
fact_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261206', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNI_UMUM_20261207', 'SRC_PORTAL_API_Ykv7dNZ6_20261207').
fact_source('TAR_DEST007_WNI_UMUM_20261207', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_PELAJAR_SURABAYA_20261207', 'SRC_PORTAL_API_Ykv7dNZ6_20261207').
fact_source('TAR_DEST007_PELAJAR_SURABAYA_20261207', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261207', 'SRC_PORTAL_API_Ykv7dNZ6_20261207').
fact_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261207', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNA_UMUM_20261207', 'SRC_PORTAL_API_Ykv7dNZ6_20261207').
fact_source('TAR_DEST007_WNA_UMUM_20261207', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261207', 'SRC_PORTAL_API_Ykv7dNZ6_20261207').
fact_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261207', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261207', 'SRC_PORTAL_API_Ykv7dNZ6_20261207').
fact_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261207', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
fact_source('TAR_DEST008_WNI_UMUM_20261201', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNI_UMUM_20261201', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_PELAJAR_SURABAYA_20261201', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_PELAJAR_SURABAYA_20261201', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261201', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261201', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNA_UMUM_20261201', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNA_UMUM_20261201', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261201', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261201', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261201', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261201', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNI_UMUM_20261202', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNI_UMUM_20261202', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_PELAJAR_SURABAYA_20261202', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_PELAJAR_SURABAYA_20261202', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261202', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261202', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNA_UMUM_20261202', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNA_UMUM_20261202', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261202', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261202', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261202', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261202', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNI_UMUM_20261203', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNI_UMUM_20261203', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_PELAJAR_SURABAYA_20261203', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_PELAJAR_SURABAYA_20261203', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261203', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261203', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNA_UMUM_20261203', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNA_UMUM_20261203', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261203', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261203', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261203', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261203', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNI_UMUM_20261204', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNI_UMUM_20261204', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_PELAJAR_SURABAYA_20261204', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_PELAJAR_SURABAYA_20261204', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261204', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261204', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNA_UMUM_20261204', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNA_UMUM_20261204', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261204', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261204', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261204', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261204', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNI_UMUM_20261205', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNI_UMUM_20261205', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_PELAJAR_SURABAYA_20261205', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_PELAJAR_SURABAYA_20261205', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261205', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261205', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNA_UMUM_20261205', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNA_UMUM_20261205', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261205', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261205', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261205', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261205', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNI_UMUM_20261206', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNI_UMUM_20261206', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_PELAJAR_SURABAYA_20261206', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_PELAJAR_SURABAYA_20261206', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261206', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261206', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNA_UMUM_20261206', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNA_UMUM_20261206', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261206', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261206', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261206', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261206', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNI_UMUM_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNI_UMUM_20261207', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_PELAJAR_SURABAYA_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_PELAJAR_SURABAYA_20261207', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261207', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNA_UMUM_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNA_UMUM_20261207', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261207', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261207', 'SRC_PORTAL_DETAIL_zV4xJv8y').
fact_source('TAR_DEST009_WNI_UMUM_20261201', 'SRC_PORTAL_API_rn4dGN87_20261201').
fact_source('TAR_DEST009_WNI_UMUM_20261201', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_PELAJAR_SURABAYA_20261201', 'SRC_PORTAL_API_rn4dGN87_20261201').
fact_source('TAR_DEST009_PELAJAR_SURABAYA_20261201', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261201', 'SRC_PORTAL_API_rn4dGN87_20261201').
fact_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261201', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNA_UMUM_20261201', 'SRC_PORTAL_API_rn4dGN87_20261201').
fact_source('TAR_DEST009_WNA_UMUM_20261201', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261201', 'SRC_PORTAL_API_rn4dGN87_20261201').
fact_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261201', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261201', 'SRC_PORTAL_API_rn4dGN87_20261201').
fact_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261201', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNI_UMUM_20261202', 'SRC_PORTAL_API_rn4dGN87_20261202').
fact_source('TAR_DEST009_WNI_UMUM_20261202', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_PELAJAR_SURABAYA_20261202', 'SRC_PORTAL_API_rn4dGN87_20261202').
fact_source('TAR_DEST009_PELAJAR_SURABAYA_20261202', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261202', 'SRC_PORTAL_API_rn4dGN87_20261202').
fact_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261202', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNA_UMUM_20261202', 'SRC_PORTAL_API_rn4dGN87_20261202').
fact_source('TAR_DEST009_WNA_UMUM_20261202', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261202', 'SRC_PORTAL_API_rn4dGN87_20261202').
fact_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261202', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261202', 'SRC_PORTAL_API_rn4dGN87_20261202').
fact_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261202', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNI_UMUM_20261203', 'SRC_PORTAL_API_rn4dGN87_20261203').
fact_source('TAR_DEST009_WNI_UMUM_20261203', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_PELAJAR_SURABAYA_20261203', 'SRC_PORTAL_API_rn4dGN87_20261203').
fact_source('TAR_DEST009_PELAJAR_SURABAYA_20261203', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261203', 'SRC_PORTAL_API_rn4dGN87_20261203').
fact_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261203', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNA_UMUM_20261203', 'SRC_PORTAL_API_rn4dGN87_20261203').
fact_source('TAR_DEST009_WNA_UMUM_20261203', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261203', 'SRC_PORTAL_API_rn4dGN87_20261203').
fact_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261203', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261203', 'SRC_PORTAL_API_rn4dGN87_20261203').
fact_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261203', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNI_UMUM_20261204', 'SRC_PORTAL_API_rn4dGN87_20261204').
fact_source('TAR_DEST009_WNI_UMUM_20261204', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_PELAJAR_SURABAYA_20261204', 'SRC_PORTAL_API_rn4dGN87_20261204').
fact_source('TAR_DEST009_PELAJAR_SURABAYA_20261204', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261204', 'SRC_PORTAL_API_rn4dGN87_20261204').
fact_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261204', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNA_UMUM_20261204', 'SRC_PORTAL_API_rn4dGN87_20261204').
fact_source('TAR_DEST009_WNA_UMUM_20261204', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261204', 'SRC_PORTAL_API_rn4dGN87_20261204').
fact_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261204', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261204', 'SRC_PORTAL_API_rn4dGN87_20261204').
fact_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261204', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNI_UMUM_20261205', 'SRC_PORTAL_API_rn4dGN87_20261205').
fact_source('TAR_DEST009_WNI_UMUM_20261205', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_PELAJAR_SURABAYA_20261205', 'SRC_PORTAL_API_rn4dGN87_20261205').
fact_source('TAR_DEST009_PELAJAR_SURABAYA_20261205', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261205', 'SRC_PORTAL_API_rn4dGN87_20261205').
fact_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261205', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNA_UMUM_20261205', 'SRC_PORTAL_API_rn4dGN87_20261205').
fact_source('TAR_DEST009_WNA_UMUM_20261205', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261205', 'SRC_PORTAL_API_rn4dGN87_20261205').
fact_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261205', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261205', 'SRC_PORTAL_API_rn4dGN87_20261205').
fact_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261205', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNI_UMUM_20261206', 'SRC_PORTAL_API_rn4dGN87_20261206').
fact_source('TAR_DEST009_WNI_UMUM_20261206', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_PELAJAR_SURABAYA_20261206', 'SRC_PORTAL_API_rn4dGN87_20261206').
fact_source('TAR_DEST009_PELAJAR_SURABAYA_20261206', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261206', 'SRC_PORTAL_API_rn4dGN87_20261206').
fact_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261206', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNA_UMUM_20261206', 'SRC_PORTAL_API_rn4dGN87_20261206').
fact_source('TAR_DEST009_WNA_UMUM_20261206', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261206', 'SRC_PORTAL_API_rn4dGN87_20261206').
fact_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261206', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261206', 'SRC_PORTAL_API_rn4dGN87_20261206').
fact_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261206', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNI_UMUM_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST009_WNI_UMUM_20261207', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_PELAJAR_SURABAYA_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST009_PELAJAR_SURABAYA_20261207', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261207', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNA_UMUM_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST009_WNA_UMUM_20261207', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261207', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261207', 'SRC_PORTAL_DETAIL_rn4dGN87').
fact_source('TAR_DEST010_WNI_UMUM_20261201', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST010_WNI_UMUM_20261201', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
fact_source('TAR_DEST010_WNA_UMUM_20261201', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST010_WNA_UMUM_20261201', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
fact_source('TAR_DEST010_WNI_UMUM_20261202', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST010_WNI_UMUM_20261202', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
fact_source('TAR_DEST010_WNA_UMUM_20261202', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST010_WNA_UMUM_20261202', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
fact_source('TAR_DEST010_WNI_UMUM_20261203', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST010_WNI_UMUM_20261203', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
fact_source('TAR_DEST010_WNA_UMUM_20261203', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST010_WNA_UMUM_20261203', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
fact_source('TAR_DEST010_WNI_UMUM_20261204', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST010_WNI_UMUM_20261204', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
fact_source('TAR_DEST010_WNA_UMUM_20261204', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST010_WNA_UMUM_20261204', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
fact_source('TAR_DEST010_WNI_UMUM_20261205', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST010_WNI_UMUM_20261205', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
fact_source('TAR_DEST010_WNA_UMUM_20261205', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST010_WNA_UMUM_20261205', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
fact_source('TAR_DEST010_WNI_UMUM_20261206', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST010_WNI_UMUM_20261206', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
fact_source('TAR_DEST010_WNA_UMUM_20261206', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST010_WNA_UMUM_20261206', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
fact_source('TAR_DEST010_WNI_UMUM_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST010_WNI_UMUM_20261207', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
fact_source('TAR_DEST010_WNA_UMUM_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST010_WNA_UMUM_20261207', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
fact_source('TAR_DEST011_WNI_UMUM_20261201', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST011_WNI_UMUM_20261201', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
fact_source('TAR_DEST011_WNA_UMUM_20261201', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST011_WNA_UMUM_20261201', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
fact_source('TAR_DEST011_WNI_UMUM_20261202', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST011_WNI_UMUM_20261202', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
fact_source('TAR_DEST011_WNA_UMUM_20261202', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST011_WNA_UMUM_20261202', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
fact_source('TAR_DEST011_WNI_UMUM_20261203', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST011_WNI_UMUM_20261203', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
fact_source('TAR_DEST011_WNA_UMUM_20261203', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST011_WNA_UMUM_20261203', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
fact_source('TAR_DEST011_WNI_UMUM_20261204', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST011_WNI_UMUM_20261204', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
fact_source('TAR_DEST011_WNA_UMUM_20261204', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST011_WNA_UMUM_20261204', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
fact_source('TAR_DEST011_WNI_UMUM_20261205', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST011_WNI_UMUM_20261205', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
fact_source('TAR_DEST011_WNA_UMUM_20261205', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST011_WNA_UMUM_20261205', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
fact_source('TAR_DEST011_WNI_UMUM_20261206', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST011_WNI_UMUM_20261206', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
fact_source('TAR_DEST011_WNA_UMUM_20261206', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST011_WNA_UMUM_20261206', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
fact_source('TAR_DEST011_WNI_UMUM_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST011_WNI_UMUM_20261207', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
fact_source('TAR_DEST011_WNA_UMUM_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST011_WNA_UMUM_20261207', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
fact_source('TAR_DEST012_WNI_UMUM_20261201', 'SRC_PORTAL_API_0gv2ZvxQ_20261201').
fact_source('TAR_DEST012_WNI_UMUM_20261201', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_PELAJAR_SURABAYA_20261201', 'SRC_PORTAL_API_0gv2ZvxQ_20261201').
fact_source('TAR_DEST012_PELAJAR_SURABAYA_20261201', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261201', 'SRC_PORTAL_API_0gv2ZvxQ_20261201').
fact_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261201', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNA_UMUM_20261201', 'SRC_PORTAL_API_0gv2ZvxQ_20261201').
fact_source('TAR_DEST012_WNA_UMUM_20261201', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261201', 'SRC_PORTAL_API_0gv2ZvxQ_20261201').
fact_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261201', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261201', 'SRC_PORTAL_API_0gv2ZvxQ_20261201').
fact_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261201', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNI_UMUM_20261202', 'SRC_PORTAL_API_0gv2ZvxQ_20261202').
fact_source('TAR_DEST012_WNI_UMUM_20261202', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_PELAJAR_SURABAYA_20261202', 'SRC_PORTAL_API_0gv2ZvxQ_20261202').
fact_source('TAR_DEST012_PELAJAR_SURABAYA_20261202', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261202', 'SRC_PORTAL_API_0gv2ZvxQ_20261202').
fact_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261202', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNA_UMUM_20261202', 'SRC_PORTAL_API_0gv2ZvxQ_20261202').
fact_source('TAR_DEST012_WNA_UMUM_20261202', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261202', 'SRC_PORTAL_API_0gv2ZvxQ_20261202').
fact_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261202', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261202', 'SRC_PORTAL_API_0gv2ZvxQ_20261202').
fact_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261202', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNI_UMUM_20261203', 'SRC_PORTAL_API_0gv2ZvxQ_20261203').
fact_source('TAR_DEST012_WNI_UMUM_20261203', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_PELAJAR_SURABAYA_20261203', 'SRC_PORTAL_API_0gv2ZvxQ_20261203').
fact_source('TAR_DEST012_PELAJAR_SURABAYA_20261203', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261203', 'SRC_PORTAL_API_0gv2ZvxQ_20261203').
fact_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261203', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNA_UMUM_20261203', 'SRC_PORTAL_API_0gv2ZvxQ_20261203').
fact_source('TAR_DEST012_WNA_UMUM_20261203', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261203', 'SRC_PORTAL_API_0gv2ZvxQ_20261203').
fact_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261203', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261203', 'SRC_PORTAL_API_0gv2ZvxQ_20261203').
fact_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261203', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNI_UMUM_20261204', 'SRC_PORTAL_API_0gv2ZvxQ_20261204').
fact_source('TAR_DEST012_WNI_UMUM_20261204', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_PELAJAR_SURABAYA_20261204', 'SRC_PORTAL_API_0gv2ZvxQ_20261204').
fact_source('TAR_DEST012_PELAJAR_SURABAYA_20261204', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261204', 'SRC_PORTAL_API_0gv2ZvxQ_20261204').
fact_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261204', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNA_UMUM_20261204', 'SRC_PORTAL_API_0gv2ZvxQ_20261204').
fact_source('TAR_DEST012_WNA_UMUM_20261204', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261204', 'SRC_PORTAL_API_0gv2ZvxQ_20261204').
fact_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261204', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261204', 'SRC_PORTAL_API_0gv2ZvxQ_20261204').
fact_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261204', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNI_UMUM_20261205', 'SRC_PORTAL_API_0gv2ZvxQ_20261205').
fact_source('TAR_DEST012_WNI_UMUM_20261205', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_PELAJAR_SURABAYA_20261205', 'SRC_PORTAL_API_0gv2ZvxQ_20261205').
fact_source('TAR_DEST012_PELAJAR_SURABAYA_20261205', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261205', 'SRC_PORTAL_API_0gv2ZvxQ_20261205').
fact_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261205', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNA_UMUM_20261205', 'SRC_PORTAL_API_0gv2ZvxQ_20261205').
fact_source('TAR_DEST012_WNA_UMUM_20261205', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261205', 'SRC_PORTAL_API_0gv2ZvxQ_20261205').
fact_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261205', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261205', 'SRC_PORTAL_API_0gv2ZvxQ_20261205').
fact_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261205', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNI_UMUM_20261206', 'SRC_PORTAL_API_0gv2ZvxQ_20261206').
fact_source('TAR_DEST012_WNI_UMUM_20261206', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_PELAJAR_SURABAYA_20261206', 'SRC_PORTAL_API_0gv2ZvxQ_20261206').
fact_source('TAR_DEST012_PELAJAR_SURABAYA_20261206', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261206', 'SRC_PORTAL_API_0gv2ZvxQ_20261206').
fact_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261206', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNA_UMUM_20261206', 'SRC_PORTAL_API_0gv2ZvxQ_20261206').
fact_source('TAR_DEST012_WNA_UMUM_20261206', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261206', 'SRC_PORTAL_API_0gv2ZvxQ_20261206').
fact_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261206', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261206', 'SRC_PORTAL_API_0gv2ZvxQ_20261206').
fact_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261206', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNI_UMUM_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST012_WNI_UMUM_20261207', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_PELAJAR_SURABAYA_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST012_PELAJAR_SURABAYA_20261207', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261207', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNA_UMUM_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST012_WNA_UMUM_20261207', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261207', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261207', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
fact_source('TAR_DEST013_WNI_DEWASA_20261201', 'SRC_PORTAL_API_pXvWxNEm_20261201').
fact_source('TAR_DEST013_WNI_DEWASA_20261201', 'SRC_PORTAL_DETAIL_pXvWxNEm').
fact_source('TAR_DEST013_WNA_DEWASA_20261201', 'SRC_PORTAL_API_pXvWxNEm_20261201').
fact_source('TAR_DEST013_WNA_DEWASA_20261201', 'SRC_PORTAL_DETAIL_pXvWxNEm').
fact_source('TAR_DEST013_WNI_DEWASA_20261202', 'SRC_PORTAL_API_pXvWxNEm_20261202').
fact_source('TAR_DEST013_WNI_DEWASA_20261202', 'SRC_PORTAL_DETAIL_pXvWxNEm').
fact_source('TAR_DEST013_WNA_DEWASA_20261202', 'SRC_PORTAL_API_pXvWxNEm_20261202').
fact_source('TAR_DEST013_WNA_DEWASA_20261202', 'SRC_PORTAL_DETAIL_pXvWxNEm').
fact_source('TAR_DEST013_WNI_DEWASA_20261203', 'SRC_PORTAL_API_pXvWxNEm_20261203').
fact_source('TAR_DEST013_WNI_DEWASA_20261203', 'SRC_PORTAL_DETAIL_pXvWxNEm').
fact_source('TAR_DEST013_WNA_DEWASA_20261203', 'SRC_PORTAL_API_pXvWxNEm_20261203').
fact_source('TAR_DEST013_WNA_DEWASA_20261203', 'SRC_PORTAL_DETAIL_pXvWxNEm').
fact_source('TAR_DEST013_WNI_DEWASA_20261204', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST013_WNI_DEWASA_20261204', 'SRC_PORTAL_DETAIL_pXvWxNEm').
fact_source('TAR_DEST013_WNA_DEWASA_20261204', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST013_WNA_DEWASA_20261204', 'SRC_PORTAL_DETAIL_pXvWxNEm').
fact_source('TAR_DEST013_WNI_DEWASA_20261205', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST013_WNI_DEWASA_20261205', 'SRC_PORTAL_DETAIL_pXvWxNEm').
fact_source('TAR_DEST013_WNA_DEWASA_20261205', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST013_WNA_DEWASA_20261205', 'SRC_PORTAL_DETAIL_pXvWxNEm').
fact_source('TAR_DEST013_WNI_DEWASA_20261206', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST013_WNI_DEWASA_20261206', 'SRC_PORTAL_DETAIL_pXvWxNEm').
fact_source('TAR_DEST013_WNA_DEWASA_20261206', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST013_WNA_DEWASA_20261206', 'SRC_PORTAL_DETAIL_pXvWxNEm').
fact_source('TAR_DEST013_WNI_DEWASA_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST013_WNI_DEWASA_20261207', 'SRC_PORTAL_DETAIL_pXvWxNEm').
fact_source('TAR_DEST013_WNA_DEWASA_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST013_WNA_DEWASA_20261207', 'SRC_PORTAL_DETAIL_pXvWxNEm').
fact_source('TAR_DEST013_WNI_ANAK_20261201', 'SRC_PORTAL_API_q240eO15_20261201').
fact_source('TAR_DEST013_WNI_ANAK_20261201', 'SRC_PORTAL_DETAIL_q240eO15').
fact_source('TAR_DEST013_WNA_ANAK_20261201', 'SRC_PORTAL_API_q240eO15_20261201').
fact_source('TAR_DEST013_WNA_ANAK_20261201', 'SRC_PORTAL_DETAIL_q240eO15').
fact_source('TAR_DEST013_WNI_ANAK_20261202', 'SRC_PORTAL_API_q240eO15_20261202').
fact_source('TAR_DEST013_WNI_ANAK_20261202', 'SRC_PORTAL_DETAIL_q240eO15').
fact_source('TAR_DEST013_WNA_ANAK_20261202', 'SRC_PORTAL_API_q240eO15_20261202').
fact_source('TAR_DEST013_WNA_ANAK_20261202', 'SRC_PORTAL_DETAIL_q240eO15').
fact_source('TAR_DEST013_WNI_ANAK_20261203', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST013_WNI_ANAK_20261203', 'SRC_PORTAL_DETAIL_q240eO15').
fact_source('TAR_DEST013_WNA_ANAK_20261203', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST013_WNA_ANAK_20261203', 'SRC_PORTAL_DETAIL_q240eO15').
fact_source('TAR_DEST013_WNI_ANAK_20261204', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST013_WNI_ANAK_20261204', 'SRC_PORTAL_DETAIL_q240eO15').
fact_source('TAR_DEST013_WNA_ANAK_20261204', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST013_WNA_ANAK_20261204', 'SRC_PORTAL_DETAIL_q240eO15').
fact_source('TAR_DEST013_WNI_ANAK_20261205', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST013_WNI_ANAK_20261205', 'SRC_PORTAL_DETAIL_q240eO15').
fact_source('TAR_DEST013_WNA_ANAK_20261205', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST013_WNA_ANAK_20261205', 'SRC_PORTAL_DETAIL_q240eO15').
fact_source('TAR_DEST013_WNI_ANAK_20261206', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST013_WNI_ANAK_20261206', 'SRC_PORTAL_DETAIL_q240eO15').
fact_source('TAR_DEST013_WNA_ANAK_20261206', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST013_WNA_ANAK_20261206', 'SRC_PORTAL_DETAIL_q240eO15').
fact_source('TAR_DEST013_WNI_ANAK_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST013_WNI_ANAK_20261207', 'SRC_PORTAL_DETAIL_q240eO15').
fact_source('TAR_DEST013_WNA_ANAK_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST013_WNA_ANAK_20261207', 'SRC_PORTAL_DETAIL_q240eO15').
fact_source('TAR_DEST003_WNI_UMUM_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST003_WNI_UMUM_20261207', 'SRC013').
fact_source('TAR_DEST003_PELAJAR_SURABAYA_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST003_PELAJAR_SURABAYA_20261207', 'SRC013').
fact_source('TAR_DEST003_PELAJAR_NON_SURABAYA_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST003_PELAJAR_NON_SURABAYA_20261207', 'SRC013').
fact_source('TAR_DEST003_WNA_UMUM_20261207', 'SRC_PORTAL_PRICE_20261201').
fact_source('TAR_DEST003_WNA_UMUM_20261207', 'SRC013').
fact_source('TT_OSRM_mobil_LOC001_LOC002', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC001_LOC003', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC001_LOC004', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC001_LOC005', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC001_LOC006', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC001_LOC007', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC001_LOC008', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC001_LOC009', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC001_LOC010', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC001_LOC011', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC001_LOC012', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC001_LOC013', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC001_LOC014', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC002_LOC001', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC002_LOC003', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC002_LOC004', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC002_LOC005', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC002_LOC006', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC002_LOC007', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC002_LOC008', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC002_LOC009', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC002_LOC010', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC002_LOC011', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC002_LOC012', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC002_LOC013', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC002_LOC014', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC003_LOC001', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC003_LOC002', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC003_LOC004', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC003_LOC005', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC003_LOC006', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC003_LOC007', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC003_LOC008', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC003_LOC009', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC003_LOC010', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC003_LOC011', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC003_LOC012', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC003_LOC013', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC003_LOC014', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC004_LOC001', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC004_LOC002', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC004_LOC003', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC004_LOC005', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC004_LOC006', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC004_LOC007', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC004_LOC008', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC004_LOC009', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC004_LOC010', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC004_LOC011', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC004_LOC012', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC004_LOC013', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC004_LOC014', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC005_LOC001', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC005_LOC002', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC005_LOC003', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC005_LOC004', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC005_LOC006', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC005_LOC007', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC005_LOC008', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC005_LOC009', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC005_LOC010', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC005_LOC011', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC005_LOC012', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC005_LOC013', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC005_LOC014', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC006_LOC001', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC006_LOC002', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC006_LOC003', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC006_LOC004', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC006_LOC005', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC006_LOC007', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC006_LOC008', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC006_LOC009', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC006_LOC010', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC006_LOC011', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC006_LOC012', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC006_LOC013', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC006_LOC014', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC007_LOC001', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC007_LOC002', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC007_LOC003', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC007_LOC004', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC007_LOC005', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC007_LOC006', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC007_LOC008', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC007_LOC009', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC007_LOC010', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC007_LOC011', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC007_LOC012', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC007_LOC013', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC007_LOC014', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC008_LOC001', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC008_LOC002', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC008_LOC003', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC008_LOC004', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC008_LOC005', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC008_LOC006', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC008_LOC007', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC008_LOC009', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC008_LOC010', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC008_LOC011', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC008_LOC012', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC008_LOC013', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC008_LOC014', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC009_LOC001', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC009_LOC002', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC009_LOC003', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC009_LOC004', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC009_LOC005', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC009_LOC006', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC009_LOC007', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC009_LOC008', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC009_LOC010', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC009_LOC011', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC009_LOC012', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC009_LOC013', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC009_LOC014', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC010_LOC001', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC010_LOC002', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC010_LOC003', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC010_LOC004', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC010_LOC005', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC010_LOC006', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC010_LOC007', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC010_LOC008', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC010_LOC009', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC010_LOC011', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC010_LOC012', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC010_LOC013', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC010_LOC014', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC011_LOC001', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC011_LOC002', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC011_LOC003', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC011_LOC004', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC011_LOC005', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC011_LOC006', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC011_LOC007', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC011_LOC008', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC011_LOC009', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC011_LOC010', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC011_LOC012', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC011_LOC013', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC011_LOC014', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC012_LOC001', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC012_LOC002', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC012_LOC003', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC012_LOC004', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC012_LOC005', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC012_LOC006', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC012_LOC007', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC012_LOC008', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC012_LOC009', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC012_LOC010', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC012_LOC011', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC012_LOC013', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC012_LOC014', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC013_LOC001', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC013_LOC002', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC013_LOC003', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC013_LOC004', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC013_LOC005', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC013_LOC006', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC013_LOC007', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC013_LOC008', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC013_LOC009', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC013_LOC010', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC013_LOC011', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC013_LOC012', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC013_LOC014', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC014_LOC001', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC014_LOC002', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC014_LOC003', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC014_LOC004', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC014_LOC005', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC014_LOC006', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC014_LOC007', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC014_LOC008', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC014_LOC009', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC014_LOC010', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC014_LOC011', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC014_LOC012', 'SRC_OSRM_20261130T191426347171').
fact_source('TT_OSRM_mobil_LOC014_LOC013', 'SRC_OSRM_20261130T191426347171').

:- dynamic field_source/3.
field_source('DEST001', 'name', 'SRC011').
field_source('DEST001', 'payment_methods', 'SRC011').
field_source('DEST001', 'payment_methods_complete', 'SRC011').
field_source('DEST001', 'facilities.akses_kursi_roda', 'SRC007').
field_source('DEST001', 'facilities.ramah_anak', 'SRC008').
field_source('DEST001', 'address', 'SRC_PORTAL_DETAIL_oDOPbN7g').
field_source('DEST001', 'description', 'SRC_PORTAL_DETAIL_oDOPbN7g').
field_source('DEST001', 'published_hours', 'SRC_PORTAL_DETAIL_oDOPbN7g').
field_source('DEST001', 'visit_requirements', 'SRC_PORTAL_DETAIL_oDOPbN7g').
field_source('DEST002', 'name', 'SRC012').
field_source('DEST002', 'payment_methods', 'SRC012').
field_source('DEST002', 'payment_methods_complete', 'SRC012').
field_source('DEST002', 'facilities.akses_kursi_roda', 'SRC007').
field_source('DEST002', 'facilities.ramah_anak', 'SRC008').
field_source('DEST002', 'address', 'SRC_PORTAL_DETAIL_354e7v6l').
field_source('DEST002', 'description', 'SRC_PORTAL_DETAIL_354e7v6l').
field_source('DEST002', 'published_hours', 'SRC_PORTAL_DETAIL_354e7v6l').
field_source('DEST002', 'visit_requirements', 'SRC_PORTAL_DETAIL_354e7v6l').
field_source('DEST003', 'name', 'SRC013').
field_source('DEST003', 'payment_methods', 'SRC013').
field_source('DEST003', 'payment_methods_complete', 'SRC013').
field_source('DEST003', 'facilities.akses_kursi_roda', 'SRC005').
field_source('DEST003', 'facilities.ramah_anak', 'SRC006').
field_source('DEST003', 'address', 'SRC_PORTAL_DETAIL_9yOkPv8Z').
field_source('DEST003', 'description', 'SRC_PORTAL_DETAIL_9yOkPv8Z').
field_source('DEST003', 'published_hours', 'SRC_PORTAL_DETAIL_9yOkPv8Z').
field_source('DEST003', 'visit_requirements', 'SRC_PORTAL_DETAIL_9yOkPv8Z').
field_source('DEST004', 'name', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
field_source('DEST004', 'payment_methods', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
field_source('DEST004', 'payment_methods_complete', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
field_source('DEST004', 'facilities.tempat_ibadah', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
field_source('DEST004', 'facilities.gazebo', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
field_source('DEST004', 'facilities.anjungan', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
field_source('DEST004', 'facilities.akses_kursi_roda', 'SRC_JURNAL_KENJERAN_20261203').
field_source('DEST004', 'facilities.akses_kursi_roda', 'SRC_SISPARNAS_KENJERAN_20261203').
field_source('DEST004', 'facilities.toilet_disabilitas', 'SRC_SISPARNAS_KENJERAN_20261203').
field_source('DEST004', 'facilities.jalur_landai_disabilitas', 'SRC_JURNAL_KENJERAN_20261203').
field_source('DEST004', 'facilities.ramah_anak', 'SRC_DETIK_KENJERAN_ANAK_20261203').
field_source('DEST005', 'name', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('DEST005', 'payment_methods', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('DEST005', 'payment_methods_complete', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('DEST006', 'name', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('DEST006', 'payment_methods', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('DEST006', 'payment_methods_complete', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('DEST007', 'name', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('DEST007', 'payment_methods', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('DEST007', 'payment_methods_complete', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('DEST007', 'facilities.tempat_ibadah', 'SRC_PORTAL_SIS_HOS_20261201').
field_source('DEST007', 'facilities.toilet_disabilitas', 'SRC_SISPARNAS_HOS_20261203').
field_source('DEST007', 'facilities.ramah_anak', 'SRC_DELIKJATIM_HOS_ANAK_20261203').
field_source('DEST008', 'name', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('DEST008', 'payment_methods', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('DEST008', 'payment_methods_complete', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('DEST009', 'name', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('DEST009', 'payment_methods', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('DEST009', 'payment_methods_complete', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('DEST009', 'facilities.akses_kursi_roda', 'SRC_PORTAL_OSM_20261201').
field_source('DEST009', 'facilities.tactile_paving', 'SRC_PORTAL_OSM_20261201').
field_source('DEST009', 'facilities.toilet_disabilitas', 'SRC_SISPARNAS_MUSEUM_OLAHRAGA_92203_20261203').
field_source('DEST009', 'facilities.toilet_disabilitas', 'SRC_SISPARNAS_MUSEUM_OLAHRAGA_62919_20261203').
field_source('DEST009', 'facilities.ramah_anak', 'SRC_BERITAJATIM_OLAHRAGA_ANAK_20261203').
field_source('DEST010', 'name', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('DEST010', 'payment_methods', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('DEST010', 'payment_methods_complete', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('DEST010', 'booking_policy', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('DEST010', 'visit_notes', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('DEST011', 'name', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('DEST011', 'payment_methods', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('DEST011', 'payment_methods_complete', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('DEST011', 'booking_policy', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('DEST011', 'visit_notes', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('DEST012', 'name', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('DEST012', 'payment_methods', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('DEST012', 'payment_methods_complete', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('DEST013', 'name', 'SRC_PORTAL_DETAIL_pXvWxNEm').
field_source('DEST013', 'name', 'SRC_PORTAL_DETAIL_q240eO15').
field_source('DEST013', 'payment_methods', 'SRC_PORTAL_DETAIL_pXvWxNEm').
field_source('DEST013', 'payment_methods', 'SRC_PORTAL_DETAIL_q240eO15').
field_source('DEST013', 'payment_methods_complete', 'SRC_PORTAL_DETAIL_pXvWxNEm').
field_source('DEST013', 'payment_methods_complete', 'SRC_PORTAL_DETAIL_q240eO15').
field_source('DEST013', 'facilities.ramah_anak', 'SRC_PORTAL_DETAIL_pXvWxNEm').
field_source('DEST013', 'facilities.ramah_anak', 'SRC_PORTAL_DETAIL_q240eO15').
field_source('DEST013', 'facilities.kolam_renang', 'SRC_PORTAL_DETAIL_pXvWxNEm').
field_source('DEST013', 'facilities.kolam_renang', 'SRC_PORTAL_DETAIL_q240eO15').
field_source('DEST013', 'facilities.toilet', 'SRC_PORTAL_DETAIL_pXvWxNEm').
field_source('DEST013', 'facilities.toilet', 'SRC_PORTAL_DETAIL_q240eO15').
field_source('DEST013', 'facilities.ruang_ganti', 'SRC_PORTAL_DETAIL_pXvWxNEm').
field_source('DEST013', 'facilities.ruang_ganti', 'SRC_PORTAL_DETAIL_q240eO15').
field_source('DEST013', 'facilities.toilet_disabilitas', 'SRC_PORTAL_DETAIL_pXvWxNEm').
field_source('DEST013', 'facilities.toilet_disabilitas', 'SRC_PORTAL_DETAIL_q240eO15').
field_source('DEST013', 'facilities.taman_sensorik', 'SRC_PORTAL_DETAIL_pXvWxNEm').
field_source('DEST013', 'facilities.taman_sensorik', 'SRC_PORTAL_DETAIL_q240eO15').
field_source('TAR_DEST001_UMUM', 'amount_rp', 'SRC010').
field_source('TAR_DEST001_UMUM', 'registration_notes', 'SRC011').
field_source('TAR_DEST002_UMUM', 'amount_rp', 'SRC010').
field_source('TAR_DEST002_UMUM', 'conditions', 'SRC012').
field_source('TAR_DEST002_PELAJAR_SURABAYA', 'amount_rp', 'SRC010').
field_source('TAR_DEST002_PELAJAR_SURABAYA', 'conditions', 'SRC012').
field_source('TAR_DEST003_WNI_UMUM', 'amount_rp', 'SRC016_20261201').
field_source('TAR_DEST003_WNI_UMUM', 'amount_rp', 'SRC016_20261202').
field_source('TAR_DEST003_WNI_UMUM', 'amount_rp', 'SRC016_20261203').
field_source('TAR_DEST003_WNI_UMUM', 'amount_rp', 'SRC016_20261204').
field_source('TAR_DEST003_WNI_UMUM', 'amount_rp', 'SRC016_20261205').
field_source('TAR_DEST003_WNI_UMUM', 'amount_rp', 'SRC016_20261206').
field_source('TAR_DEST003_WNI_UMUM', 'conditions', 'SRC013').
field_source('TAR_DEST003_PELAJAR_SURABAYA', 'amount_rp', 'SRC016_20261201').
field_source('TAR_DEST003_PELAJAR_SURABAYA', 'amount_rp', 'SRC016_20261202').
field_source('TAR_DEST003_PELAJAR_SURABAYA', 'amount_rp', 'SRC016_20261203').
field_source('TAR_DEST003_PELAJAR_SURABAYA', 'amount_rp', 'SRC016_20261204').
field_source('TAR_DEST003_PELAJAR_SURABAYA', 'amount_rp', 'SRC016_20261205').
field_source('TAR_DEST003_PELAJAR_SURABAYA', 'amount_rp', 'SRC016_20261206').
field_source('TAR_DEST003_PELAJAR_SURABAYA', 'conditions', 'SRC013').
field_source('TAR_DEST003_PELAJAR_NON_SURABAYA', 'amount_rp', 'SRC016_20261201').
field_source('TAR_DEST003_PELAJAR_NON_SURABAYA', 'amount_rp', 'SRC016_20261202').
field_source('TAR_DEST003_PELAJAR_NON_SURABAYA', 'amount_rp', 'SRC016_20261203').
field_source('TAR_DEST003_PELAJAR_NON_SURABAYA', 'amount_rp', 'SRC016_20261204').
field_source('TAR_DEST003_PELAJAR_NON_SURABAYA', 'amount_rp', 'SRC016_20261205').
field_source('TAR_DEST003_PELAJAR_NON_SURABAYA', 'amount_rp', 'SRC016_20261206').
field_source('TAR_DEST003_PELAJAR_NON_SURABAYA', 'conditions', 'SRC013').
field_source('TAR_DEST003_WNA_UMUM', 'amount_rp', 'SRC016_20261201').
field_source('TAR_DEST003_WNA_UMUM', 'amount_rp', 'SRC016_20261202').
field_source('TAR_DEST003_WNA_UMUM', 'amount_rp', 'SRC016_20261203').
field_source('TAR_DEST003_WNA_UMUM', 'amount_rp', 'SRC016_20261204').
field_source('TAR_DEST003_WNA_UMUM', 'amount_rp', 'SRC016_20261205').
field_source('TAR_DEST003_WNA_UMUM', 'amount_rp', 'SRC016_20261206').
field_source('TAR_DEST003_WNA_UMUM', 'conditions', 'SRC013').
field_source('TAR_DEST001_UMUM_20261207', 'amount_rp', 'SRC010').
field_source('TAR_DEST001_UMUM_20261207', 'registration_notes', 'SRC011').
field_source('TAR_DEST002_PELAJAR_NON_SURABAYA', 'amount_rp', 'SRC010').
field_source('TAR_DEST002_PELAJAR_NON_SURABAYA', 'conditions', 'SRC012').
field_source('TAR_DEST004_WNI_UMUM_20261201', 'amount_rp', 'SRC_PORTAL_API_0L4ZJ4lM_20261201').
field_source('TAR_DEST004_WNI_UMUM_20261201', 'conditions', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
field_source('TAR_DEST004_WNA_UMUM_20261201', 'amount_rp', 'SRC_PORTAL_API_0L4ZJ4lM_20261201').
field_source('TAR_DEST004_WNA_UMUM_20261201', 'conditions', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
field_source('TAR_DEST004_WNI_UMUM_20261202', 'amount_rp', 'SRC_PORTAL_API_0L4ZJ4lM_20261202').
field_source('TAR_DEST004_WNI_UMUM_20261202', 'conditions', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
field_source('TAR_DEST004_WNA_UMUM_20261202', 'amount_rp', 'SRC_PORTAL_API_0L4ZJ4lM_20261202').
field_source('TAR_DEST004_WNA_UMUM_20261202', 'conditions', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
field_source('TAR_DEST004_WNI_UMUM_20261203', 'amount_rp', 'SRC_PORTAL_API_0L4ZJ4lM_20261203').
field_source('TAR_DEST004_WNI_UMUM_20261203', 'conditions', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
field_source('TAR_DEST004_WNA_UMUM_20261203', 'amount_rp', 'SRC_PORTAL_API_0L4ZJ4lM_20261203').
field_source('TAR_DEST004_WNA_UMUM_20261203', 'conditions', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
field_source('TAR_DEST004_WNI_UMUM_20261204', 'amount_rp', 'SRC_PORTAL_API_0L4ZJ4lM_20261204').
field_source('TAR_DEST004_WNI_UMUM_20261204', 'conditions', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
field_source('TAR_DEST004_WNA_UMUM_20261204', 'amount_rp', 'SRC_PORTAL_API_0L4ZJ4lM_20261204').
field_source('TAR_DEST004_WNA_UMUM_20261204', 'conditions', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
field_source('TAR_DEST004_WNI_UMUM_20261205', 'amount_rp', 'SRC_PORTAL_API_0L4ZJ4lM_20261205').
field_source('TAR_DEST004_WNI_UMUM_20261205', 'conditions', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
field_source('TAR_DEST004_WNA_UMUM_20261205', 'amount_rp', 'SRC_PORTAL_API_0L4ZJ4lM_20261205').
field_source('TAR_DEST004_WNA_UMUM_20261205', 'conditions', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
field_source('TAR_DEST004_WNI_UMUM_20261206', 'amount_rp', 'SRC_PORTAL_API_0L4ZJ4lM_20261206').
field_source('TAR_DEST004_WNI_UMUM_20261206', 'conditions', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
field_source('TAR_DEST004_WNA_UMUM_20261206', 'amount_rp', 'SRC_PORTAL_API_0L4ZJ4lM_20261206').
field_source('TAR_DEST004_WNA_UMUM_20261206', 'conditions', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
field_source('TAR_DEST004_WNI_UMUM_20261207', 'amount_rp', 'SRC_PORTAL_API_0L4ZJ4lM_20261207').
field_source('TAR_DEST004_WNI_UMUM_20261207', 'conditions', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
field_source('TAR_DEST004_WNA_UMUM_20261207', 'amount_rp', 'SRC_PORTAL_API_0L4ZJ4lM_20261207').
field_source('TAR_DEST004_WNA_UMUM_20261207', 'conditions', 'SRC_PORTAL_DETAIL_0L4ZJ4lM').
field_source('TAR_DEST005_WNI_UMUM_20261201', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNI_UMUM_20261201', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_PELAJAR_SURABAYA_20261201', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_PELAJAR_SURABAYA_20261201', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261201', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261201', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNA_UMUM_20261201', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNA_UMUM_20261201', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261201', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261201', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261201', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261201', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNI_UMUM_20261202', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNI_UMUM_20261202', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_PELAJAR_SURABAYA_20261202', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_PELAJAR_SURABAYA_20261202', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261202', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261202', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNA_UMUM_20261202', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNA_UMUM_20261202', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261202', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261202', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261202', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261202', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNI_UMUM_20261203', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNI_UMUM_20261203', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_PELAJAR_SURABAYA_20261203', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_PELAJAR_SURABAYA_20261203', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261203', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261203', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNA_UMUM_20261203', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNA_UMUM_20261203', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261203', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261203', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261203', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261203', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNI_UMUM_20261204', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNI_UMUM_20261204', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_PELAJAR_SURABAYA_20261204', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_PELAJAR_SURABAYA_20261204', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261204', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261204', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNA_UMUM_20261204', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNA_UMUM_20261204', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261204', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261204', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261204', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261204', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNI_UMUM_20261205', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNI_UMUM_20261205', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_PELAJAR_SURABAYA_20261205', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_PELAJAR_SURABAYA_20261205', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261205', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261205', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNA_UMUM_20261205', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNA_UMUM_20261205', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261205', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261205', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261205', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261205', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNI_UMUM_20261206', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNI_UMUM_20261206', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_PELAJAR_SURABAYA_20261206', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_PELAJAR_SURABAYA_20261206', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261206', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261206', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNA_UMUM_20261206', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNA_UMUM_20261206', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261206', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261206', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261206', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261206', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNI_UMUM_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNI_UMUM_20261207', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_PELAJAR_SURABAYA_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_PELAJAR_SURABAYA_20261207', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_PELAJAR_NON_SURABAYA_20261207', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNA_UMUM_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNA_UMUM_20261207', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNA_PELAJAR_SURABAYA_20261207', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST005_WNA_PELAJAR_NON_SURABAYA_20261207', 'conditions', 'SRC_PORTAL_DETAIL_k0NoQOQB').
field_source('TAR_DEST006_WNI_UMUM_20261201', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261201').
field_source('TAR_DEST006_WNI_UMUM_20261201', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_PELAJAR_SURABAYA_20261201', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261201').
field_source('TAR_DEST006_PELAJAR_SURABAYA_20261201', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_PELAJAR_NON_SURABAYA_20261201', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261201').
field_source('TAR_DEST006_PELAJAR_NON_SURABAYA_20261201', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_WNA_UMUM_20261201', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261201').
field_source('TAR_DEST006_WNA_UMUM_20261201', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261201', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261201').
field_source('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261201', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261201', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261201').
field_source('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261201', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_WNI_UMUM_20261202', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261202').
field_source('TAR_DEST006_WNI_UMUM_20261202', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_PELAJAR_SURABAYA_20261202', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261202').
field_source('TAR_DEST006_PELAJAR_SURABAYA_20261202', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_PELAJAR_NON_SURABAYA_20261202', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261202').
field_source('TAR_DEST006_PELAJAR_NON_SURABAYA_20261202', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_WNA_UMUM_20261202', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261202').
field_source('TAR_DEST006_WNA_UMUM_20261202', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261202', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261202').
field_source('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261202', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261202', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261202').
field_source('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261202', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_WNI_UMUM_20261203', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261203').
field_source('TAR_DEST006_WNI_UMUM_20261203', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_PELAJAR_SURABAYA_20261203', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261203').
field_source('TAR_DEST006_PELAJAR_SURABAYA_20261203', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_PELAJAR_NON_SURABAYA_20261203', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261203').
field_source('TAR_DEST006_PELAJAR_NON_SURABAYA_20261203', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_WNA_UMUM_20261203', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261203').
field_source('TAR_DEST006_WNA_UMUM_20261203', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261203', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261203').
field_source('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261203', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261203', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261203').
field_source('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261203', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_WNI_UMUM_20261204', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261204').
field_source('TAR_DEST006_WNI_UMUM_20261204', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_PELAJAR_SURABAYA_20261204', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261204').
field_source('TAR_DEST006_PELAJAR_SURABAYA_20261204', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_PELAJAR_NON_SURABAYA_20261204', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261204').
field_source('TAR_DEST006_PELAJAR_NON_SURABAYA_20261204', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_WNA_UMUM_20261204', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261204').
field_source('TAR_DEST006_WNA_UMUM_20261204', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261204', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261204').
field_source('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261204', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261204', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261204').
field_source('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261204', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_WNI_UMUM_20261205', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261205').
field_source('TAR_DEST006_WNI_UMUM_20261205', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_PELAJAR_SURABAYA_20261205', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261205').
field_source('TAR_DEST006_PELAJAR_SURABAYA_20261205', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_PELAJAR_NON_SURABAYA_20261205', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261205').
field_source('TAR_DEST006_PELAJAR_NON_SURABAYA_20261205', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_WNA_UMUM_20261205', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261205').
field_source('TAR_DEST006_WNA_UMUM_20261205', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261205', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261205').
field_source('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261205', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261205', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261205').
field_source('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261205', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_WNI_UMUM_20261206', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261206').
field_source('TAR_DEST006_WNI_UMUM_20261206', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_PELAJAR_SURABAYA_20261206', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261206').
field_source('TAR_DEST006_PELAJAR_SURABAYA_20261206', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_PELAJAR_NON_SURABAYA_20261206', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261206').
field_source('TAR_DEST006_PELAJAR_NON_SURABAYA_20261206', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_WNA_UMUM_20261206', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261206').
field_source('TAR_DEST006_WNA_UMUM_20261206', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261206', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261206').
field_source('TAR_DEST006_WNA_PELAJAR_SURABAYA_20261206', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261206', 'amount_rp', 'SRC_PORTAL_API_RWv5k4ED_20261206').
field_source('TAR_DEST006_WNA_PELAJAR_NON_SURABAYA_20261206', 'conditions', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('TAR_DEST007_WNI_UMUM_20261201', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261201').
field_source('TAR_DEST007_WNI_UMUM_20261201', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_PELAJAR_SURABAYA_20261201', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261201').
field_source('TAR_DEST007_PELAJAR_SURABAYA_20261201', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261201', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261201').
field_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261201', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNA_UMUM_20261201', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261201').
field_source('TAR_DEST007_WNA_UMUM_20261201', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261201', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261201').
field_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261201', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261201', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261201').
field_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261201', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNI_UMUM_20261202', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261202').
field_source('TAR_DEST007_WNI_UMUM_20261202', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_PELAJAR_SURABAYA_20261202', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261202').
field_source('TAR_DEST007_PELAJAR_SURABAYA_20261202', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261202', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261202').
field_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261202', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNA_UMUM_20261202', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261202').
field_source('TAR_DEST007_WNA_UMUM_20261202', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261202', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261202').
field_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261202', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261202', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261202').
field_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261202', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNI_UMUM_20261203', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261203').
field_source('TAR_DEST007_WNI_UMUM_20261203', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_PELAJAR_SURABAYA_20261203', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261203').
field_source('TAR_DEST007_PELAJAR_SURABAYA_20261203', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261203', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261203').
field_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261203', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNA_UMUM_20261203', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261203').
field_source('TAR_DEST007_WNA_UMUM_20261203', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261203', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261203').
field_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261203', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261203', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261203').
field_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261203', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNI_UMUM_20261204', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261204').
field_source('TAR_DEST007_WNI_UMUM_20261204', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_PELAJAR_SURABAYA_20261204', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261204').
field_source('TAR_DEST007_PELAJAR_SURABAYA_20261204', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261204', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261204').
field_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261204', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNA_UMUM_20261204', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261204').
field_source('TAR_DEST007_WNA_UMUM_20261204', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261204', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261204').
field_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261204', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261204', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261204').
field_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261204', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNI_UMUM_20261205', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261205').
field_source('TAR_DEST007_WNI_UMUM_20261205', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_PELAJAR_SURABAYA_20261205', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261205').
field_source('TAR_DEST007_PELAJAR_SURABAYA_20261205', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261205', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261205').
field_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261205', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNA_UMUM_20261205', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261205').
field_source('TAR_DEST007_WNA_UMUM_20261205', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261205', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261205').
field_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261205', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261205', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261205').
field_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261205', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNI_UMUM_20261206', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261206').
field_source('TAR_DEST007_WNI_UMUM_20261206', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_PELAJAR_SURABAYA_20261206', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261206').
field_source('TAR_DEST007_PELAJAR_SURABAYA_20261206', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261206', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261206').
field_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261206', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNA_UMUM_20261206', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261206').
field_source('TAR_DEST007_WNA_UMUM_20261206', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261206', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261206').
field_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261206', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261206', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261206').
field_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261206', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNI_UMUM_20261207', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261207').
field_source('TAR_DEST007_WNI_UMUM_20261207', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_PELAJAR_SURABAYA_20261207', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261207').
field_source('TAR_DEST007_PELAJAR_SURABAYA_20261207', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261207', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261207').
field_source('TAR_DEST007_PELAJAR_NON_SURABAYA_20261207', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNA_UMUM_20261207', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261207').
field_source('TAR_DEST007_WNA_UMUM_20261207', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261207', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261207').
field_source('TAR_DEST007_WNA_PELAJAR_SURABAYA_20261207', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261207', 'amount_rp', 'SRC_PORTAL_API_Ykv7dNZ6_20261207').
field_source('TAR_DEST007_WNA_PELAJAR_NON_SURABAYA_20261207', 'conditions', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('TAR_DEST008_WNI_UMUM_20261201', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNI_UMUM_20261201', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_PELAJAR_SURABAYA_20261201', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_PELAJAR_SURABAYA_20261201', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261201', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261201', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNA_UMUM_20261201', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNA_UMUM_20261201', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261201', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261201', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261201', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261201', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNI_UMUM_20261202', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNI_UMUM_20261202', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_PELAJAR_SURABAYA_20261202', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_PELAJAR_SURABAYA_20261202', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261202', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261202', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNA_UMUM_20261202', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNA_UMUM_20261202', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261202', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261202', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261202', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261202', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNI_UMUM_20261203', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNI_UMUM_20261203', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_PELAJAR_SURABAYA_20261203', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_PELAJAR_SURABAYA_20261203', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261203', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261203', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNA_UMUM_20261203', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNA_UMUM_20261203', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261203', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261203', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261203', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261203', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNI_UMUM_20261204', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNI_UMUM_20261204', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_PELAJAR_SURABAYA_20261204', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_PELAJAR_SURABAYA_20261204', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261204', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261204', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNA_UMUM_20261204', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNA_UMUM_20261204', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261204', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261204', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261204', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261204', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNI_UMUM_20261205', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNI_UMUM_20261205', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_PELAJAR_SURABAYA_20261205', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_PELAJAR_SURABAYA_20261205', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261205', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261205', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNA_UMUM_20261205', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNA_UMUM_20261205', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261205', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261205', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261205', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261205', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNI_UMUM_20261206', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNI_UMUM_20261206', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_PELAJAR_SURABAYA_20261206', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_PELAJAR_SURABAYA_20261206', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261206', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261206', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNA_UMUM_20261206', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNA_UMUM_20261206', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261206', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261206', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261206', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261206', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNI_UMUM_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNI_UMUM_20261207', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_PELAJAR_SURABAYA_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_PELAJAR_SURABAYA_20261207', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_PELAJAR_NON_SURABAYA_20261207', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNA_UMUM_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNA_UMUM_20261207', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNA_PELAJAR_SURABAYA_20261207', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST008_WNA_PELAJAR_NON_SURABAYA_20261207', 'conditions', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('TAR_DEST009_WNI_UMUM_20261201', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261201').
field_source('TAR_DEST009_WNI_UMUM_20261201', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_PELAJAR_SURABAYA_20261201', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261201').
field_source('TAR_DEST009_PELAJAR_SURABAYA_20261201', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261201', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261201').
field_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261201', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNA_UMUM_20261201', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261201').
field_source('TAR_DEST009_WNA_UMUM_20261201', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261201', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261201').
field_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261201', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261201', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261201').
field_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261201', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNI_UMUM_20261202', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261202').
field_source('TAR_DEST009_WNI_UMUM_20261202', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_PELAJAR_SURABAYA_20261202', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261202').
field_source('TAR_DEST009_PELAJAR_SURABAYA_20261202', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261202', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261202').
field_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261202', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNA_UMUM_20261202', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261202').
field_source('TAR_DEST009_WNA_UMUM_20261202', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261202', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261202').
field_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261202', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261202', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261202').
field_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261202', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNI_UMUM_20261203', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261203').
field_source('TAR_DEST009_WNI_UMUM_20261203', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_PELAJAR_SURABAYA_20261203', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261203').
field_source('TAR_DEST009_PELAJAR_SURABAYA_20261203', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261203', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261203').
field_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261203', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNA_UMUM_20261203', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261203').
field_source('TAR_DEST009_WNA_UMUM_20261203', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261203', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261203').
field_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261203', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261203', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261203').
field_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261203', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNI_UMUM_20261204', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261204').
field_source('TAR_DEST009_WNI_UMUM_20261204', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_PELAJAR_SURABAYA_20261204', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261204').
field_source('TAR_DEST009_PELAJAR_SURABAYA_20261204', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261204', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261204').
field_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261204', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNA_UMUM_20261204', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261204').
field_source('TAR_DEST009_WNA_UMUM_20261204', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261204', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261204').
field_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261204', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261204', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261204').
field_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261204', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNI_UMUM_20261205', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261205').
field_source('TAR_DEST009_WNI_UMUM_20261205', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_PELAJAR_SURABAYA_20261205', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261205').
field_source('TAR_DEST009_PELAJAR_SURABAYA_20261205', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261205', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261205').
field_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261205', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNA_UMUM_20261205', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261205').
field_source('TAR_DEST009_WNA_UMUM_20261205', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261205', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261205').
field_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261205', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261205', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261205').
field_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261205', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNI_UMUM_20261206', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261206').
field_source('TAR_DEST009_WNI_UMUM_20261206', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_PELAJAR_SURABAYA_20261206', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261206').
field_source('TAR_DEST009_PELAJAR_SURABAYA_20261206', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261206', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261206').
field_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261206', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNA_UMUM_20261206', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261206').
field_source('TAR_DEST009_WNA_UMUM_20261206', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261206', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261206').
field_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261206', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261206', 'amount_rp', 'SRC_PORTAL_API_rn4dGN87_20261206').
field_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261206', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNI_UMUM_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST009_WNI_UMUM_20261207', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_PELAJAR_SURABAYA_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST009_PELAJAR_SURABAYA_20261207', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST009_PELAJAR_NON_SURABAYA_20261207', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNA_UMUM_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST009_WNA_UMUM_20261207', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST009_WNA_PELAJAR_SURABAYA_20261207', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST009_WNA_PELAJAR_NON_SURABAYA_20261207', 'conditions', 'SRC_PORTAL_DETAIL_rn4dGN87').
field_source('TAR_DEST010_WNI_UMUM_20261201', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST010_WNI_UMUM_20261201', 'conditions', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNI_UMUM_20261201', 'registration_notes', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNA_UMUM_20261201', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST010_WNA_UMUM_20261201', 'conditions', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNA_UMUM_20261201', 'registration_notes', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNI_UMUM_20261202', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST010_WNI_UMUM_20261202', 'conditions', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNI_UMUM_20261202', 'registration_notes', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNA_UMUM_20261202', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST010_WNA_UMUM_20261202', 'conditions', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNA_UMUM_20261202', 'registration_notes', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNI_UMUM_20261203', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST010_WNI_UMUM_20261203', 'conditions', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNI_UMUM_20261203', 'registration_notes', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNA_UMUM_20261203', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST010_WNA_UMUM_20261203', 'conditions', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNA_UMUM_20261203', 'registration_notes', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNI_UMUM_20261204', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST010_WNI_UMUM_20261204', 'conditions', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNI_UMUM_20261204', 'registration_notes', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNA_UMUM_20261204', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST010_WNA_UMUM_20261204', 'conditions', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNA_UMUM_20261204', 'registration_notes', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNI_UMUM_20261205', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST010_WNI_UMUM_20261205', 'conditions', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNI_UMUM_20261205', 'registration_notes', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNA_UMUM_20261205', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST010_WNA_UMUM_20261205', 'conditions', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNA_UMUM_20261205', 'registration_notes', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNI_UMUM_20261206', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST010_WNI_UMUM_20261206', 'conditions', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNI_UMUM_20261206', 'registration_notes', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNA_UMUM_20261206', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST010_WNA_UMUM_20261206', 'conditions', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNA_UMUM_20261206', 'registration_notes', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNI_UMUM_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST010_WNI_UMUM_20261207', 'conditions', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNI_UMUM_20261207', 'registration_notes', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNA_UMUM_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST010_WNA_UMUM_20261207', 'conditions', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST010_WNA_UMUM_20261207', 'registration_notes', 'SRC_PORTAL_DETAIL_yZNJ2Nal').
field_source('TAR_DEST011_WNI_UMUM_20261201', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST011_WNI_UMUM_20261201', 'conditions', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNI_UMUM_20261201', 'registration_notes', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNA_UMUM_20261201', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST011_WNA_UMUM_20261201', 'conditions', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNA_UMUM_20261201', 'registration_notes', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNI_UMUM_20261202', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST011_WNI_UMUM_20261202', 'conditions', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNI_UMUM_20261202', 'registration_notes', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNA_UMUM_20261202', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST011_WNA_UMUM_20261202', 'conditions', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNA_UMUM_20261202', 'registration_notes', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNI_UMUM_20261203', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST011_WNI_UMUM_20261203', 'conditions', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNI_UMUM_20261203', 'registration_notes', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNA_UMUM_20261203', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST011_WNA_UMUM_20261203', 'conditions', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNA_UMUM_20261203', 'registration_notes', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNI_UMUM_20261204', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST011_WNI_UMUM_20261204', 'conditions', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNI_UMUM_20261204', 'registration_notes', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNA_UMUM_20261204', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST011_WNA_UMUM_20261204', 'conditions', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNA_UMUM_20261204', 'registration_notes', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNI_UMUM_20261205', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST011_WNI_UMUM_20261205', 'conditions', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNI_UMUM_20261205', 'registration_notes', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNA_UMUM_20261205', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST011_WNA_UMUM_20261205', 'conditions', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNA_UMUM_20261205', 'registration_notes', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNI_UMUM_20261206', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST011_WNI_UMUM_20261206', 'conditions', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNI_UMUM_20261206', 'registration_notes', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNA_UMUM_20261206', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST011_WNA_UMUM_20261206', 'conditions', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNA_UMUM_20261206', 'registration_notes', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNI_UMUM_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST011_WNI_UMUM_20261207', 'conditions', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNI_UMUM_20261207', 'registration_notes', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNA_UMUM_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST011_WNA_UMUM_20261207', 'conditions', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST011_WNA_UMUM_20261207', 'registration_notes', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('TAR_DEST012_WNI_UMUM_20261201', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261201').
field_source('TAR_DEST012_WNI_UMUM_20261201', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_PELAJAR_SURABAYA_20261201', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261201').
field_source('TAR_DEST012_PELAJAR_SURABAYA_20261201', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261201', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261201').
field_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261201', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNA_UMUM_20261201', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261201').
field_source('TAR_DEST012_WNA_UMUM_20261201', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261201', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261201').
field_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261201', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261201', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261201').
field_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261201', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNI_UMUM_20261202', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261202').
field_source('TAR_DEST012_WNI_UMUM_20261202', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_PELAJAR_SURABAYA_20261202', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261202').
field_source('TAR_DEST012_PELAJAR_SURABAYA_20261202', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261202', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261202').
field_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261202', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNA_UMUM_20261202', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261202').
field_source('TAR_DEST012_WNA_UMUM_20261202', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261202', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261202').
field_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261202', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261202', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261202').
field_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261202', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNI_UMUM_20261203', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261203').
field_source('TAR_DEST012_WNI_UMUM_20261203', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_PELAJAR_SURABAYA_20261203', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261203').
field_source('TAR_DEST012_PELAJAR_SURABAYA_20261203', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261203', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261203').
field_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261203', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNA_UMUM_20261203', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261203').
field_source('TAR_DEST012_WNA_UMUM_20261203', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261203', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261203').
field_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261203', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261203', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261203').
field_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261203', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNI_UMUM_20261204', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261204').
field_source('TAR_DEST012_WNI_UMUM_20261204', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_PELAJAR_SURABAYA_20261204', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261204').
field_source('TAR_DEST012_PELAJAR_SURABAYA_20261204', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261204', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261204').
field_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261204', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNA_UMUM_20261204', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261204').
field_source('TAR_DEST012_WNA_UMUM_20261204', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261204', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261204').
field_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261204', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261204', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261204').
field_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261204', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNI_UMUM_20261205', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261205').
field_source('TAR_DEST012_WNI_UMUM_20261205', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_PELAJAR_SURABAYA_20261205', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261205').
field_source('TAR_DEST012_PELAJAR_SURABAYA_20261205', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261205', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261205').
field_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261205', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNA_UMUM_20261205', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261205').
field_source('TAR_DEST012_WNA_UMUM_20261205', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261205', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261205').
field_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261205', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261205', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261205').
field_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261205', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNI_UMUM_20261206', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261206').
field_source('TAR_DEST012_WNI_UMUM_20261206', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_PELAJAR_SURABAYA_20261206', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261206').
field_source('TAR_DEST012_PELAJAR_SURABAYA_20261206', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261206', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261206').
field_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261206', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNA_UMUM_20261206', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261206').
field_source('TAR_DEST012_WNA_UMUM_20261206', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261206', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261206').
field_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261206', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261206', 'amount_rp', 'SRC_PORTAL_API_0gv2ZvxQ_20261206').
field_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261206', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNI_UMUM_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST012_WNI_UMUM_20261207', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_PELAJAR_SURABAYA_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST012_PELAJAR_SURABAYA_20261207', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST012_PELAJAR_NON_SURABAYA_20261207', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNA_UMUM_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST012_WNA_UMUM_20261207', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST012_WNA_PELAJAR_SURABAYA_20261207', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST012_WNA_PELAJAR_NON_SURABAYA_20261207', 'conditions', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('TAR_DEST013_WNI_DEWASA_20261201', 'amount_rp', 'SRC_PORTAL_API_pXvWxNEm_20261201').
field_source('TAR_DEST013_WNI_DEWASA_20261201', 'conditions', 'SRC_PORTAL_DETAIL_pXvWxNEm').
field_source('TAR_DEST013_WNA_DEWASA_20261201', 'amount_rp', 'SRC_PORTAL_API_pXvWxNEm_20261201').
field_source('TAR_DEST013_WNA_DEWASA_20261201', 'conditions', 'SRC_PORTAL_DETAIL_pXvWxNEm').
field_source('TAR_DEST013_WNI_DEWASA_20261202', 'amount_rp', 'SRC_PORTAL_API_pXvWxNEm_20261202').
field_source('TAR_DEST013_WNI_DEWASA_20261202', 'conditions', 'SRC_PORTAL_DETAIL_pXvWxNEm').
field_source('TAR_DEST013_WNA_DEWASA_20261202', 'amount_rp', 'SRC_PORTAL_API_pXvWxNEm_20261202').
field_source('TAR_DEST013_WNA_DEWASA_20261202', 'conditions', 'SRC_PORTAL_DETAIL_pXvWxNEm').
field_source('TAR_DEST013_WNI_DEWASA_20261203', 'amount_rp', 'SRC_PORTAL_API_pXvWxNEm_20261203').
field_source('TAR_DEST013_WNI_DEWASA_20261203', 'conditions', 'SRC_PORTAL_DETAIL_pXvWxNEm').
field_source('TAR_DEST013_WNA_DEWASA_20261203', 'amount_rp', 'SRC_PORTAL_API_pXvWxNEm_20261203').
field_source('TAR_DEST013_WNA_DEWASA_20261203', 'conditions', 'SRC_PORTAL_DETAIL_pXvWxNEm').
field_source('TAR_DEST013_WNI_DEWASA_20261204', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST013_WNI_DEWASA_20261204', 'conditions', 'SRC_PORTAL_DETAIL_pXvWxNEm').
field_source('TAR_DEST013_WNA_DEWASA_20261204', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST013_WNA_DEWASA_20261204', 'conditions', 'SRC_PORTAL_DETAIL_pXvWxNEm').
field_source('TAR_DEST013_WNI_DEWASA_20261205', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST013_WNI_DEWASA_20261205', 'conditions', 'SRC_PORTAL_DETAIL_pXvWxNEm').
field_source('TAR_DEST013_WNA_DEWASA_20261205', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST013_WNA_DEWASA_20261205', 'conditions', 'SRC_PORTAL_DETAIL_pXvWxNEm').
field_source('TAR_DEST013_WNI_DEWASA_20261206', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST013_WNI_DEWASA_20261206', 'conditions', 'SRC_PORTAL_DETAIL_pXvWxNEm').
field_source('TAR_DEST013_WNA_DEWASA_20261206', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST013_WNA_DEWASA_20261206', 'conditions', 'SRC_PORTAL_DETAIL_pXvWxNEm').
field_source('TAR_DEST013_WNI_DEWASA_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST013_WNI_DEWASA_20261207', 'conditions', 'SRC_PORTAL_DETAIL_pXvWxNEm').
field_source('TAR_DEST013_WNA_DEWASA_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST013_WNA_DEWASA_20261207', 'conditions', 'SRC_PORTAL_DETAIL_pXvWxNEm').
field_source('TAR_DEST013_WNI_ANAK_20261201', 'amount_rp', 'SRC_PORTAL_API_q240eO15_20261201').
field_source('TAR_DEST013_WNI_ANAK_20261201', 'conditions', 'SRC_PORTAL_DETAIL_q240eO15').
field_source('TAR_DEST013_WNA_ANAK_20261201', 'amount_rp', 'SRC_PORTAL_API_q240eO15_20261201').
field_source('TAR_DEST013_WNA_ANAK_20261201', 'conditions', 'SRC_PORTAL_DETAIL_q240eO15').
field_source('TAR_DEST013_WNI_ANAK_20261202', 'amount_rp', 'SRC_PORTAL_API_q240eO15_20261202').
field_source('TAR_DEST013_WNI_ANAK_20261202', 'conditions', 'SRC_PORTAL_DETAIL_q240eO15').
field_source('TAR_DEST013_WNA_ANAK_20261202', 'amount_rp', 'SRC_PORTAL_API_q240eO15_20261202').
field_source('TAR_DEST013_WNA_ANAK_20261202', 'conditions', 'SRC_PORTAL_DETAIL_q240eO15').
field_source('TAR_DEST013_WNI_ANAK_20261203', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST013_WNI_ANAK_20261203', 'conditions', 'SRC_PORTAL_DETAIL_q240eO15').
field_source('TAR_DEST013_WNA_ANAK_20261203', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST013_WNA_ANAK_20261203', 'conditions', 'SRC_PORTAL_DETAIL_q240eO15').
field_source('TAR_DEST013_WNI_ANAK_20261204', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST013_WNI_ANAK_20261204', 'conditions', 'SRC_PORTAL_DETAIL_q240eO15').
field_source('TAR_DEST013_WNA_ANAK_20261204', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST013_WNA_ANAK_20261204', 'conditions', 'SRC_PORTAL_DETAIL_q240eO15').
field_source('TAR_DEST013_WNI_ANAK_20261205', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST013_WNI_ANAK_20261205', 'conditions', 'SRC_PORTAL_DETAIL_q240eO15').
field_source('TAR_DEST013_WNA_ANAK_20261205', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST013_WNA_ANAK_20261205', 'conditions', 'SRC_PORTAL_DETAIL_q240eO15').
field_source('TAR_DEST013_WNI_ANAK_20261206', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST013_WNI_ANAK_20261206', 'conditions', 'SRC_PORTAL_DETAIL_q240eO15').
field_source('TAR_DEST013_WNA_ANAK_20261206', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST013_WNA_ANAK_20261206', 'conditions', 'SRC_PORTAL_DETAIL_q240eO15').
field_source('TAR_DEST013_WNI_ANAK_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST013_WNI_ANAK_20261207', 'conditions', 'SRC_PORTAL_DETAIL_q240eO15').
field_source('TAR_DEST013_WNA_ANAK_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST013_WNA_ANAK_20261207', 'conditions', 'SRC_PORTAL_DETAIL_q240eO15').
field_source('TAR_DEST003_WNI_UMUM_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST003_WNI_UMUM_20261207', 'conditions', 'SRC013').
field_source('TAR_DEST003_PELAJAR_SURABAYA_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST003_PELAJAR_SURABAYA_20261207', 'conditions', 'SRC013').
field_source('TAR_DEST003_PELAJAR_NON_SURABAYA_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST003_PELAJAR_NON_SURABAYA_20261207', 'conditions', 'SRC013').
field_source('TAR_DEST003_WNA_UMUM_20261207', 'amount_rp', 'SRC_PORTAL_PRICE_20261201').
field_source('TAR_DEST003_WNA_UMUM_20261207', 'conditions', 'SRC013').
