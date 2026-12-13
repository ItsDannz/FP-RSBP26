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
source('SRC_KEMENPAR_KULINER_20261205', 'resmi', 'https://kemenpar.go.id/berita/8-kuliner-khas-surabaya-yang-wajib-dicoba-saat-berkunjung-ke-kota-pahlawan', '2026-12-13', 'terverifikasi_halaman_resmi').
source('SRC_DLU_KULINER_20261205', 'komunitas', 'https://dlu.co.id/event-promotion/wisata-kuliner-surabaya-yang-wajib-dicoba/', '2026-12-13', 'arsip_html_pengguna').
source('SRC_TRAVELOKA_KULINER_20261205', 'komunitas', 'https://www.traveloka.com/id-id/explore/culinary/makanan-viral-di-surabaya-terbaru-acc/320098', '2026-12-13', 'bukti_tangkapan_browser').
source('SRC_TRAVELOKA_KULINER_TEXT_20261205', 'komunitas', 'https://www.traveloka.com/id-id/explore/culinary/makanan-viral-di-surabaya-terbaru-acc/320098', '2026-12-13', 'bukti_tangkapan_browser').
source('SRC_DISCOVERASR_KULINER_20261205', 'komunitas', 'https://www.discoverasr.com/id/destinations/indonesia/surabaya/tiga-belas-wisata-kuliner-malam-di-surabaya', '2026-12-13', 'terverifikasi_halaman_web').
source('SRC_ASUMSI_SLOT_KULINER_20261205', 'asumsi', unknown, '2026-12-05', 'asumsi_model_tim').
source('SRC_ASUMSI_TARIF_KULINER_20261205', 'asumsi', unknown, '2026-12-05', 'asumsi_model_tim').
source('SRC_GMAPS_DEST001_DEST002_ABOUT_20261205', 'komunitas', 'https://www.google.com/maps/place/Monumen+Tugu+Pahlawan+dan+Museum+Sepuluh+Nopember+Surabaya/@-7.2455497,112.7352931,17z/data=!4m7!3m6!1s0x2dd7f93fc001bc5d:0x110e38d8a6c23fbe!8m2!3d-7.245555!4d112.7378627!10e1!16s%2Fg%2F11f01txlq2', '2026-12-13', 'terverifikasi_snapshot_20261213').
source('SRC_GMAPS_DEST001_DEST002_MUSHOLA_20261205', 'komunitas', 'https://www.google.com/maps/place/Monumen+Tugu+Pahlawan+dan+Museum+Sepuluh+Nopember+Surabaya/@-7.2455497,112.7352931,17z/data=!4m7!3m6!1s0x2dd7f93fc001bc5d:0x110e38d8a6c23fbe!8m2!3d-7.245555!4d112.7378627!10e1!16s%2Fg%2F11f01txlq2', '2026-12-13', 'terverifikasi_snapshot_20261213').
source('SRC_GMAPS_DEST003_ABOUT_20261205', 'komunitas', 'https://www.google.com/maps/place/Siola+Surabaya+Museum/@-7.256291,112.735,17z/data=!4m7!3m6!1s0x2dd7f942c75df75b:0xc57e15b6db89588b!8m2!3d-7.2562963!4d112.7375696!10e1!16s%2Fg%2F1pzsyxbxv', '2026-12-13', 'terverifikasi_snapshot_20261213').
source('SRC_GMAPS_DEST003_MUSHOLA_20261205', 'komunitas', 'https://www.google.com/maps/place/Siola+Surabaya+Museum/@-7.256291,112.735,17z/data=!4m7!3m6!1s0x2dd7f942c75df75b:0xc57e15b6db89588b!8m2!3d-7.2562963!4d112.7375696!10e1!16s%2Fg%2F1pzsyxbxv', '2026-12-13', 'terverifikasi_snapshot_20261213').
source('SRC_GMAPS_DEST005_ABOUT_20261205', 'komunitas', 'https://www.google.com/maps/place/Museum+Dr.+Soetomo/@-7.2507478,112.7354098,17z/data=!4m7!3m6!1s0x2dd7f9410727e011:0x544b9a3d7ee4bfc9!8m2!3d-7.2507478!4d112.7354098!10e1!16s%2Fg%2F1hc94p_jk', '2026-12-13', 'terverifikasi_snapshot_20261213').
source('SRC_GMAPS_DEST005_ANAK_20261205', 'komunitas', 'https://www.google.com/maps/place/Museum+Dr.+Soetomo/@-7.2507478,112.7354098,17z/data=!4m7!3m6!1s0x2dd7f9410727e011:0x544b9a3d7ee4bfc9!8m2!3d-7.2507478!4d112.7354098!10e1!16s%2Fg%2F1hc94p_jk', '2026-12-13', 'terverifikasi_snapshot_20261213').
source('SRC_GMAPS_DEST006_ABOUT_20261205', 'komunitas', 'https://www.google.com/maps/place/Museum+Pendidikan+Surabaya/@-7.2561911,112.7429998,17z/data=!4m7!3m6!1s0x2dd7f9308aaf797d:0xde33a60013bfd725!8m2!3d-7.2561911!4d112.7429998!10e1!16s%2Fg%2F11fpsm5l6n', '2026-12-13', 'terverifikasi_snapshot_20261213').
source('SRC_GMAPS_DEST006_MUSHOLA_20261205', 'komunitas', 'https://www.google.com/maps/place/Museum+Pendidikan+Surabaya/@-7.2561911,112.7429998,17z/data=!4m7!3m6!1s0x2dd7f9308aaf797d:0xde33a60013bfd725!8m2!3d-7.2561911!4d112.7429998!10e1!16s%2Fg%2F11fpsm5l6n', '2026-12-13', 'terverifikasi_snapshot_20261213').
source('SRC_GMAPS_DEST006_RAMAH_ANAK_20261205', 'komunitas', 'https://www.google.com/maps/place/Museum+Pendidikan+Surabaya/@-7.2561911,112.7429998,17z/data=!4m7!3m6!1s0x2dd7f9308aaf797d:0xde33a60013bfd725!8m2!3d-7.2561911!4d112.7429998!10e1!16s%2Fg%2F11fpsm5l6n', '2026-12-13', 'terverifikasi_snapshot_20261213').
source('SRC_GMAPS_DEST007_ABOUT_20261205', 'komunitas', 'https://www.google.com/maps/place/Museum+H.+O.+S.+Tjokroaminoto/@-7.2525006,112.7377711,17z/data=!4m7!3m6!1s0x2dd7f9b178b9c013:0x58f9a33cc4dce09e!8m2!3d-7.2525006!4d112.7377711!10e1!16s%2Fg%2F11b6b9tjng', '2026-12-13', 'terverifikasi_snapshot_20261213').
source('SRC_GMAPS_DEST008_ABOUT_20261205', 'komunitas', 'https://www.google.com/maps/place/Rumah+Wafat+Wage+Rudolf+Supratman/@-7.2506301,112.7511999,17z/data=!4m8!3m7!1s0x2dd7f90a58b20643:0x228668e7ab001bd!8m2!3d-7.2506354!4d112.7537695!9m1!1b1!16s%2Fg%2F11fk1jxcqh', '2026-12-13', 'terverifikasi_snapshot_20261213').
source('SRC_GMAPS_DEST008_MUSHOLA_20261205', 'komunitas', 'https://www.google.com/maps/place/Rumah+Wafat+Wage+Rudolf+Supratman/@-7.2506301,112.7511999,17z/data=!4m8!3m7!1s0x2dd7f90a58b20643:0x228668e7ab001bd!8m2!3d-7.2506354!4d112.7537695!9m1!1b1!16s%2Fg%2F11fk1jxcqh', '2026-12-13', 'terverifikasi_snapshot_20261213').
source('SRC_GMAPS_DEST009_ABOUT_20261205', 'komunitas', 'https://www.google.com/maps/place/Museum+Olahraga+Surabaya/@-7.2867912,112.7284973,17z/data=!4m8!3m7!1s0x2dd7fb4ee430e3ab:0x79f8833b1326b969!8m2!3d-7.2867965!4d112.7310669!9m1!1b1!16s%2Fg%2F11rfdk4_56', '2026-12-13', 'terverifikasi_snapshot_20261213').
source('SRC_GMAPS_DEST010_ABOUT_20261205', 'komunitas', 'https://www.google.com/maps/place/Alun+-+Alun+Surabaya/@-7.2638268,112.7430721,17z/data=!4m12!1m2!2m1!1sAlun-Alun+Surabaya+Balai+Pemuda!3m8!1s0x2dd7f92cdeef8595:0xd38a95482769b82c!8m2!3d-7.2642809!4d112.7455301!9m1!1b1!16s%2Fg%2F11kn291r80', '2026-12-13', 'terverifikasi_snapshot_20261213').
source('SRC_GMAPS_DEST010_MASJID_20261205', 'komunitas', 'https://www.google.com/maps/search/Alun-Alun+Surabaya+Balai+Pemuda/@-7.2642809,112.7455301,17z', '2026-12-13', 'terverifikasi_snapshot_20261213').
source('SRC_GMAPS_DEST011_KALIMAS_ABOUT_20261205', 'komunitas', 'https://www.google.com/maps/place/Kalimas+Boat+Tour/data=!4m7!3m6!1s0x2dd7f9b444e7c3e7:0x3edf6db2144b5416!8m2!3d-7.2622758!4d112.743619!16s%2Fg%2F11tp6c2d8w!19sChIJ58PnRLT51y0RFlRLFLJt3z4?authuser=0&hl=en&g_ep=EgoyMDI2MTIwOS4wIJJjKgBIAVAD&rclk=1', '2026-12-13', 'terverifikasi_snapshot_20261213').
source('SRC_GMAPS_DEST011_KALIMAS_MUSHOLA_20261205', 'komunitas', 'https://www.google.com/maps/place/Kalimas+Boat+Tour/data=!4m7!3m6!1s0x2dd7f9b444e7c3e7:0x3edf6db2144b5416!8m2!3d-7.2622758!4d112.743619!16s%2Fg%2F11tp6c2d8w!19sChIJ58PnRLT51y0RFlRLFLJt3z4?authuser=0&hl=en&g_ep=EgoyMDI2MTIwOS4wIJJjKgBIAVAD&rclk=1', '2026-12-13', 'perlu_verifikasi_ulang').
source('SRC_GMAPS_DEST011_TAMAN_PRESTASI_ABOUT_20261205', 'komunitas', 'https://www.google.com/maps/place/Taman+Prestasi+Surabaya/data=!4m7!3m6!1s0x2dd7f966cbf14633:0xa3125b26dcc2d9ea!8m2!3d-7.2614722!4d112.7428284!16s%2Fg%2F11bxfw7cgj!19sChIJM0bxy2b51y0R6tnC3CZbEqM?authuser=0&hl=en&g_ep=EgoyMDI2MTIwOS4wIJJjKgBIAVAD&rclk=1', '2026-12-13', 'terverifikasi_snapshot_20261213').
source('SRC_GMAPS_DEST011_TAMAN_PRESTASI_MUSHOLA_20261205', 'komunitas', 'https://www.google.com/maps/place/Taman+Prestasi+Surabaya/data=!4m7!3m6!1s0x2dd7f966cbf14633:0xa3125b26dcc2d9ea!8m2!3d-7.2614722!4d112.7428284!16s%2Fg%2F11bxfw7cgj!19sChIJM0bxy2b51y0R6tnC3CZbEqM?authuser=0&hl=en&g_ep=EgoyMDI2MTIwOS4wIJJjKgBIAVAD&rclk=1', '2026-12-13', 'terverifikasi_snapshot_20261213').
source('SRC_GMAPS_DEST012_ABOUT_20261205', 'komunitas', 'https://www.google.com/maps/place/Tempat+Kelahiran+Soekarno/@-7.250866,112.740653,17z/data=!3m1!4b1!4m6!3m5!1s0x2dd7f96a3e4608a1:0x8b3eb286ba34d8a4!8m2!3d-7.250866!4d112.740653!16s%2Fg%2F11gdkpggks', '2026-12-13', 'terverifikasi_snapshot_20261213').
source('SRC_GMAPS_DEST012_KIDS_20261205', 'komunitas', 'https://www.google.com/maps/place/Tempat+Kelahiran+Soekarno/@-7.250866,112.740653,17z/data=!3m1!4b1!4m6!3m5!1s0x2dd7f96a3e4608a1:0x8b3eb286ba34d8a4!8m2!3d-7.250866!4d112.740653!16s%2Fg%2F11gdkpggks', '2026-12-13', 'terverifikasi_snapshot_20261213').
source('SRC_GMAPS_DEST013_ABOUT_20261205', 'komunitas', 'https://www.google.com/maps/place/Jambangan+Swimming+Pool/@-7.3198122,112.7187174,17z/data=!4m8!3m7!1s0x2dd7fb0490ad93cb:0xa8afdc482d85f157!8m2!3d-7.3198122!4d112.7187174!9m1!1b1!16s%2Fg%2F11j91p6fqh', '2026-12-13', 'terverifikasi_snapshot_20261213').
source('SRC_GMAPS_DEST013_MUSHOLA_20261205', 'komunitas', 'https://www.google.com/maps/place/Jambangan+Swimming+Pool/@-7.3198122,112.7187174,17z/data=!4m8!3m7!1s0x2dd7fb0490ad93cb:0xa8afdc482d85f157!8m2!3d-7.3198122!4d112.7187174!9m1!1b1!16s%2Fg%2F11j91p6fqh', '2026-12-13', 'perlu_verifikasi_ulang').
source('SRC_GMAPS_DEST013_OUTDOOR_20261205', 'komunitas', 'https://www.google.com/maps/place/Jambangan+Swimming+Pool/@-7.3198122,112.7187174,17z/data=!4m8!3m7!1s0x2dd7fb0490ad93cb:0xa8afdc482d85f157!8m2!3d-7.3198122!4d112.7187174!9m1!1b1!16s%2Fg%2F11j91p6fqh', '2026-12-13', 'terverifikasi_snapshot_20261213').
source('SRC_GMAPS_DEST014_ABOUT_TOP_20261205', 'komunitas', 'https://www.google.com/maps/place/Soto+Ayam+Lamongan+CAK+HAR/@-7.2927231,112.7797083,17z/data=!4m11!1m2!2m1!1sSoto+Ayam+Lamongan+Cak+Har+Surabaya!3m7!1s0x2dd7fa5caf3a40dd:0xaab82c00cb0d97d7!8m2!3d-7.2957171!4d112.7813592!10e1!16s%2Fg%2F11b6v0lymf', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST014_ABOUT_BOT_20261205', 'komunitas', 'https://www.google.com/maps/place/Soto+Ayam+Lamongan+CAK+HAR/@-7.2927231,112.7797083,17z/data=!4m11!1m2!2m1!1sSoto+Ayam+Lamongan+Cak+Har+Surabaya!3m7!1s0x2dd7fa5caf3a40dd:0xaab82c00cb0d97d7!8m2!3d-7.2957171!4d112.7813592!10e1!16s%2Fg%2F11b6v0lymf', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST014_MUSHOLA_20261205', 'komunitas', 'https://www.google.com/maps/place/Soto+Ayam+Lamongan+CAK+HAR/@-7.2927231,112.7797083,17z/data=!4m11!1m2!2m1!1sSoto+Ayam+Lamongan+Cak+Har+Surabaya!3m7!1s0x2dd7fa5caf3a40dd:0xaab82c00cb0d97d7!8m2!3d-7.2957171!4d112.7813592!10e1!16s%2Fg%2F11b6v0lymf', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST015_ABOUT_TOP_20261205', 'komunitas', 'https://www.google.com/maps/place/Nasi+Cumi+Pasar+Atom+Ibu+Atun/@-7.2406074,112.7436269,17z/data=!4m7!3m6!1s0x2dd7f916c0386219:0x6208b23019ab88c5!8m2!3d-7.2406074!4d112.7436269!10e1!16s%2Fg%2F11b6d75vkh', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST015_ABOUT_BOT_20261205', 'komunitas', 'https://www.google.com/maps/place/Nasi+Cumi+Pasar+Atom+Ibu+Atun/@-7.2406074,112.7436269,17z/data=!4m7!3m6!1s0x2dd7f916c0386219:0x6208b23019ab88c5!8m2!3d-7.2406074!4d112.7436269!10e1!16s%2Fg%2F11b6d75vkh', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST016_ABOUT_20261205', 'komunitas', 'https://www.google.com/maps/place/Rawon+Kalkulator/@-7.2918496,112.7401047,17z/data=!4m7!3m6!1s0x2dd7fbbe23d5a7e1:0xd3486fa5af94b650!8m2!3d-7.2918496!4d112.7401047!10e1!16s%2Fg%2F1pzrq3qkb', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST016_MUSHOLA_20261205', 'komunitas', 'https://www.google.com/maps/place/Rawon+Kalkulator/@-7.2918496,112.7401047,17z/data=!4m7!3m6!1s0x2dd7fbbe23d5a7e1:0xd3486fa5af94b650!8m2!3d-7.2918496!4d112.7401047!10e1!16s%2Fg%2F1pzrq3qkb', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST017_ABOUT_TOP_20261205', 'komunitas', 'https://www.google.com/maps/place/Rawon+Setan+-+Embong+Malang/@-7.2590943,112.7330285,17z/data=!4m11!1m2!2m1!1sRawon+Setan+Mbak+Endang+Embong+Malang+Surabaya!3m7!1s0x2dd7f9675f5ab153:0xd7718efb5cb01015!8m2!3d-7.2590943!4d112.7352172!10e1!16s%2Fg%2F1hm1z3ll5', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST017_ABOUT_BOT_20261205', 'komunitas', 'https://www.google.com/maps/place/Rawon+Setan+-+Embong+Malang/@-7.2590943,112.7330285,17z/data=!4m11!1m2!2m1!1sRawon+Setan+Mbak+Endang+Embong+Malang+Surabaya!3m7!1s0x2dd7f9675f5ab153:0xd7718efb5cb01015!8m2!3d-7.2590943!4d112.7352172!10e1!16s%2Fg%2F1hm1z3ll5', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST017_MUSHOLA_20261205', 'komunitas', 'https://www.google.com/maps/place/Rawon+Setan+-+Embong+Malang/@-7.2590943,112.7330285,17z/data=!4m11!1m2!2m1!1sRawon+Setan+Mbak+Endang+Embong+Malang+Surabaya!3m7!1s0x2dd7f9675f5ab153:0xd7718efb5cb01015!8m2!3d-7.2590943!4d112.7352172!10e1!16s%2Fg%2F1hm1z3ll5', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST018_ABOUT_TOP_20261205', 'komunitas', 'https://www.google.com/maps/place/Sego+Sambel+Mak+Yeye/@-7.3013703,112.7380496,17z/data=!4m7!3m6!1s0x2dd7fb98a0bb520d:0x1aabc304682113bc!8m2!3d-7.3013703!4d112.7380496!10e1!16s%2Fg%2F11bytv2579', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST018_ABOUT_BOT_20261205', 'komunitas', 'https://www.google.com/maps/place/Sego+Sambel+Mak+Yeye/@-7.3013703,112.7380496,17z/data=!4m7!3m6!1s0x2dd7fb98a0bb520d:0x1aabc304682113bc!8m2!3d-7.3013703!4d112.7380496!10e1!16s%2Fg%2F11bytv2579', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST019_RINGKASAN_20261205', 'komunitas', 'https://www.google.com/maps/place/Bebek+Sinjay+Kaza+Mall/@-7.248395,112.7585147,17z/data=!3m7!1s0x2dd7f90069ebd1e7:0x369923e918e18e6c!8m2!3d-7.248395!4d112.7585147!16s%2Fg%2F11zdbw9h88', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST019_ULASAN_20261205', 'komunitas', 'https://www.google.com/maps/place/Bebek+Sinjay+Kaza+Mall/@-7.248395,112.7585147,17z/data=!3m7!1s0x2dd7f90069ebd1e7:0x369923e918e18e6c!8m2!3d-7.248395!4d112.7585147!16s%2Fg%2F11zdbw9h88', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST020_ABOUT_TOP_20261205', 'komunitas', 'https://www.google.com/maps/place/Sate+Kelopo+Ondomohen+Bu+Asih/@-7.2601075,112.7442245,17z/data=!3m1!4b1!4m6!3m5!1s0x2dd7f96423a1d5af:0xc7570172dd94b50c!8m2!3d-7.2601075!4d112.7442245!16s%2Fg%2F11b6djmjp3', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST020_ABOUT_BOT_20261205', 'komunitas', 'https://www.google.com/maps/place/Sate+Kelopo+Ondomohen+Bu+Asih/@-7.2601075,112.7442245,17z/data=!3m1!4b1!4m6!3m5!1s0x2dd7f96423a1d5af:0xc7570172dd94b50c!8m2!3d-7.2601075!4d112.7442245!16s%2Fg%2F11b6djmjp3', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST020_MUSHOLA_20261205', 'komunitas', 'https://www.google.com/maps/place/Sate+Kelopo+Ondomohen+Bu+Asih/@-7.2601075,112.7442245,17z/data=!3m1!4b1!4m6!3m5!1s0x2dd7f96423a1d5af:0xc7570172dd94b50c!8m2!3d-7.2601075!4d112.7442245!16s%2Fg%2F11b6djmjp3', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST021_HOURS_20261205', 'komunitas', 'https://www.google.com/maps/place/LONTONG+BALAP+PAK+GENDUT+PKL+SURABAYA/@-7.2560033,112.7316158,17z/data=!4m10!1m2!2m1!1sLontong+Balap+Asli+Pak+Gendut+Jl.+Kranggan+No.+60,+Surabaya!3m6!1s0x2dd7f9f44fff6a47:0x715b863c22ef94eb!8m2!3d-7.2560633!4d112.7315719!16s%2Fg%2F11cfgh64_', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST021_ABOUT_20261205', 'komunitas', 'https://www.google.com/maps/place/LONTONG+BALAP+PAK+GENDUT+PKL+SURABAYA/@-7.2560033,112.7316158,17z/data=!4m10!1m2!2m1!1sLontong+Balap+Asli+Pak+Gendut+Jl.+Kranggan+No.+60,+Surabaya!3m6!1s0x2dd7f9f44fff6a47:0x715b863c22ef94eb!8m2!3d-7.2560633!4d112.7315719!16s%2Fg%2F11cfgh64_', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST022_ABOUT_TOP_20261205', 'komunitas', 'https://www.google.com/maps/place/Rujak+Cingur+Delta+(Kayoon)/@-7.269714,112.7466191,17z/data=!3m1!4b1!4m6!3m5!1s0x2dd7fbdc69701efd:0xd98b0b09fe3a4b16!8m2!3d-7.269714!4d112.7466191!16s%2Fg%2F1hm3j9r27', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST022_ABOUT_BOT_20261205', 'komunitas', 'https://www.google.com/maps/place/Rujak+Cingur+Delta+(Kayoon)/@-7.269714,112.7466191,17z/data=!3m1!4b1!4m6!3m5!1s0x2dd7fbdc69701efd:0xd98b0b09fe3a4b16!8m2!3d-7.269714!4d112.7466191!16s%2Fg%2F1hm3j9r27', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST023_ABOUT_TOP_20261205', 'komunitas', 'https://www.google.com/maps/place/Depot+Bu+Rudy+Dharmahusada/@-7.2674503,112.7700431,17z/data=!4m7!3m6!1s0x2dd7f9fdfa4dc9cd:0x73513935dae2989e!8m2!3d-7.2674503!4d112.7700431!10e1!16s%2Fg%2F1hd_3mf8w', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST023_ABOUT_BOT_20261205', 'komunitas', 'https://www.google.com/maps/place/Depot+Bu+Rudy+Dharmahusada/@-7.2674503,112.7700431,17z/data=!4m7!3m6!1s0x2dd7f9fdfa4dc9cd:0x73513935dae2989e!8m2!3d-7.2674503!4d112.7700431!10e1!16s%2Fg%2F1hd_3mf8w', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST023_MUSHOLA_20261205', 'komunitas', 'https://www.google.com/maps/place/Depot+Bu+Rudy+Dharmahusada/@-7.2674503,112.7700431,17z/data=!4m7!3m6!1s0x2dd7f9fdfa4dc9cd:0x73513935dae2989e!8m2!3d-7.2674503!4d112.7700431!10e1!16s%2Fg%2F1hd_3mf8w', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST023_KURSI_RODA_20261205', 'komunitas', 'https://www.google.com/maps/place/Depot+Bu+Rudy+Dharmahusada/@-7.2674503,112.7700431,17z/data=!4m7!3m6!1s0x2dd7f9fdfa4dc9cd:0x73513935dae2989e!8m2!3d-7.2674503!4d112.7700431!10e1!16s%2Fg%2F1hd_3mf8w', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST024_ABOUT_TOP_20261205', 'komunitas', 'https://www.google.com/maps/place/Zangrandi+Ice+Cream+-+Yos+Sudarso/@-7.2634139,112.7461219,17z/data=!4m7!3m6!1s0x2dd7f963c5e023b5:0x1c6d9f1e4bb8fbbb!8m2!3d-7.2634139!4d112.7461219!10e1!16s%2Fg%2F1hc15fzln', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST024_ABOUT_BOT_20261205', 'komunitas', 'https://www.google.com/maps/place/Zangrandi+Ice+Cream+-+Yos+Sudarso/@-7.2634139,112.7461219,17z/data=!4m7!3m6!1s0x2dd7f963c5e023b5:0x1c6d9f1e4bb8fbbb!8m2!3d-7.2634139!4d112.7461219!10e1!16s%2Fg%2F1hc15fzln', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST024_MUSHOLA_20261205', 'komunitas', 'https://www.google.com/maps/place/Zangrandi+Ice+Cream+-+Yos+Sudarso/@-7.2634139,112.7461219,17z/data=!4m7!3m6!1s0x2dd7f963c5e023b5:0x1c6d9f1e4bb8fbbb!8m2!3d-7.2634139!4d112.7461219!10e1!16s%2Fg%2F1hc15fzln', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST025_ABOUT_TOP_20261205', 'komunitas', 'https://www.google.com/maps/place/Bebek+Goreng+Purnama+%22Asli%22/@-7.2786158,112.7389964,16z/data=!4m11!1m2!2m1!1sBebek+Purnama+Jl.+Dinoyo+No.+4+Surabaya!3m7!1s0x2dd7fbc3134f6d9b:0x6d12f0d35cb328bc!8m2!3d-7.2786158!4d112.7433738!10e1!16s%2Fg%2F11cst07kpb', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST025_ABOUT_BOT_20261205', 'komunitas', 'https://www.google.com/maps/place/Bebek+Goreng+Purnama+%22Asli%22/@-7.2786158,112.7389964,16z/data=!4m11!1m2!2m1!1sBebek+Purnama+Jl.+Dinoyo+No.+4+Surabaya!3m7!1s0x2dd7fbc3134f6d9b:0x6d12f0d35cb328bc!8m2!3d-7.2786158!4d112.7433738!10e1!16s%2Fg%2F11cst07kpb', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST026_ABOUT_TOP_20261205', 'komunitas', 'https://www.google.com/maps/place/Tahu+Telor+%22Pak+Jayen%22/@-7.2667807,112.765476,17z/data=!4m6!3m5!1s0x2dd7fa26a4e4a3bb:0x38c78b93767f0438!8m2!3d-7.2667807!4d112.7680509!16s%2Fg%2F1pzwmdg52', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST026_ABOUT_BOT_20261205', 'komunitas', 'https://www.google.com/maps/place/Tahu+Telor+%22Pak+Jayen%22/@-7.2667807,112.765476,17z/data=!4m6!3m5!1s0x2dd7fa26a4e4a3bb:0x38c78b93767f0438!8m2!3d-7.2667807!4d112.7680509!16s%2Fg%2F1pzwmdg52', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST027_ABOUT_TOP_20261205', 'komunitas', 'https://www.google.com/maps/place/Tahu+Campur+H.+ABD.+Mahfud+Asli+Kalasan/@-7.258714,112.7573433,17z/data=!3m1!4b1!4m6!3m5!1s0x2dd7f9797f4ba83f:0xec4587e11bcf800a!8m2!3d-7.258714!4d112.7573433!16s%2Fg%2F11b69v7p5p', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST027_ABOUT_BOT_20261205', 'komunitas', 'https://www.google.com/maps/place/Tahu+Campur+H.+ABD.+Mahfud+Asli+Kalasan/@-7.258714,112.7573433,17z/data=!3m1!4b1!4m6!3m5!1s0x2dd7f9797f4ba83f:0xec4587e11bcf800a!8m2!3d-7.258714!4d112.7573433!16s%2Fg%2F11b69v7p5p', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST028_ABOUT_TOP_20261205', 'komunitas', 'https://www.google.com/maps/place/Lontong+Kupang+Bu+Wito/@-7.3205159,112.7587074,17z/data=!3m1!4b1!4m6!3m5!1s0x2dd7fb1c3e42e9df:0x75ad63c35cf94c09!8m2!3d-7.3205159!4d112.7587074!16s%2Fg%2F11cmff_f4b', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST028_ABOUT_BOT_20261205', 'komunitas', 'https://www.google.com/maps/place/Lontong+Kupang+Bu+Wito/@-7.3205159,112.7587074,17z/data=!3m1!4b1!4m6!3m5!1s0x2dd7fb1c3e42e9df:0x75ad63c35cf94c09!8m2!3d-7.3205159!4d112.7587074!16s%2Fg%2F11cmff_f4b', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST029_ABOUT_TOP_20261205', 'komunitas', 'https://www.google.com/maps/place/Semanggi+Dempo/@-7.2605557,112.723893,17z/data=!3m1!4b1!4m6!3m5!1s0x2dd7f9510167e9bf:0x1eddb39e93eb82ea!8m2!3d-7.2605557!4d112.723893!16s%2Fg%2F11g9w4jgdl', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST029_ABOUT_MID_20261205', 'komunitas', 'https://www.google.com/maps/place/Semanggi+Dempo/@-7.2605557,112.723893,17z/data=!3m1!4b1!4m6!3m5!1s0x2dd7f9510167e9bf:0x1eddb39e93eb82ea!8m2!3d-7.2605557!4d112.723893!16s%2Fg%2F11g9w4jgdl', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST029_ABOUT_BOT_20261205', 'komunitas', 'https://www.google.com/maps/place/Semanggi+Dempo/@-7.2605557,112.723893,17z/data=!3m1!4b1!4m6!3m5!1s0x2dd7f9510167e9bf:0x1eddb39e93eb82ea!8m2!3d-7.2605557!4d112.723893!16s%2Fg%2F11g9w4jgdl', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST030_ABOUT_20261205', 'komunitas', 'https://www.google.com/maps/place/Sop+Buntut+Gelora+Pancasila+%26+Ayam+Bebek+Rindu/@-7.2880326,112.7301561,17z/data=!3m1!4b1!4m6!3m5!1s0x2dd7fb9336c5f78b:0x382dd61fe1427349!8m2!3d-7.2880326!4d112.7301561!16s%2Fg%2F11gc9wx6hy', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_GMAPS_DEST030_SUASANA_20261205', 'komunitas', 'https://www.google.com/maps/place/Sop+Buntut+Gelora+Pancasila+%26+Ayam+Bebek+Rindu/@-7.2880326,112.7301561,17z/data=!3m1!4b1!4m6!3m5!1s0x2dd7fb9336c5f78b:0x382dd61fe1427349!8m2!3d-7.2880326!4d112.7301561!16s%2Fg%2F11gc9wx6hy', '2026-12-05', 'bukti_screenshot_gmaps').
source('SRC_OSRM_KULINER_20261205', 'estimasi', 'https://router.project-osrm.org/table/v1/driving/112.738895,-7.259180;112.737810,-7.246926;112.737995,-7.256297;112.737899,-7.245437;112.795538,-7.237800;112.735345,-7.250906;112.742964,-7.256217;112.737887,-7.252557;112.753797,-7.250618;112.731069,-7.286727;112.745285,-7.263933;112.743844,-7.261127;112.740651,-7.250859;112.718717,-7.319812;112.781359,-7.295717;112.743627,-7.240607;112.740105,-7.291850;112.735217,-7.259094;112.738050,-7.301370;112.758515,-7.248395;112.744225,-7.260108;112.731572,-7.256063;112.746619,-7.269714;112.770043,-7.267450;112.746122,-7.263414;112.743374,-7.278616;112.768051,-7.266781;112.757343,-7.258714;112.758707,-7.320516;112.723893,-7.260556;112.730156,-7.288033?annotations=duration', '2026-12-05', 'estimasi_osrm').
source('SRC_NAGANTOUR_SEGO_SAMBEL_20261213', 'komunitas', 'https://nagantour.com/warung-sego-sambel-mak-yeye/', '2026-12-13', 'terverifikasi_halaman_web').
source('SRC_ASUMSI_TUNAI_KULINER_20261213', 'asumsi', unknown, '2026-12-13', 'asumsi_model_tim').
source('SRC_CATATAN_PENGGUNA_KAZA_20261213', 'komunitas', unknown, '2026-12-13', 'catatan_pengguna').
source('SRC_DETIK_SSCT_20261213', 'komunitas', 'https://www.detik.com/jatim/wisata/d-8741568/tur-hari-pahlawan-bus-ssct-surabaya-ke-lokasi-lokasi-bersejarah', '2026-12-13', 'terverifikasi_halaman_web').
source('SRC_RADAR_KALIMAS_20261213', 'komunitas', 'https://radarsurabaya.jawapos.com/surabaya/2604060026/jadi-alternatif-destinasi-wisata-wisata-perahu-kalimas-surabaya-ramai-saat-liburan', '2026-12-13', 'terverifikasi_halaman_web').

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
location('LOC015', 'Lokasi Soto Ayam Lamongan CAK HAR', -7.2957171, 112.7813592).
location('LOC016', 'Lokasi Nasi Cumi Pasar Atom Ibu Atun', -7.2406074, 112.7436269).
location('LOC017', 'Lokasi Rawon Kalkulator', -7.2918496, 112.7401047).
location('LOC018', 'Lokasi Rawon Setan - Embong Malang', -7.2590943, 112.7352172).
location('LOC019', 'Lokasi Sego Sambel Mak Yeye', -7.3013703, 112.7380496).
location('LOC020', 'Lokasi Bebek Sinjay Kaza Mall', -7.248395, 112.7585147).
location('LOC021', 'Lokasi Sate Kelopo Ondomohen Bu Asih', -7.2601075, 112.7442245).
location('LOC022', 'Lokasi LONTONG BALAP PAK GENDUT PKL SURABAYA', -7.2560633, 112.7315719).
location('LOC023', 'Lokasi Rujak Cingur Delta (Kayoon)', -7.269714, 112.7466191).
location('LOC024', 'Lokasi Depot Bu Rudy Dharmahusada', -7.2674503, 112.7700431).
location('LOC025', 'Lokasi Zangrandi Ice Cream - Yos Sudarso', -7.2634139, 112.7461219).
location('LOC026', 'Lokasi Bebek Goreng Purnama "Asli"', -7.2786158, 112.7433738).
location('LOC027', 'Lokasi Tahu Telor "Pak Jayen"', -7.2667807, 112.7680509).
location('LOC028', 'Lokasi Tahu Campur H. ABD. Mahfud Asli Kalasan', -7.258714, 112.7573433).
location('LOC029', 'Lokasi Lontong Kupang Bu Wito', -7.3205159, 112.7587074).
location('LOC030', 'Lokasi Semanggi Dempo', -7.2605557, 112.723893).
location('LOC031', 'Lokasi Sop Buntut Gelora Pancasila & Ayam Bebek Rindu', -7.2880326, 112.7301561).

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
destination('DEST013', 'Jamboree Playland', 'LOC014', 'outdoor').
destination('DEST014', 'Soto Ayam Lamongan CAK HAR', 'LOC015', 'mixed').
destination('DEST015', 'Nasi Cumi Pasar Atom Ibu Atun', 'LOC016', 'outdoor').
destination('DEST016', 'Rawon Kalkulator', 'LOC017', 'outdoor').
destination('DEST017', 'Rawon Setan - Embong Malang', 'LOC018', 'mixed').
destination('DEST018', 'Sego Sambel Mak Yeye', 'LOC019', 'outdoor').
destination('DEST019', 'Bebek Sinjay Kaza Mall', 'LOC020', 'indoor').
destination('DEST020', 'Sate Kelopo Ondomohen Bu Asih', 'LOC021', 'indoor').
destination('DEST021', 'LONTONG BALAP PAK GENDUT PKL SURABAYA', 'LOC022', 'mixed').
destination('DEST022', 'Rujak Cingur Delta (Kayoon)', 'LOC023', 'indoor').
destination('DEST023', 'Depot Bu Rudy Dharmahusada', 'LOC024', 'mixed').
destination('DEST024', 'Zangrandi Ice Cream - Yos Sudarso', 'LOC025', 'mixed').
destination('DEST025', 'Bebek Goreng Purnama "Asli"', 'LOC026', 'outdoor').
destination('DEST026', 'Tahu Telor "Pak Jayen"', 'LOC027', 'mixed').
destination('DEST027', 'Tahu Campur H. ABD. Mahfud Asli Kalasan', 'LOC028', 'mixed').
destination('DEST028', 'Lontong Kupang Bu Wito', 'LOC029', 'indoor').
destination('DEST029', 'Semanggi Dempo', 'LOC030', 'mixed').
destination('DEST030', 'Sop Buntut Gelora Pancasila & Ayam Bebek Rindu', 'LOC031', 'indoor').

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
category('DEST014', 'kuliner').
category('DEST015', 'kuliner').
category('DEST016', 'kuliner').
category('DEST017', 'kuliner').
category('DEST018', 'kuliner').
category('DEST019', 'kuliner').
category('DEST020', 'kuliner').
category('DEST021', 'kuliner').
category('DEST022', 'kuliner').
category('DEST023', 'kuliner').
category('DEST024', 'kuliner').
category('DEST025', 'kuliner').
category('DEST026', 'kuliner').
category('DEST027', 'kuliner').
category('DEST028', 'kuliner').
category('DEST029', 'kuliner').
category('DEST030', 'kuliner').

:- dynamic facility/3.
facility('DEST001', 'akses_kursi_roda', true).
facility('DEST001', 'tempat_ibadah', true).
facility('DEST001', 'ramah_anak', true).
facility('DEST002', 'akses_kursi_roda', true).
facility('DEST002', 'tempat_ibadah', true).
facility('DEST002', 'ramah_anak', true).
facility('DEST003', 'akses_kursi_roda', true).
facility('DEST003', 'tempat_ibadah', true).
facility('DEST003', 'ramah_anak', true).
facility('DEST004', 'akses_kursi_roda', true).
facility('DEST004', 'tempat_ibadah', true).
facility('DEST004', 'ramah_anak', true).
facility('DEST004', 'gazebo', true).
facility('DEST004', 'anjungan', true).
facility('DEST004', 'toilet_disabilitas', true).
facility('DEST004', 'jalur_landai_disabilitas', true).
facility('DEST005', 'akses_kursi_roda', unknown).
facility('DEST005', 'tempat_ibadah', unknown).
facility('DEST005', 'ramah_anak', true).
facility('DEST005', 'toilet_disabilitas', true).
facility('DEST006', 'akses_kursi_roda', true).
facility('DEST006', 'tempat_ibadah', true).
facility('DEST006', 'ramah_anak', true).
facility('DEST007', 'akses_kursi_roda', unknown).
facility('DEST007', 'tempat_ibadah', true).
facility('DEST007', 'ramah_anak', true).
facility('DEST007', 'toilet_disabilitas', true).
facility('DEST008', 'akses_kursi_roda', unknown).
facility('DEST008', 'tempat_ibadah', true).
facility('DEST008', 'ramah_anak', true).
facility('DEST009', 'akses_kursi_roda', true).
facility('DEST009', 'tempat_ibadah', unknown).
facility('DEST009', 'ramah_anak', true).
facility('DEST009', 'tactile_paving', true).
facility('DEST009', 'toilet_disabilitas', true).
facility('DEST010', 'akses_kursi_roda', true).
facility('DEST010', 'tempat_ibadah', true).
facility('DEST010', 'ramah_anak', true).
facility('DEST011', 'akses_kursi_roda', true).
facility('DEST011', 'tempat_ibadah', unknown).
facility('DEST011', 'ramah_anak', true).
facility('DEST012', 'akses_kursi_roda', unknown).
facility('DEST012', 'tempat_ibadah', unknown).
facility('DEST012', 'ramah_anak', true).
facility('DEST013', 'akses_kursi_roda', true).
facility('DEST013', 'tempat_ibadah', unknown).
facility('DEST013', 'ramah_anak', true).
facility('DEST013', 'kolam_renang', true).
facility('DEST013', 'toilet', true).
facility('DEST013', 'ruang_ganti', true).
facility('DEST013', 'toilet_disabilitas', true).
facility('DEST013', 'taman_sensorik', true).
facility('DEST014', 'akses_kursi_roda', false).
facility('DEST014', 'tempat_ibadah', true).
facility('DEST014', 'ramah_anak', true).
facility('DEST014', 'toilet', true).
facility('DEST015', 'akses_kursi_roda', false).
facility('DEST015', 'tempat_ibadah', unknown).
facility('DEST015', 'ramah_anak', unknown).
facility('DEST016', 'akses_kursi_roda', false).
facility('DEST016', 'tempat_ibadah', true).
facility('DEST016', 'ramah_anak', true).
facility('DEST016', 'toilet', false).
facility('DEST017', 'akses_kursi_roda', false).
facility('DEST017', 'tempat_ibadah', true).
facility('DEST017', 'ramah_anak', true).
facility('DEST017', 'toilet', true).
facility('DEST018', 'akses_kursi_roda', false).
facility('DEST018', 'tempat_ibadah', true).
facility('DEST018', 'ramah_anak', unknown).
facility('DEST018', 'toilet', true).
facility('DEST019', 'akses_kursi_roda', unknown).
facility('DEST019', 'tempat_ibadah', true).
facility('DEST019', 'ramah_anak', unknown).
facility('DEST020', 'akses_kursi_roda', false).
facility('DEST020', 'tempat_ibadah', false).
facility('DEST020', 'ramah_anak', true).
facility('DEST020', 'toilet', true).
facility('DEST021', 'akses_kursi_roda', false).
facility('DEST021', 'tempat_ibadah', unknown).
facility('DEST021', 'ramah_anak', true).
facility('DEST021', 'toilet', false).
facility('DEST022', 'akses_kursi_roda', false).
facility('DEST022', 'tempat_ibadah', unknown).
facility('DEST022', 'ramah_anak', true).
facility('DEST022', 'toilet', true).
facility('DEST023', 'akses_kursi_roda', unknown).
facility('DEST023', 'tempat_ibadah', true).
facility('DEST023', 'ramah_anak', true).
facility('DEST023', 'toilet', true).
facility('DEST024', 'akses_kursi_roda', false).
facility('DEST024', 'tempat_ibadah', false).
facility('DEST024', 'ramah_anak', true).
facility('DEST024', 'toilet', true).
facility('DEST025', 'akses_kursi_roda', false).
facility('DEST025', 'tempat_ibadah', unknown).
facility('DEST025', 'ramah_anak', unknown).
facility('DEST025', 'toilet', false).
facility('DEST026', 'akses_kursi_roda', false).
facility('DEST026', 'tempat_ibadah', unknown).
facility('DEST026', 'ramah_anak', unknown).
facility('DEST026', 'toilet', true).
facility('DEST027', 'akses_kursi_roda', false).
facility('DEST027', 'tempat_ibadah', unknown).
facility('DEST027', 'ramah_anak', unknown).
facility('DEST027', 'toilet', true).
facility('DEST028', 'akses_kursi_roda', false).
facility('DEST028', 'tempat_ibadah', unknown).
facility('DEST028', 'ramah_anak', unknown).
facility('DEST028', 'toilet', false).
facility('DEST029', 'akses_kursi_roda', false).
facility('DEST029', 'tempat_ibadah', unknown).
facility('DEST029', 'ramah_anak', true).
facility('DEST029', 'toilet', true).
facility('DEST029', 'wifi', true).
facility('DEST030', 'akses_kursi_roda', unknown).
facility('DEST030', 'tempat_ibadah', unknown).
facility('DEST030', 'ramah_anak', unknown).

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
payment_method('DEST014', 'tunai').
payment_method('DEST014', 'kartu_debit').
payment_method('DEST015', 'tunai').
payment_method('DEST016', 'tunai').
payment_method('DEST017', 'tunai').
payment_method('DEST017', 'kartu_debit').
payment_method('DEST018', 'tunai').
payment_method('DEST018', 'qris').
payment_method('DEST019', 'tunai').
payment_method('DEST020', 'tunai').
payment_method('DEST021', 'tunai').
payment_method('DEST022', 'tunai').
payment_method('DEST023', 'tunai').
payment_method('DEST023', 'kartu_kredit').
payment_method('DEST023', 'kartu_debit').
payment_method('DEST023', 'qris').
payment_method('DEST023', 'nfc').
payment_method('DEST024', 'tunai').
payment_method('DEST024', 'kartu_kredit').
payment_method('DEST024', 'kartu_debit').
payment_method('DEST024', 'qris').
payment_method('DEST024', 'nfc').
payment_method('DEST025', 'tunai').
payment_method('DEST026', 'tunai').
payment_method('DEST027', 'tunai').
payment_method('DEST027', 'qris').
payment_method('DEST027', 'nfc').
payment_method('DEST028', 'tunai').
payment_method('DEST029', 'tunai').
payment_method('DEST030', 'tunai').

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
payment_list_complete('DEST014', false).
payment_list_complete('DEST015', true).
payment_list_complete('DEST016', true).
payment_list_complete('DEST017', false).
payment_list_complete('DEST018', false).
payment_list_complete('DEST019', false).
payment_list_complete('DEST020', true).
payment_list_complete('DEST021', true).
payment_list_complete('DEST022', false).
payment_list_complete('DEST023', false).
payment_list_complete('DEST024', false).
payment_list_complete('DEST025', true).
payment_list_complete('DEST026', true).
payment_list_complete('DEST027', false).
payment_list_complete('DEST028', true).
payment_list_complete('DEST029', true).
payment_list_complete('DEST030', false).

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
schedule('SCH_DEST014_20261201', 'DEST014', '2026-12-01', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST014_20261202', 'DEST014', '2026-12-02', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST014_20261203', 'DEST014', '2026-12-03', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST014_20261204', 'DEST014', '2026-12-04', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST014_20261205', 'DEST014', '2026-12-05', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST014_20261206', 'DEST014', '2026-12-06', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST014_20261207', 'DEST014', '2026-12-07', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST015_20261201', 'DEST015', '2026-12-01', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST015_20261202', 'DEST015', '2026-12-02', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST015_20261203', 'DEST015', '2026-12-03', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST015_20261204', 'DEST015', '2026-12-04', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST015_20261205', 'DEST015', '2026-12-05', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST015_20261206', 'DEST015', '2026-12-06', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST015_20261207', 'DEST015', '2026-12-07', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST016_20261201', 'DEST016', '2026-12-01', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST016_20261202', 'DEST016', '2026-12-02', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST016_20261203', 'DEST016', '2026-12-03', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST016_20261204', 'DEST016', '2026-12-04', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST016_20261205', 'DEST016', '2026-12-05', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST016_20261206', 'DEST016', '2026-12-06', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST016_20261207', 'DEST016', '2026-12-07', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST017_20261201', 'DEST017', '2026-12-01', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST017_20261202', 'DEST017', '2026-12-02', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST017_20261203', 'DEST017', '2026-12-03', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST017_20261204', 'DEST017', '2026-12-04', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST017_20261205', 'DEST017', '2026-12-05', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST017_20261206', 'DEST017', '2026-12-06', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST017_20261207', 'DEST017', '2026-12-07', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST018_20261201', 'DEST018', '2026-12-01', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST018_20261202', 'DEST018', '2026-12-02', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST018_20261203', 'DEST018', '2026-12-03', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST018_20261204', 'DEST018', '2026-12-04', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST018_20261205', 'DEST018', '2026-12-05', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST018_20261206', 'DEST018', '2026-12-06', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST018_20261207', 'DEST018', '2026-12-07', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST019_20261201', 'DEST019', '2026-12-01', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST019_20261202', 'DEST019', '2026-12-02', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST019_20261203', 'DEST019', '2026-12-03', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST019_20261204', 'DEST019', '2026-12-04', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST019_20261205', 'DEST019', '2026-12-05', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST019_20261206', 'DEST019', '2026-12-06', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST019_20261207', 'DEST019', '2026-12-07', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST020_20261201', 'DEST020', '2026-12-01', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST020_20261202', 'DEST020', '2026-12-02', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST020_20261203', 'DEST020', '2026-12-03', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST020_20261204', 'DEST020', '2026-12-04', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST020_20261205', 'DEST020', '2026-12-05', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST020_20261206', 'DEST020', '2026-12-06', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST020_20261207', 'DEST020', '2026-12-07', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST021_20261201', 'DEST021', '2026-12-01', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST021_20261202', 'DEST021', '2026-12-02', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST021_20261203', 'DEST021', '2026-12-03', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST021_20261204', 'DEST021', '2026-12-04', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST021_20261205', 'DEST021', '2026-12-05', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST021_20261206', 'DEST021', '2026-12-06', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST021_20261207', 'DEST021', '2026-12-07', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST022_20261201', 'DEST022', '2026-12-01', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST022_20261202', 'DEST022', '2026-12-02', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST022_20261203', 'DEST022', '2026-12-03', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST022_20261204', 'DEST022', '2026-12-04', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST022_20261205', 'DEST022', '2026-12-05', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST022_20261206', 'DEST022', '2026-12-06', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST022_20261207', 'DEST022', '2026-12-07', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST023_20261201', 'DEST023', '2026-12-01', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST023_20261202', 'DEST023', '2026-12-02', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST023_20261203', 'DEST023', '2026-12-03', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST023_20261204', 'DEST023', '2026-12-04', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST023_20261205', 'DEST023', '2026-12-05', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST023_20261206', 'DEST023', '2026-12-06', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST023_20261207', 'DEST023', '2026-12-07', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST024_20261201', 'DEST024', '2026-12-01', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST024_20261202', 'DEST024', '2026-12-02', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST024_20261203', 'DEST024', '2026-12-03', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST024_20261204', 'DEST024', '2026-12-04', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST024_20261205', 'DEST024', '2026-12-05', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST024_20261206', 'DEST024', '2026-12-06', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST024_20261207', 'DEST024', '2026-12-07', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST025_20261201', 'DEST025', '2026-12-01', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST025_20261202', 'DEST025', '2026-12-02', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST025_20261203', 'DEST025', '2026-12-03', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST025_20261204', 'DEST025', '2026-12-04', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST025_20261205', 'DEST025', '2026-12-05', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST025_20261206', 'DEST025', '2026-12-06', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST025_20261207', 'DEST025', '2026-12-07', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST026_20261201', 'DEST026', '2026-12-01', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST026_20261202', 'DEST026', '2026-12-02', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST026_20261203', 'DEST026', '2026-12-03', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST026_20261204', 'DEST026', '2026-12-04', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST026_20261205', 'DEST026', '2026-12-05', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST026_20261206', 'DEST026', '2026-12-06', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST026_20261207', 'DEST026', '2026-12-07', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST027_20261201', 'DEST027', '2026-12-01', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST027_20261202', 'DEST027', '2026-12-02', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST027_20261203', 'DEST027', '2026-12-03', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST027_20261204', 'DEST027', '2026-12-04', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST027_20261205', 'DEST027', '2026-12-05', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST027_20261206', 'DEST027', '2026-12-06', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST027_20261207', 'DEST027', '2026-12-07', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST028_20261201', 'DEST028', '2026-12-01', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST028_20261202', 'DEST028', '2026-12-02', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST028_20261203', 'DEST028', '2026-12-03', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST028_20261204', 'DEST028', '2026-12-04', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST028_20261205', 'DEST028', '2026-12-05', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST028_20261206', 'DEST028', '2026-12-06', unknown, unknown, unknown, 'closed', true).
schedule('SCH_DEST028_20261207', 'DEST028', '2026-12-07', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST029_20261201', 'DEST029', '2026-12-01', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST029_20261202', 'DEST029', '2026-12-02', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST029_20261203', 'DEST029', '2026-12-03', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST029_20261204', 'DEST029', '2026-12-04', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST029_20261205', 'DEST029', '2026-12-05', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST029_20261206', 'DEST029', '2026-12-06', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST029_20261207', 'DEST029', '2026-12-07', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST030_20261201', 'DEST030', '2026-12-01', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST030_20261202', 'DEST030', '2026-12-02', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST030_20261203', 'DEST030', '2026-12-03', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST030_20261204', 'DEST030', '2026-12-04', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST030_20261205', 'DEST030', '2026-12-05', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST030_20261206', 'DEST030', '2026-12-06', unknown, unknown, unknown, 'open', true).
schedule('SCH_DEST030_20261207', 'DEST030', '2026-12-07', unknown, unknown, unknown, 'open', true).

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
visit_window('SCH_DEST014_20261201', 420, 540).
visit_window('SCH_DEST014_20261201', 720, 840).
visit_window('SCH_DEST014_20261201', 1080, 1320).
visit_window('SCH_DEST014_20261202', 420, 540).
visit_window('SCH_DEST014_20261202', 720, 840).
visit_window('SCH_DEST014_20261202', 1080, 1320).
visit_window('SCH_DEST014_20261203', 420, 540).
visit_window('SCH_DEST014_20261203', 720, 840).
visit_window('SCH_DEST014_20261203', 1080, 1320).
visit_window('SCH_DEST014_20261204', 420, 540).
visit_window('SCH_DEST014_20261204', 720, 840).
visit_window('SCH_DEST014_20261204', 1080, 1320).
visit_window('SCH_DEST014_20261205', 420, 540).
visit_window('SCH_DEST014_20261205', 720, 840).
visit_window('SCH_DEST014_20261205', 1080, 1320).
visit_window('SCH_DEST014_20261206', 420, 540).
visit_window('SCH_DEST014_20261206', 720, 840).
visit_window('SCH_DEST014_20261206', 1080, 1320).
visit_window('SCH_DEST014_20261207', 420, 540).
visit_window('SCH_DEST014_20261207', 720, 840).
visit_window('SCH_DEST014_20261207', 1080, 1320).
visit_window('SCH_DEST015_20261201', 480, 600).
visit_window('SCH_DEST015_20261201', 720, 840).
visit_window('SCH_DEST015_20261201', 1080, 1320).
visit_window('SCH_DEST015_20261202', 480, 600).
visit_window('SCH_DEST015_20261202', 720, 840).
visit_window('SCH_DEST015_20261202', 1080, 1320).
visit_window('SCH_DEST015_20261203', 480, 600).
visit_window('SCH_DEST015_20261203', 720, 840).
visit_window('SCH_DEST015_20261203', 1080, 1320).
visit_window('SCH_DEST015_20261204', 480, 600).
visit_window('SCH_DEST015_20261204', 720, 840).
visit_window('SCH_DEST015_20261204', 1080, 1320).
visit_window('SCH_DEST015_20261205', 480, 600).
visit_window('SCH_DEST015_20261205', 720, 840).
visit_window('SCH_DEST015_20261205', 1080, 1320).
visit_window('SCH_DEST015_20261206', 480, 600).
visit_window('SCH_DEST015_20261206', 720, 840).
visit_window('SCH_DEST015_20261206', 1080, 1320).
visit_window('SCH_DEST015_20261207', 480, 600).
visit_window('SCH_DEST015_20261207', 720, 840).
visit_window('SCH_DEST015_20261207', 1080, 1320).
visit_window('SCH_DEST016_20261201', 540, 630).
visit_window('SCH_DEST016_20261201', 720, 840).
visit_window('SCH_DEST016_20261201', 1080, 1320).
visit_window('SCH_DEST016_20261202', 540, 630).
visit_window('SCH_DEST016_20261202', 720, 840).
visit_window('SCH_DEST016_20261202', 1080, 1320).
visit_window('SCH_DEST016_20261203', 540, 630).
visit_window('SCH_DEST016_20261203', 720, 840).
visit_window('SCH_DEST016_20261203', 1080, 1320).
visit_window('SCH_DEST016_20261204', 540, 630).
visit_window('SCH_DEST016_20261204', 720, 840).
visit_window('SCH_DEST016_20261204', 1080, 1320).
visit_window('SCH_DEST016_20261205', 540, 630).
visit_window('SCH_DEST016_20261205', 720, 840).
visit_window('SCH_DEST016_20261205', 1080, 1320).
visit_window('SCH_DEST016_20261206', 540, 630).
visit_window('SCH_DEST016_20261206', 720, 840).
visit_window('SCH_DEST016_20261206', 1080, 1320).
visit_window('SCH_DEST016_20261207', 540, 630).
visit_window('SCH_DEST016_20261207', 720, 840).
visit_window('SCH_DEST016_20261207', 1080, 1320).
visit_window('SCH_DEST017_20261201', 480, 600).
visit_window('SCH_DEST017_20261201', 720, 840).
visit_window('SCH_DEST017_20261201', 1080, 1320).
visit_window('SCH_DEST017_20261202', 480, 600).
visit_window('SCH_DEST017_20261202', 720, 840).
visit_window('SCH_DEST017_20261202', 1080, 1320).
visit_window('SCH_DEST017_20261203', 480, 600).
visit_window('SCH_DEST017_20261203', 720, 840).
visit_window('SCH_DEST017_20261203', 1080, 1320).
visit_window('SCH_DEST017_20261204', 480, 600).
visit_window('SCH_DEST017_20261204', 720, 840).
visit_window('SCH_DEST017_20261204', 1080, 1320).
visit_window('SCH_DEST017_20261205', 480, 600).
visit_window('SCH_DEST017_20261205', 720, 840).
visit_window('SCH_DEST017_20261205', 1080, 1320).
visit_window('SCH_DEST017_20261206', 480, 600).
visit_window('SCH_DEST017_20261206', 720, 840).
visit_window('SCH_DEST017_20261206', 1080, 1320).
visit_window('SCH_DEST017_20261207', 480, 600).
visit_window('SCH_DEST017_20261207', 720, 840).
visit_window('SCH_DEST017_20261207', 1080, 1320).
visit_window('SCH_DEST018_20261201', 1080, 1320).
visit_window('SCH_DEST018_20261202', 1080, 1320).
visit_window('SCH_DEST018_20261203', 1080, 1320).
visit_window('SCH_DEST018_20261204', 1080, 1320).
visit_window('SCH_DEST018_20261205', 1080, 1320).
visit_window('SCH_DEST018_20261206', 1080, 1320).
visit_window('SCH_DEST018_20261207', 1080, 1320).
visit_window('SCH_DEST019_20261201', 720, 840).
visit_window('SCH_DEST019_20261201', 1080, 1260).
visit_window('SCH_DEST019_20261202', 720, 840).
visit_window('SCH_DEST019_20261202', 1080, 1260).
visit_window('SCH_DEST019_20261203', 720, 840).
visit_window('SCH_DEST019_20261203', 1080, 1260).
visit_window('SCH_DEST019_20261204', 720, 840).
visit_window('SCH_DEST019_20261204', 1080, 1260).
visit_window('SCH_DEST019_20261205', 720, 840).
visit_window('SCH_DEST019_20261205', 1080, 1260).
visit_window('SCH_DEST019_20261206', 720, 840).
visit_window('SCH_DEST019_20261206', 1080, 1260).
visit_window('SCH_DEST019_20261207', 720, 840).
visit_window('SCH_DEST019_20261207', 1080, 1260).
visit_window('SCH_DEST020_20261201', 480, 600).
visit_window('SCH_DEST020_20261201', 720, 840).
visit_window('SCH_DEST020_20261201', 1080, 1320).
visit_window('SCH_DEST020_20261202', 480, 600).
visit_window('SCH_DEST020_20261202', 720, 840).
visit_window('SCH_DEST020_20261202', 1080, 1320).
visit_window('SCH_DEST020_20261203', 480, 600).
visit_window('SCH_DEST020_20261203', 720, 840).
visit_window('SCH_DEST020_20261203', 1080, 1320).
visit_window('SCH_DEST020_20261204', 480, 600).
visit_window('SCH_DEST020_20261204', 720, 840).
visit_window('SCH_DEST020_20261204', 1080, 1320).
visit_window('SCH_DEST020_20261205', 480, 600).
visit_window('SCH_DEST020_20261205', 720, 840).
visit_window('SCH_DEST020_20261205', 1080, 1320).
visit_window('SCH_DEST020_20261206', 480, 600).
visit_window('SCH_DEST020_20261206', 720, 840).
visit_window('SCH_DEST020_20261206', 1080, 1320).
visit_window('SCH_DEST020_20261207', 480, 600).
visit_window('SCH_DEST020_20261207', 720, 840).
visit_window('SCH_DEST020_20261207', 1080, 1320).
visit_window('SCH_DEST021_20261201', 540, 630).
visit_window('SCH_DEST021_20261201', 720, 840).
visit_window('SCH_DEST021_20261201', 1080, 1320).
visit_window('SCH_DEST021_20261202', 540, 630).
visit_window('SCH_DEST021_20261202', 720, 840).
visit_window('SCH_DEST021_20261202', 1080, 1320).
visit_window('SCH_DEST021_20261203', 540, 630).
visit_window('SCH_DEST021_20261203', 720, 840).
visit_window('SCH_DEST021_20261203', 1080, 1320).
visit_window('SCH_DEST021_20261204', 540, 630).
visit_window('SCH_DEST021_20261204', 720, 840).
visit_window('SCH_DEST021_20261204', 1080, 1320).
visit_window('SCH_DEST021_20261205', 540, 630).
visit_window('SCH_DEST021_20261205', 720, 840).
visit_window('SCH_DEST021_20261205', 1080, 1320).
visit_window('SCH_DEST021_20261206', 540, 630).
visit_window('SCH_DEST021_20261206', 720, 840).
visit_window('SCH_DEST021_20261206', 1080, 1320).
visit_window('SCH_DEST021_20261207', 540, 630).
visit_window('SCH_DEST021_20261207', 720, 840).
visit_window('SCH_DEST021_20261207', 1080, 1320).
visit_window('SCH_DEST022_20261201', 540, 630).
visit_window('SCH_DEST022_20261201', 720, 840).
visit_window('SCH_DEST022_20261201', 1080, 1260).
visit_window('SCH_DEST022_20261202', 540, 630).
visit_window('SCH_DEST022_20261202', 720, 840).
visit_window('SCH_DEST022_20261202', 1080, 1260).
visit_window('SCH_DEST022_20261203', 540, 630).
visit_window('SCH_DEST022_20261203', 720, 840).
visit_window('SCH_DEST022_20261203', 1080, 1260).
visit_window('SCH_DEST022_20261204', 540, 630).
visit_window('SCH_DEST022_20261204', 720, 840).
visit_window('SCH_DEST022_20261204', 1080, 1260).
visit_window('SCH_DEST022_20261205', 540, 630).
visit_window('SCH_DEST022_20261205', 720, 840).
visit_window('SCH_DEST022_20261205', 1080, 1260).
visit_window('SCH_DEST022_20261206', 540, 630).
visit_window('SCH_DEST022_20261206', 720, 840).
visit_window('SCH_DEST022_20261206', 1080, 1260).
visit_window('SCH_DEST022_20261207', 540, 630).
visit_window('SCH_DEST022_20261207', 720, 840).
visit_window('SCH_DEST022_20261207', 1080, 1260).
visit_window('SCH_DEST023_20261201', 420, 540).
visit_window('SCH_DEST023_20261201', 720, 840).
visit_window('SCH_DEST023_20261201', 1080, 1260).
visit_window('SCH_DEST023_20261202', 420, 540).
visit_window('SCH_DEST023_20261202', 720, 840).
visit_window('SCH_DEST023_20261202', 1080, 1260).
visit_window('SCH_DEST023_20261203', 420, 540).
visit_window('SCH_DEST023_20261203', 720, 840).
visit_window('SCH_DEST023_20261203', 1080, 1260).
visit_window('SCH_DEST023_20261204', 420, 540).
visit_window('SCH_DEST023_20261204', 720, 840).
visit_window('SCH_DEST023_20261204', 1080, 1260).
visit_window('SCH_DEST023_20261205', 420, 540).
visit_window('SCH_DEST023_20261205', 720, 840).
visit_window('SCH_DEST023_20261205', 1080, 1260).
visit_window('SCH_DEST023_20261206', 420, 540).
visit_window('SCH_DEST023_20261206', 720, 840).
visit_window('SCH_DEST023_20261206', 1080, 1260).
visit_window('SCH_DEST023_20261207', 420, 540).
visit_window('SCH_DEST023_20261207', 720, 840).
visit_window('SCH_DEST023_20261207', 1080, 1260).
visit_window('SCH_DEST024_20261201', 720, 840).
visit_window('SCH_DEST024_20261201', 1080, 1320).
visit_window('SCH_DEST024_20261202', 720, 840).
visit_window('SCH_DEST024_20261202', 1080, 1320).
visit_window('SCH_DEST024_20261203', 720, 840).
visit_window('SCH_DEST024_20261203', 1080, 1320).
visit_window('SCH_DEST024_20261204', 720, 840).
visit_window('SCH_DEST024_20261204', 1080, 1320).
visit_window('SCH_DEST024_20261205', 720, 840).
visit_window('SCH_DEST024_20261205', 1080, 1320).
visit_window('SCH_DEST024_20261206', 720, 840).
visit_window('SCH_DEST024_20261206', 1080, 1320).
visit_window('SCH_DEST024_20261207', 720, 840).
visit_window('SCH_DEST024_20261207', 1080, 1320).
visit_window('SCH_DEST025_20261201', 1080, 1350).
visit_window('SCH_DEST025_20261202', 1080, 1350).
visit_window('SCH_DEST025_20261203', 1080, 1350).
visit_window('SCH_DEST025_20261204', 1080, 1350).
visit_window('SCH_DEST025_20261205', 1080, 1350).
visit_window('SCH_DEST025_20261206', 1080, 1350).
visit_window('SCH_DEST025_20261207', 1080, 1350).
visit_window('SCH_DEST026_20261201', 1080, 1320).
visit_window('SCH_DEST026_20261202', 1080, 1320).
visit_window('SCH_DEST026_20261203', 1080, 1320).
visit_window('SCH_DEST026_20261204', 1080, 1320).
visit_window('SCH_DEST026_20261205', 1080, 1320).
visit_window('SCH_DEST026_20261206', 1080, 1320).
visit_window('SCH_DEST026_20261207', 1080, 1320).
visit_window('SCH_DEST027_20261201', 720, 840).
visit_window('SCH_DEST027_20261201', 1080, 1320).
visit_window('SCH_DEST027_20261202', 720, 840).
visit_window('SCH_DEST027_20261202', 1080, 1320).
visit_window('SCH_DEST027_20261203', 720, 840).
visit_window('SCH_DEST027_20261203', 1080, 1320).
visit_window('SCH_DEST027_20261204', 720, 840).
visit_window('SCH_DEST027_20261204', 1080, 1320).
visit_window('SCH_DEST027_20261205', 720, 840).
visit_window('SCH_DEST027_20261205', 1080, 1320).
visit_window('SCH_DEST027_20261206', 720, 840).
visit_window('SCH_DEST027_20261206', 1080, 1320).
visit_window('SCH_DEST027_20261207', 720, 840).
visit_window('SCH_DEST027_20261207', 1080, 1320).
visit_window('SCH_DEST028_20261201', 720, 840).
visit_window('SCH_DEST028_20261202', 720, 840).
visit_window('SCH_DEST028_20261203', 720, 840).
visit_window('SCH_DEST028_20261204', 720, 840).
visit_window('SCH_DEST028_20261205', 720, 840).
visit_window('SCH_DEST028_20261207', 720, 840).
visit_window('SCH_DEST029_20261201', 660, 840).
visit_window('SCH_DEST029_20261202', 660, 840).
visit_window('SCH_DEST029_20261203', 660, 840).
visit_window('SCH_DEST029_20261204', 660, 840).
visit_window('SCH_DEST029_20261205', 660, 840).
visit_window('SCH_DEST029_20261206', 660, 840).
visit_window('SCH_DEST029_20261207', 660, 840).
visit_window('SCH_DEST030_20261201', 420, 540).
visit_window('SCH_DEST030_20261201', 720, 840).
visit_window('SCH_DEST030_20261201', 1080, 1260).
visit_window('SCH_DEST030_20261202', 420, 540).
visit_window('SCH_DEST030_20261202', 720, 840).
visit_window('SCH_DEST030_20261202', 1080, 1260).
visit_window('SCH_DEST030_20261203', 420, 540).
visit_window('SCH_DEST030_20261203', 720, 840).
visit_window('SCH_DEST030_20261203', 1080, 1260).
visit_window('SCH_DEST030_20261204', 420, 540).
visit_window('SCH_DEST030_20261204', 720, 840).
visit_window('SCH_DEST030_20261204', 1080, 1260).
visit_window('SCH_DEST030_20261205', 420, 540).
visit_window('SCH_DEST030_20261205', 720, 840).
visit_window('SCH_DEST030_20261205', 1080, 1260).
visit_window('SCH_DEST030_20261206', 420, 540).
visit_window('SCH_DEST030_20261206', 720, 840).
visit_window('SCH_DEST030_20261206', 1080, 1260).
visit_window('SCH_DEST030_20261207', 420, 540).
visit_window('SCH_DEST030_20261207', 720, 840).
visit_window('SCH_DEST030_20261207', 1080, 1260).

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
tariff('TAR_DEST014_WNI_UMUM', 'DEST014', 'wni_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST014_WNA_UMUM', 'DEST014', 'wna_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST014_UMUM', 'DEST014', 'umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST015_WNI_UMUM', 'DEST015', 'wni_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST015_WNA_UMUM', 'DEST015', 'wna_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST015_UMUM', 'DEST015', 'umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST016_WNI_UMUM', 'DEST016', 'wni_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST016_WNA_UMUM', 'DEST016', 'wna_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST016_UMUM', 'DEST016', 'umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST017_WNI_UMUM', 'DEST017', 'wni_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST017_WNA_UMUM', 'DEST017', 'wna_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST017_UMUM', 'DEST017', 'umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST018_WNI_UMUM', 'DEST018', 'wni_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST018_WNA_UMUM', 'DEST018', 'wna_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST018_UMUM', 'DEST018', 'umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST019_WNI_UMUM', 'DEST019', 'wni_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST019_WNA_UMUM', 'DEST019', 'wna_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST019_UMUM', 'DEST019', 'umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST020_WNI_UMUM', 'DEST020', 'wni_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST020_WNA_UMUM', 'DEST020', 'wna_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST020_UMUM', 'DEST020', 'umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST021_WNI_UMUM', 'DEST021', 'wni_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST021_WNA_UMUM', 'DEST021', 'wna_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST021_UMUM', 'DEST021', 'umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST022_WNI_UMUM', 'DEST022', 'wni_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST022_WNA_UMUM', 'DEST022', 'wna_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST022_UMUM', 'DEST022', 'umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST023_WNI_UMUM', 'DEST023', 'wni_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST023_WNA_UMUM', 'DEST023', 'wna_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST023_UMUM', 'DEST023', 'umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST024_WNI_UMUM', 'DEST024', 'wni_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST024_WNA_UMUM', 'DEST024', 'wna_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST024_UMUM', 'DEST024', 'umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST025_WNI_UMUM', 'DEST025', 'wni_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST025_WNA_UMUM', 'DEST025', 'wna_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST025_UMUM', 'DEST025', 'umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST026_WNI_UMUM', 'DEST026', 'wni_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST026_WNA_UMUM', 'DEST026', 'wna_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST026_UMUM', 'DEST026', 'umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST027_WNI_UMUM', 'DEST027', 'wni_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST027_WNA_UMUM', 'DEST027', 'wna_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST027_UMUM', 'DEST027', 'umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST028_WNI_UMUM', 'DEST028', 'wni_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST028_WNA_UMUM', 'DEST028', 'wna_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST028_UMUM', 'DEST028', 'umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST029_WNI_UMUM', 'DEST029', 'wni_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST029_WNA_UMUM', 'DEST029', 'wna_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST029_UMUM', 'DEST029', 'umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST030_WNI_UMUM', 'DEST030', 'wni_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST030_WNA_UMUM', 'DEST030', 'wna_umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).
tariff('TAR_DEST030_UMUM', 'DEST030', 'umum', unknown, unknown, '2026-12-01', '2026-12-07', 0).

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
tariff_conditions('TAR_DEST014_WNI_UMUM', []).
tariff_conditions('TAR_DEST014_WNA_UMUM', []).
tariff_conditions('TAR_DEST014_UMUM', []).
tariff_conditions('TAR_DEST015_WNI_UMUM', []).
tariff_conditions('TAR_DEST015_WNA_UMUM', []).
tariff_conditions('TAR_DEST015_UMUM', []).
tariff_conditions('TAR_DEST016_WNI_UMUM', []).
tariff_conditions('TAR_DEST016_WNA_UMUM', []).
tariff_conditions('TAR_DEST016_UMUM', []).
tariff_conditions('TAR_DEST017_WNI_UMUM', []).
tariff_conditions('TAR_DEST017_WNA_UMUM', []).
tariff_conditions('TAR_DEST017_UMUM', []).
tariff_conditions('TAR_DEST018_WNI_UMUM', []).
tariff_conditions('TAR_DEST018_WNA_UMUM', []).
tariff_conditions('TAR_DEST018_UMUM', []).
tariff_conditions('TAR_DEST019_WNI_UMUM', []).
tariff_conditions('TAR_DEST019_WNA_UMUM', []).
tariff_conditions('TAR_DEST019_UMUM', []).
tariff_conditions('TAR_DEST020_WNI_UMUM', []).
tariff_conditions('TAR_DEST020_WNA_UMUM', []).
tariff_conditions('TAR_DEST020_UMUM', []).
tariff_conditions('TAR_DEST021_WNI_UMUM', []).
tariff_conditions('TAR_DEST021_WNA_UMUM', []).
tariff_conditions('TAR_DEST021_UMUM', []).
tariff_conditions('TAR_DEST022_WNI_UMUM', []).
tariff_conditions('TAR_DEST022_WNA_UMUM', []).
tariff_conditions('TAR_DEST022_UMUM', []).
tariff_conditions('TAR_DEST023_WNI_UMUM', []).
tariff_conditions('TAR_DEST023_WNA_UMUM', []).
tariff_conditions('TAR_DEST023_UMUM', []).
tariff_conditions('TAR_DEST024_WNI_UMUM', []).
tariff_conditions('TAR_DEST024_WNA_UMUM', []).
tariff_conditions('TAR_DEST024_UMUM', []).
tariff_conditions('TAR_DEST025_WNI_UMUM', []).
tariff_conditions('TAR_DEST025_WNA_UMUM', []).
tariff_conditions('TAR_DEST025_UMUM', []).
tariff_conditions('TAR_DEST026_WNI_UMUM', []).
tariff_conditions('TAR_DEST026_WNA_UMUM', []).
tariff_conditions('TAR_DEST026_UMUM', []).
tariff_conditions('TAR_DEST027_WNI_UMUM', []).
tariff_conditions('TAR_DEST027_WNA_UMUM', []).
tariff_conditions('TAR_DEST027_UMUM', []).
tariff_conditions('TAR_DEST028_WNI_UMUM', []).
tariff_conditions('TAR_DEST028_WNA_UMUM', []).
tariff_conditions('TAR_DEST028_UMUM', []).
tariff_conditions('TAR_DEST029_WNI_UMUM', []).
tariff_conditions('TAR_DEST029_WNA_UMUM', []).
tariff_conditions('TAR_DEST029_UMUM', []).
tariff_conditions('TAR_DEST030_WNI_UMUM', []).
tariff_conditions('TAR_DEST030_WNA_UMUM', []).
tariff_conditions('TAR_DEST030_UMUM', []).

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
tariff_registration_note('TAR_DEST014_WNI_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST014_WNI_UMUM', 'Kisaran harga menu pada artikel sumber mulai Rp18.000-Rp20.000 per mangkuk.').
tariff_registration_note('TAR_DEST014_WNA_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST014_WNA_UMUM', 'Kisaran harga menu pada artikel sumber mulai Rp18.000-Rp20.000 per mangkuk.').
tariff_registration_note('TAR_DEST014_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST014_UMUM', 'Kisaran harga menu pada artikel sumber mulai Rp18.000-Rp20.000 per mangkuk.').
tariff_registration_note('TAR_DEST015_WNI_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST015_WNI_UMUM', 'Kisaran harga menu pada artikel sumber mulai Rp13.000-Rp39.000 per porsi.').
tariff_registration_note('TAR_DEST015_WNA_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST015_WNA_UMUM', 'Kisaran harga menu pada artikel sumber mulai Rp13.000-Rp39.000 per porsi.').
tariff_registration_note('TAR_DEST015_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST015_UMUM', 'Kisaran harga menu pada artikel sumber mulai Rp13.000-Rp39.000 per porsi.').
tariff_registration_note('TAR_DEST016_WNI_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST016_WNI_UMUM', 'Kisaran harga menu pada artikel sumber mulai Rp30.000 per porsi.').
tariff_registration_note('TAR_DEST016_WNA_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST016_WNA_UMUM', 'Kisaran harga menu pada artikel sumber mulai Rp30.000 per porsi.').
tariff_registration_note('TAR_DEST016_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST016_UMUM', 'Kisaran harga menu pada artikel sumber mulai Rp30.000 per porsi.').
tariff_registration_note('TAR_DEST017_WNI_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST017_WNI_UMUM', 'Kisaran harga menu pada artikel sumber mulai Rp25.000 per porsi.').
tariff_registration_note('TAR_DEST017_WNA_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST017_WNA_UMUM', 'Kisaran harga menu pada artikel sumber mulai Rp25.000 per porsi.').
tariff_registration_note('TAR_DEST017_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST017_UMUM', 'Kisaran harga menu pada artikel sumber mulai Rp25.000 per porsi.').
tariff_registration_note('TAR_DEST018_WNI_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST018_WNI_UMUM', 'Kisaran harga menu pada artikel sumber sekitar Rp10.000-Rp20.000 per porsi.').
tariff_registration_note('TAR_DEST018_WNA_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST018_WNA_UMUM', 'Kisaran harga menu pada artikel sumber sekitar Rp10.000-Rp20.000 per porsi.').
tariff_registration_note('TAR_DEST018_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST018_UMUM', 'Kisaran harga menu pada artikel sumber sekitar Rp10.000-Rp20.000 per porsi.').
tariff_registration_note('TAR_DEST019_WNI_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST019_WNI_UMUM', 'Kisaran harga menu pada artikel sumber sekitar Rp25.000-Rp29.000 per porsi.').
tariff_registration_note('TAR_DEST019_WNA_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST019_WNA_UMUM', 'Kisaran harga menu pada artikel sumber sekitar Rp25.000-Rp29.000 per porsi.').
tariff_registration_note('TAR_DEST019_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST019_UMUM', 'Kisaran harga menu pada artikel sumber sekitar Rp25.000-Rp29.000 per porsi.').
tariff_registration_note('TAR_DEST020_WNI_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST020_WNI_UMUM', 'Kisaran harga menu pada artikel sumber mulai Rp20.000 per porsi.').
tariff_registration_note('TAR_DEST020_WNA_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST020_WNA_UMUM', 'Kisaran harga menu pada artikel sumber mulai Rp20.000 per porsi.').
tariff_registration_note('TAR_DEST020_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST020_UMUM', 'Kisaran harga menu pada artikel sumber mulai Rp20.000 per porsi.').
tariff_registration_note('TAR_DEST021_WNI_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST021_WNI_UMUM', 'Kisaran harga menu pada artikel sumber sekitar Rp12.000 per porsi.').
tariff_registration_note('TAR_DEST021_WNA_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST021_WNA_UMUM', 'Kisaran harga menu pada artikel sumber sekitar Rp12.000 per porsi.').
tariff_registration_note('TAR_DEST021_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST021_UMUM', 'Kisaran harga menu pada artikel sumber sekitar Rp12.000 per porsi.').
tariff_registration_note('TAR_DEST022_WNI_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST022_WNI_UMUM', 'Kisaran harga menu pada artikel sumber sekitar Rp30.000 per porsi.').
tariff_registration_note('TAR_DEST022_WNA_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST022_WNA_UMUM', 'Kisaran harga menu pada artikel sumber sekitar Rp30.000 per porsi.').
tariff_registration_note('TAR_DEST022_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST022_UMUM', 'Kisaran harga menu pada artikel sumber sekitar Rp30.000 per porsi.').
tariff_registration_note('TAR_DEST023_WNI_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST023_WNI_UMUM', 'Kisaran harga menu pada artikel sumber mulai Rp20.000 per porsi; tersedia pusat oleh-oleh sambal.').
tariff_registration_note('TAR_DEST023_WNA_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST023_WNA_UMUM', 'Kisaran harga menu pada artikel sumber mulai Rp20.000 per porsi; tersedia pusat oleh-oleh sambal.').
tariff_registration_note('TAR_DEST023_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST023_UMUM', 'Kisaran harga menu pada artikel sumber mulai Rp20.000 per porsi; tersedia pusat oleh-oleh sambal.').
tariff_registration_note('TAR_DEST024_WNI_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST024_WNI_UMUM', 'Kisaran harga menu pada artikel sumber mulai Rp24.000 per porsi.').
tariff_registration_note('TAR_DEST024_WNA_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST024_WNA_UMUM', 'Kisaran harga menu pada artikel sumber mulai Rp24.000 per porsi.').
tariff_registration_note('TAR_DEST024_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST024_UMUM', 'Kisaran harga menu pada artikel sumber mulai Rp24.000 per porsi.').
tariff_registration_note('TAR_DEST025_WNI_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST025_WNI_UMUM', 'Kisaran harga menu pada artikel sumber mulai Rp18.000 per porsi.').
tariff_registration_note('TAR_DEST025_WNA_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST025_WNA_UMUM', 'Kisaran harga menu pada artikel sumber mulai Rp18.000 per porsi.').
tariff_registration_note('TAR_DEST025_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST025_UMUM', 'Kisaran harga menu pada artikel sumber mulai Rp18.000 per porsi.').
tariff_registration_note('TAR_DEST026_WNI_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST026_WNI_UMUM', 'Mewakili kuliner khas Tahu Tek dari daftar Kemenpar; biaya makanan dibayar terpisah.').
tariff_registration_note('TAR_DEST026_WNA_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST026_WNA_UMUM', 'Mewakili kuliner khas Tahu Tek dari daftar Kemenpar; biaya makanan dibayar terpisah.').
tariff_registration_note('TAR_DEST026_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST026_UMUM', 'Mewakili kuliner khas Tahu Tek dari daftar Kemenpar; biaya makanan dibayar terpisah.').
tariff_registration_note('TAR_DEST027_WNI_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST027_WNI_UMUM', 'Mewakili kuliner khas Tahu Campur dari daftar Kemenpar; biaya makanan dibayar terpisah.').
tariff_registration_note('TAR_DEST027_WNA_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST027_WNA_UMUM', 'Mewakili kuliner khas Tahu Campur dari daftar Kemenpar; biaya makanan dibayar terpisah.').
tariff_registration_note('TAR_DEST027_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST027_UMUM', 'Mewakili kuliner khas Tahu Campur dari daftar Kemenpar; biaya makanan dibayar terpisah.').
tariff_registration_note('TAR_DEST028_WNI_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST028_WNI_UMUM', 'Mewakili kuliner khas Lontong Kupang dari daftar Kemenpar (lokasi aktif di Kota Surabaya); tutup setiap hari Minggu.').
tariff_registration_note('TAR_DEST028_WNA_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST028_WNA_UMUM', 'Mewakili kuliner khas Lontong Kupang dari daftar Kemenpar (lokasi aktif di Kota Surabaya); tutup setiap hari Minggu.').
tariff_registration_note('TAR_DEST028_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST028_UMUM', 'Mewakili kuliner khas Lontong Kupang dari daftar Kemenpar (lokasi aktif di Kota Surabaya); tutup setiap hari Minggu.').
tariff_registration_note('TAR_DEST029_WNI_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST029_WNI_UMUM', 'Mewakili kuliner khas Semanggi Surabaya dari daftar Kemenpar; biaya makanan dibayar terpisah.').
tariff_registration_note('TAR_DEST029_WNA_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST029_WNA_UMUM', 'Mewakili kuliner khas Semanggi Surabaya dari daftar Kemenpar; biaya makanan dibayar terpisah.').
tariff_registration_note('TAR_DEST029_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST029_UMUM', 'Mewakili kuliner khas Semanggi Surabaya dari daftar Kemenpar; biaya makanan dibayar terpisah.').
tariff_registration_note('TAR_DEST030_WNI_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST030_WNI_UMUM', 'Mewakili daftar kuliner DiscoverASR; biaya makanan dibayar terpisah.').
tariff_registration_note('TAR_DEST030_WNA_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST030_WNA_UMUM', 'Mewakili daftar kuliner DiscoverASR; biaya makanan dibayar terpisah.').
tariff_registration_note('TAR_DEST030_UMUM', 'Tidak ada tiket masuk (Rp0); biaya makan/konsumsi dibayar terpisah sesuai pesanan dan belum termasuk anggaran tiket paket.').
tariff_registration_note('TAR_DEST030_UMUM', 'Mewakili daftar kuliner DiscoverASR; biaya makanan dibayar terpisah.').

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
travel_time('TT_OSRM_mobil_LOC001_LOC015', 'LOC001', 'LOC015', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC001_LOC016', 'LOC001', 'LOC016', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC001_LOC017', 'LOC001', 'LOC017', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC001_LOC018', 'LOC001', 'LOC018', 'mobil', 'estimated', 1).
travel_time('TT_OSRM_mobil_LOC001_LOC019', 'LOC001', 'LOC019', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC001_LOC020', 'LOC001', 'LOC020', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC001_LOC021', 'LOC001', 'LOC021', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC001_LOC022', 'LOC001', 'LOC022', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC001_LOC023', 'LOC001', 'LOC023', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC001_LOC024', 'LOC001', 'LOC024', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC001_LOC025', 'LOC001', 'LOC025', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC001_LOC026', 'LOC001', 'LOC026', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC001_LOC027', 'LOC001', 'LOC027', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC001_LOC028', 'LOC001', 'LOC028', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC001_LOC029', 'LOC001', 'LOC029', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC001_LOC030', 'LOC001', 'LOC030', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC001_LOC031', 'LOC001', 'LOC031', 'mobil', 'estimated', 6).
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
travel_time('TT_OSRM_mobil_LOC002_LOC015', 'LOC002', 'LOC015', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC002_LOC016', 'LOC002', 'LOC016', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC002_LOC017', 'LOC002', 'LOC017', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC002_LOC018', 'LOC002', 'LOC018', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC002_LOC019', 'LOC002', 'LOC019', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC002_LOC020', 'LOC002', 'LOC020', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC002_LOC021', 'LOC002', 'LOC021', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC002_LOC022', 'LOC002', 'LOC022', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC002_LOC023', 'LOC002', 'LOC023', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC002_LOC024', 'LOC002', 'LOC024', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC002_LOC025', 'LOC002', 'LOC025', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC002_LOC026', 'LOC002', 'LOC026', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC002_LOC027', 'LOC002', 'LOC027', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC002_LOC028', 'LOC002', 'LOC028', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC002_LOC029', 'LOC002', 'LOC029', 'mobil', 'estimated', 14).
travel_time('TT_OSRM_mobil_LOC002_LOC030', 'LOC002', 'LOC030', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC002_LOC031', 'LOC002', 'LOC031', 'mobil', 'estimated', 8).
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
travel_time('TT_OSRM_mobil_LOC003_LOC015', 'LOC003', 'LOC015', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC003_LOC016', 'LOC003', 'LOC016', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC003_LOC017', 'LOC003', 'LOC017', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC003_LOC018', 'LOC003', 'LOC018', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC003_LOC019', 'LOC003', 'LOC019', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC003_LOC020', 'LOC003', 'LOC020', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC003_LOC021', 'LOC003', 'LOC021', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC003_LOC022', 'LOC003', 'LOC022', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC003_LOC023', 'LOC003', 'LOC023', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC003_LOC024', 'LOC003', 'LOC024', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC003_LOC025', 'LOC003', 'LOC025', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC003_LOC026', 'LOC003', 'LOC026', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC003_LOC027', 'LOC003', 'LOC027', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC003_LOC028', 'LOC003', 'LOC028', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC003_LOC029', 'LOC003', 'LOC029', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC003_LOC030', 'LOC003', 'LOC030', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC003_LOC031', 'LOC003', 'LOC031', 'mobil', 'estimated', 7).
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
travel_time('TT_OSRM_mobil_LOC004_LOC015', 'LOC004', 'LOC015', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC004_LOC016', 'LOC004', 'LOC016', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC004_LOC017', 'LOC004', 'LOC017', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC004_LOC018', 'LOC004', 'LOC018', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC004_LOC019', 'LOC004', 'LOC019', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC004_LOC020', 'LOC004', 'LOC020', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC004_LOC021', 'LOC004', 'LOC021', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC004_LOC022', 'LOC004', 'LOC022', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC004_LOC023', 'LOC004', 'LOC023', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC004_LOC024', 'LOC004', 'LOC024', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC004_LOC025', 'LOC004', 'LOC025', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC004_LOC026', 'LOC004', 'LOC026', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC004_LOC027', 'LOC004', 'LOC027', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC004_LOC028', 'LOC004', 'LOC028', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC004_LOC029', 'LOC004', 'LOC029', 'mobil', 'estimated', 13).
travel_time('TT_OSRM_mobil_LOC004_LOC030', 'LOC004', 'LOC030', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC004_LOC031', 'LOC004', 'LOC031', 'mobil', 'estimated', 8).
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
travel_time('TT_OSRM_mobil_LOC005_LOC015', 'LOC005', 'LOC015', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC005_LOC016', 'LOC005', 'LOC016', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC005_LOC017', 'LOC005', 'LOC017', 'mobil', 'estimated', 14).
travel_time('TT_OSRM_mobil_LOC005_LOC018', 'LOC005', 'LOC018', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC005_LOC019', 'LOC005', 'LOC019', 'mobil', 'estimated', 15).
travel_time('TT_OSRM_mobil_LOC005_LOC020', 'LOC005', 'LOC020', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC005_LOC021', 'LOC005', 'LOC021', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC005_LOC022', 'LOC005', 'LOC022', 'mobil', 'estimated', 13).
travel_time('TT_OSRM_mobil_LOC005_LOC023', 'LOC005', 'LOC023', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC005_LOC024', 'LOC005', 'LOC024', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC005_LOC025', 'LOC005', 'LOC025', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC005_LOC026', 'LOC005', 'LOC026', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC005_LOC027', 'LOC005', 'LOC027', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC005_LOC028', 'LOC005', 'LOC028', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC005_LOC029', 'LOC005', 'LOC029', 'mobil', 'estimated', 15).
travel_time('TT_OSRM_mobil_LOC005_LOC030', 'LOC005', 'LOC030', 'mobil', 'estimated', 14).
travel_time('TT_OSRM_mobil_LOC005_LOC031', 'LOC005', 'LOC031', 'mobil', 'estimated', 15).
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
travel_time('TT_OSRM_mobil_LOC006_LOC015', 'LOC006', 'LOC015', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC006_LOC016', 'LOC006', 'LOC016', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC006_LOC017', 'LOC006', 'LOC017', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC006_LOC018', 'LOC006', 'LOC018', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC006_LOC019', 'LOC006', 'LOC019', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC006_LOC020', 'LOC006', 'LOC020', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC006_LOC021', 'LOC006', 'LOC021', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC006_LOC022', 'LOC006', 'LOC022', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC006_LOC023', 'LOC006', 'LOC023', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC006_LOC024', 'LOC006', 'LOC024', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC006_LOC025', 'LOC006', 'LOC025', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC006_LOC026', 'LOC006', 'LOC026', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC006_LOC027', 'LOC006', 'LOC027', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC006_LOC028', 'LOC006', 'LOC028', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC006_LOC029', 'LOC006', 'LOC029', 'mobil', 'estimated', 14).
travel_time('TT_OSRM_mobil_LOC006_LOC030', 'LOC006', 'LOC030', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC006_LOC031', 'LOC006', 'LOC031', 'mobil', 'estimated', 8).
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
travel_time('TT_OSRM_mobil_LOC007_LOC015', 'LOC007', 'LOC015', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC007_LOC016', 'LOC007', 'LOC016', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC007_LOC017', 'LOC007', 'LOC017', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC007_LOC018', 'LOC007', 'LOC018', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC007_LOC019', 'LOC007', 'LOC019', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC007_LOC020', 'LOC007', 'LOC020', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC007_LOC021', 'LOC007', 'LOC021', 'mobil', 'estimated', 1).
travel_time('TT_OSRM_mobil_LOC007_LOC022', 'LOC007', 'LOC022', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC007_LOC023', 'LOC007', 'LOC023', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC007_LOC024', 'LOC007', 'LOC024', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC007_LOC025', 'LOC007', 'LOC025', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC007_LOC026', 'LOC007', 'LOC026', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC007_LOC027', 'LOC007', 'LOC027', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC007_LOC028', 'LOC007', 'LOC028', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC007_LOC029', 'LOC007', 'LOC029', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC007_LOC030', 'LOC007', 'LOC030', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC007_LOC031', 'LOC007', 'LOC031', 'mobil', 'estimated', 7).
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
travel_time('TT_OSRM_mobil_LOC008_LOC015', 'LOC008', 'LOC015', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC008_LOC016', 'LOC008', 'LOC016', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC008_LOC017', 'LOC008', 'LOC017', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC008_LOC018', 'LOC008', 'LOC018', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC008_LOC019', 'LOC008', 'LOC019', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC008_LOC020', 'LOC008', 'LOC020', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC008_LOC021', 'LOC008', 'LOC021', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC008_LOC022', 'LOC008', 'LOC022', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC008_LOC023', 'LOC008', 'LOC023', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC008_LOC024', 'LOC008', 'LOC024', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC008_LOC025', 'LOC008', 'LOC025', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC008_LOC026', 'LOC008', 'LOC026', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC008_LOC027', 'LOC008', 'LOC027', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC008_LOC028', 'LOC008', 'LOC028', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC008_LOC029', 'LOC008', 'LOC029', 'mobil', 'estimated', 13).
travel_time('TT_OSRM_mobil_LOC008_LOC030', 'LOC008', 'LOC030', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC008_LOC031', 'LOC008', 'LOC031', 'mobil', 'estimated', 8).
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
travel_time('TT_OSRM_mobil_LOC009_LOC015', 'LOC009', 'LOC015', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC009_LOC016', 'LOC009', 'LOC016', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC009_LOC017', 'LOC009', 'LOC017', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC009_LOC018', 'LOC009', 'LOC018', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC009_LOC019', 'LOC009', 'LOC019', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC009_LOC020', 'LOC009', 'LOC020', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC009_LOC021', 'LOC009', 'LOC021', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC009_LOC022', 'LOC009', 'LOC022', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC009_LOC023', 'LOC009', 'LOC023', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC009_LOC024', 'LOC009', 'LOC024', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC009_LOC025', 'LOC009', 'LOC025', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC009_LOC026', 'LOC009', 'LOC026', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC009_LOC027', 'LOC009', 'LOC027', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC009_LOC028', 'LOC009', 'LOC028', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC009_LOC029', 'LOC009', 'LOC029', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC009_LOC030', 'LOC009', 'LOC030', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC009_LOC031', 'LOC009', 'LOC031', 'mobil', 'estimated', 8).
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
travel_time('TT_OSRM_mobil_LOC010_LOC015', 'LOC010', 'LOC015', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC010_LOC016', 'LOC010', 'LOC016', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC010_LOC017', 'LOC010', 'LOC017', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC010_LOC018', 'LOC010', 'LOC018', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC010_LOC019', 'LOC010', 'LOC019', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC010_LOC020', 'LOC010', 'LOC020', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC010_LOC021', 'LOC010', 'LOC021', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC010_LOC022', 'LOC010', 'LOC022', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC010_LOC023', 'LOC010', 'LOC023', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC010_LOC024', 'LOC010', 'LOC024', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC010_LOC025', 'LOC010', 'LOC025', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC010_LOC026', 'LOC010', 'LOC026', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC010_LOC027', 'LOC010', 'LOC027', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC010_LOC028', 'LOC010', 'LOC028', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC010_LOC029', 'LOC010', 'LOC029', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC010_LOC030', 'LOC010', 'LOC030', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC010_LOC031', 'LOC010', 'LOC031', 'mobil', 'estimated', 2).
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
travel_time('TT_OSRM_mobil_LOC011_LOC015', 'LOC011', 'LOC015', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC011_LOC016', 'LOC011', 'LOC016', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC011_LOC017', 'LOC011', 'LOC017', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC011_LOC018', 'LOC011', 'LOC018', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC011_LOC019', 'LOC011', 'LOC019', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC011_LOC020', 'LOC011', 'LOC020', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC011_LOC021', 'LOC011', 'LOC021', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC011_LOC022', 'LOC011', 'LOC022', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC011_LOC023', 'LOC011', 'LOC023', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC011_LOC024', 'LOC011', 'LOC024', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC011_LOC025', 'LOC011', 'LOC025', 'mobil', 'estimated', 1).
travel_time('TT_OSRM_mobil_LOC011_LOC026', 'LOC011', 'LOC026', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC011_LOC027', 'LOC011', 'LOC027', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC011_LOC028', 'LOC011', 'LOC028', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC011_LOC029', 'LOC011', 'LOC029', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC011_LOC030', 'LOC011', 'LOC030', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC011_LOC031', 'LOC011', 'LOC031', 'mobil', 'estimated', 5).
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
travel_time('TT_OSRM_mobil_LOC012_LOC015', 'LOC012', 'LOC015', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC012_LOC016', 'LOC012', 'LOC016', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC012_LOC017', 'LOC012', 'LOC017', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC012_LOC018', 'LOC012', 'LOC018', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC012_LOC019', 'LOC012', 'LOC019', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC012_LOC020', 'LOC012', 'LOC020', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC012_LOC021', 'LOC012', 'LOC021', 'mobil', 'estimated', 1).
travel_time('TT_OSRM_mobil_LOC012_LOC022', 'LOC012', 'LOC022', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC012_LOC023', 'LOC012', 'LOC023', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC012_LOC024', 'LOC012', 'LOC024', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC012_LOC025', 'LOC012', 'LOC025', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC012_LOC026', 'LOC012', 'LOC026', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC012_LOC027', 'LOC012', 'LOC027', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC012_LOC028', 'LOC012', 'LOC028', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC012_LOC029', 'LOC012', 'LOC029', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC012_LOC030', 'LOC012', 'LOC030', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC012_LOC031', 'LOC012', 'LOC031', 'mobil', 'estimated', 7).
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
travel_time('TT_OSRM_mobil_LOC013_LOC015', 'LOC013', 'LOC015', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC013_LOC016', 'LOC013', 'LOC016', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC013_LOC017', 'LOC013', 'LOC017', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC013_LOC018', 'LOC013', 'LOC018', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC013_LOC019', 'LOC013', 'LOC019', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC013_LOC020', 'LOC013', 'LOC020', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC013_LOC021', 'LOC013', 'LOC021', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC013_LOC022', 'LOC013', 'LOC022', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC013_LOC023', 'LOC013', 'LOC023', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC013_LOC024', 'LOC013', 'LOC024', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC013_LOC025', 'LOC013', 'LOC025', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC013_LOC026', 'LOC013', 'LOC026', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC013_LOC027', 'LOC013', 'LOC027', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC013_LOC028', 'LOC013', 'LOC028', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC013_LOC029', 'LOC013', 'LOC029', 'mobil', 'estimated', 13).
travel_time('TT_OSRM_mobil_LOC013_LOC030', 'LOC013', 'LOC030', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC013_LOC031', 'LOC013', 'LOC031', 'mobil', 'estimated', 8).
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
travel_time('TT_OSRM_mobil_LOC014_LOC015', 'LOC014', 'LOC015', 'mobil', 'estimated', 13).
travel_time('TT_OSRM_mobil_LOC014_LOC016', 'LOC014', 'LOC016', 'mobil', 'estimated', 13).
travel_time('TT_OSRM_mobil_LOC014_LOC017', 'LOC014', 'LOC017', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC014_LOC018', 'LOC014', 'LOC018', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC014_LOC019', 'LOC014', 'LOC019', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC014_LOC020', 'LOC014', 'LOC020', 'mobil', 'estimated', 13).
travel_time('TT_OSRM_mobil_LOC014_LOC021', 'LOC014', 'LOC021', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC014_LOC022', 'LOC014', 'LOC022', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC014_LOC023', 'LOC014', 'LOC023', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC014_LOC024', 'LOC014', 'LOC024', 'mobil', 'estimated', 14).
travel_time('TT_OSRM_mobil_LOC014_LOC025', 'LOC014', 'LOC025', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC014_LOC026', 'LOC014', 'LOC026', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC014_LOC027', 'LOC014', 'LOC027', 'mobil', 'estimated', 13).
travel_time('TT_OSRM_mobil_LOC014_LOC028', 'LOC014', 'LOC028', 'mobil', 'estimated', 13).
travel_time('TT_OSRM_mobil_LOC014_LOC029', 'LOC014', 'LOC029', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC014_LOC030', 'LOC014', 'LOC030', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC014_LOC031', 'LOC014', 'LOC031', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC015_LOC001', 'LOC015', 'LOC001', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC015_LOC002', 'LOC015', 'LOC002', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC015_LOC003', 'LOC015', 'LOC003', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC015_LOC004', 'LOC015', 'LOC004', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC015_LOC005', 'LOC015', 'LOC005', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC015_LOC006', 'LOC015', 'LOC006', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC015_LOC007', 'LOC015', 'LOC007', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC015_LOC008', 'LOC015', 'LOC008', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC015_LOC009', 'LOC015', 'LOC009', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC015_LOC010', 'LOC015', 'LOC010', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC015_LOC011', 'LOC015', 'LOC011', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC015_LOC012', 'LOC015', 'LOC012', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC015_LOC013', 'LOC015', 'LOC013', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC015_LOC014', 'LOC015', 'LOC014', 'mobil', 'estimated', 14).
travel_time('TT_OSRM_mobil_LOC015_LOC016', 'LOC015', 'LOC016', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC015_LOC017', 'LOC015', 'LOC017', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC015_LOC018', 'LOC015', 'LOC018', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC015_LOC019', 'LOC015', 'LOC019', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC015_LOC020', 'LOC015', 'LOC020', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC015_LOC021', 'LOC015', 'LOC021', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC015_LOC022', 'LOC015', 'LOC022', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC015_LOC023', 'LOC015', 'LOC023', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC015_LOC024', 'LOC015', 'LOC024', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC015_LOC025', 'LOC015', 'LOC025', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC015_LOC026', 'LOC015', 'LOC026', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC015_LOC027', 'LOC015', 'LOC027', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC015_LOC028', 'LOC015', 'LOC028', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC015_LOC029', 'LOC015', 'LOC029', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC015_LOC030', 'LOC015', 'LOC030', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC015_LOC031', 'LOC015', 'LOC031', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC016_LOC001', 'LOC016', 'LOC001', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC016_LOC002', 'LOC016', 'LOC002', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC016_LOC003', 'LOC016', 'LOC003', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC016_LOC004', 'LOC016', 'LOC004', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC016_LOC005', 'LOC016', 'LOC005', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC016_LOC006', 'LOC016', 'LOC006', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC016_LOC007', 'LOC016', 'LOC007', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC016_LOC008', 'LOC016', 'LOC008', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC016_LOC009', 'LOC016', 'LOC009', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC016_LOC010', 'LOC016', 'LOC010', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC016_LOC011', 'LOC016', 'LOC011', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC016_LOC012', 'LOC016', 'LOC012', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC016_LOC013', 'LOC016', 'LOC013', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC016_LOC014', 'LOC016', 'LOC014', 'mobil', 'estimated', 14).
travel_time('TT_OSRM_mobil_LOC016_LOC015', 'LOC016', 'LOC015', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC016_LOC017', 'LOC016', 'LOC017', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC016_LOC018', 'LOC016', 'LOC018', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC016_LOC019', 'LOC016', 'LOC019', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC016_LOC020', 'LOC016', 'LOC020', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC016_LOC021', 'LOC016', 'LOC021', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC016_LOC022', 'LOC016', 'LOC022', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC016_LOC023', 'LOC016', 'LOC023', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC016_LOC024', 'LOC016', 'LOC024', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC016_LOC025', 'LOC016', 'LOC025', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC016_LOC026', 'LOC016', 'LOC026', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC016_LOC027', 'LOC016', 'LOC027', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC016_LOC028', 'LOC016', 'LOC028', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC016_LOC029', 'LOC016', 'LOC029', 'mobil', 'estimated', 14).
travel_time('TT_OSRM_mobil_LOC016_LOC030', 'LOC016', 'LOC030', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC016_LOC031', 'LOC016', 'LOC031', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC017_LOC001', 'LOC017', 'LOC001', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC017_LOC002', 'LOC017', 'LOC002', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC017_LOC003', 'LOC017', 'LOC003', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC017_LOC004', 'LOC017', 'LOC004', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC017_LOC005', 'LOC017', 'LOC005', 'mobil', 'estimated', 14).
travel_time('TT_OSRM_mobil_LOC017_LOC006', 'LOC017', 'LOC006', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC017_LOC007', 'LOC017', 'LOC007', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC017_LOC008', 'LOC017', 'LOC008', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC017_LOC009', 'LOC017', 'LOC009', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC017_LOC010', 'LOC017', 'LOC010', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC017_LOC011', 'LOC017', 'LOC011', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC017_LOC012', 'LOC017', 'LOC012', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC017_LOC013', 'LOC017', 'LOC013', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC017_LOC014', 'LOC017', 'LOC014', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC017_LOC015', 'LOC017', 'LOC015', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC017_LOC016', 'LOC017', 'LOC016', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC017_LOC018', 'LOC017', 'LOC018', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC017_LOC019', 'LOC017', 'LOC019', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC017_LOC020', 'LOC017', 'LOC020', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC017_LOC021', 'LOC017', 'LOC021', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC017_LOC022', 'LOC017', 'LOC022', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC017_LOC023', 'LOC017', 'LOC023', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC017_LOC024', 'LOC017', 'LOC024', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC017_LOC025', 'LOC017', 'LOC025', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC017_LOC026', 'LOC017', 'LOC026', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC017_LOC027', 'LOC017', 'LOC027', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC017_LOC028', 'LOC017', 'LOC028', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC017_LOC029', 'LOC017', 'LOC029', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC017_LOC030', 'LOC017', 'LOC030', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC017_LOC031', 'LOC017', 'LOC031', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC018_LOC001', 'LOC018', 'LOC001', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC018_LOC002', 'LOC018', 'LOC002', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC018_LOC003', 'LOC018', 'LOC003', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC018_LOC004', 'LOC018', 'LOC004', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC018_LOC005', 'LOC018', 'LOC005', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC018_LOC006', 'LOC018', 'LOC006', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC018_LOC007', 'LOC018', 'LOC007', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC018_LOC008', 'LOC018', 'LOC008', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC018_LOC009', 'LOC018', 'LOC009', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC018_LOC010', 'LOC018', 'LOC010', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC018_LOC011', 'LOC018', 'LOC011', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC018_LOC012', 'LOC018', 'LOC012', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC018_LOC013', 'LOC018', 'LOC013', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC018_LOC014', 'LOC018', 'LOC014', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC018_LOC015', 'LOC018', 'LOC015', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC018_LOC016', 'LOC018', 'LOC016', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC018_LOC017', 'LOC018', 'LOC017', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC018_LOC019', 'LOC018', 'LOC019', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC018_LOC020', 'LOC018', 'LOC020', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC018_LOC021', 'LOC018', 'LOC021', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC018_LOC022', 'LOC018', 'LOC022', 'mobil', 'estimated', 1).
travel_time('TT_OSRM_mobil_LOC018_LOC023', 'LOC018', 'LOC023', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC018_LOC024', 'LOC018', 'LOC024', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC018_LOC025', 'LOC018', 'LOC025', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC018_LOC026', 'LOC018', 'LOC026', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC018_LOC027', 'LOC018', 'LOC027', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC018_LOC028', 'LOC018', 'LOC028', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC018_LOC029', 'LOC018', 'LOC029', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC018_LOC030', 'LOC018', 'LOC030', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC018_LOC031', 'LOC018', 'LOC031', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC019_LOC001', 'LOC019', 'LOC001', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC019_LOC002', 'LOC019', 'LOC002', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC019_LOC003', 'LOC019', 'LOC003', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC019_LOC004', 'LOC019', 'LOC004', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC019_LOC005', 'LOC019', 'LOC005', 'mobil', 'estimated', 14).
travel_time('TT_OSRM_mobil_LOC019_LOC006', 'LOC019', 'LOC006', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC019_LOC007', 'LOC019', 'LOC007', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC019_LOC008', 'LOC019', 'LOC008', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC019_LOC009', 'LOC019', 'LOC009', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC019_LOC010', 'LOC019', 'LOC010', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC019_LOC011', 'LOC019', 'LOC011', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC019_LOC012', 'LOC019', 'LOC012', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC019_LOC013', 'LOC019', 'LOC013', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC019_LOC014', 'LOC019', 'LOC014', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC019_LOC015', 'LOC019', 'LOC015', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC019_LOC016', 'LOC019', 'LOC016', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC019_LOC017', 'LOC019', 'LOC017', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC019_LOC018', 'LOC019', 'LOC018', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC019_LOC020', 'LOC019', 'LOC020', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC019_LOC021', 'LOC019', 'LOC021', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC019_LOC022', 'LOC019', 'LOC022', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC019_LOC023', 'LOC019', 'LOC023', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC019_LOC024', 'LOC019', 'LOC024', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC019_LOC025', 'LOC019', 'LOC025', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC019_LOC026', 'LOC019', 'LOC026', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC019_LOC027', 'LOC019', 'LOC027', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC019_LOC028', 'LOC019', 'LOC028', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC019_LOC029', 'LOC019', 'LOC029', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC019_LOC030', 'LOC019', 'LOC030', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC019_LOC031', 'LOC019', 'LOC031', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC020_LOC001', 'LOC020', 'LOC001', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC020_LOC002', 'LOC020', 'LOC002', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC020_LOC003', 'LOC020', 'LOC003', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC020_LOC004', 'LOC020', 'LOC004', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC020_LOC005', 'LOC020', 'LOC005', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC020_LOC006', 'LOC020', 'LOC006', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC020_LOC007', 'LOC020', 'LOC007', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC020_LOC008', 'LOC020', 'LOC008', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC020_LOC009', 'LOC020', 'LOC009', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC020_LOC010', 'LOC020', 'LOC010', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC020_LOC011', 'LOC020', 'LOC011', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC020_LOC012', 'LOC020', 'LOC012', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC020_LOC013', 'LOC020', 'LOC013', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC020_LOC014', 'LOC020', 'LOC014', 'mobil', 'estimated', 14).
travel_time('TT_OSRM_mobil_LOC020_LOC015', 'LOC020', 'LOC015', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC020_LOC016', 'LOC020', 'LOC016', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC020_LOC017', 'LOC020', 'LOC017', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC020_LOC018', 'LOC020', 'LOC018', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC020_LOC019', 'LOC020', 'LOC019', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC020_LOC021', 'LOC020', 'LOC021', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC020_LOC022', 'LOC020', 'LOC022', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC020_LOC023', 'LOC020', 'LOC023', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC020_LOC024', 'LOC020', 'LOC024', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC020_LOC025', 'LOC020', 'LOC025', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC020_LOC026', 'LOC020', 'LOC026', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC020_LOC027', 'LOC020', 'LOC027', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC020_LOC028', 'LOC020', 'LOC028', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC020_LOC029', 'LOC020', 'LOC029', 'mobil', 'estimated', 13).
travel_time('TT_OSRM_mobil_LOC020_LOC030', 'LOC020', 'LOC030', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC020_LOC031', 'LOC020', 'LOC031', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC021_LOC001', 'LOC021', 'LOC001', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC021_LOC002', 'LOC021', 'LOC002', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC021_LOC003', 'LOC021', 'LOC003', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC021_LOC004', 'LOC021', 'LOC004', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC021_LOC005', 'LOC021', 'LOC005', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC021_LOC006', 'LOC021', 'LOC006', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC021_LOC007', 'LOC021', 'LOC007', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC021_LOC008', 'LOC021', 'LOC008', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC021_LOC009', 'LOC021', 'LOC009', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC021_LOC010', 'LOC021', 'LOC010', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC021_LOC011', 'LOC021', 'LOC011', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC021_LOC012', 'LOC021', 'LOC012', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC021_LOC013', 'LOC021', 'LOC013', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC021_LOC014', 'LOC021', 'LOC014', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC021_LOC015', 'LOC021', 'LOC015', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC021_LOC016', 'LOC021', 'LOC016', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC021_LOC017', 'LOC021', 'LOC017', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC021_LOC018', 'LOC021', 'LOC018', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC021_LOC019', 'LOC021', 'LOC019', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC021_LOC020', 'LOC021', 'LOC020', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC021_LOC022', 'LOC021', 'LOC022', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC021_LOC023', 'LOC021', 'LOC023', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC021_LOC024', 'LOC021', 'LOC024', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC021_LOC025', 'LOC021', 'LOC025', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC021_LOC026', 'LOC021', 'LOC026', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC021_LOC027', 'LOC021', 'LOC027', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC021_LOC028', 'LOC021', 'LOC028', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC021_LOC029', 'LOC021', 'LOC029', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC021_LOC030', 'LOC021', 'LOC030', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC021_LOC031', 'LOC021', 'LOC031', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC022_LOC001', 'LOC022', 'LOC001', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC022_LOC002', 'LOC022', 'LOC002', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC022_LOC003', 'LOC022', 'LOC003', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC022_LOC004', 'LOC022', 'LOC004', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC022_LOC005', 'LOC022', 'LOC005', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC022_LOC006', 'LOC022', 'LOC006', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC022_LOC007', 'LOC022', 'LOC007', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC022_LOC008', 'LOC022', 'LOC008', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC022_LOC009', 'LOC022', 'LOC009', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC022_LOC010', 'LOC022', 'LOC010', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC022_LOC011', 'LOC022', 'LOC011', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC022_LOC012', 'LOC022', 'LOC012', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC022_LOC013', 'LOC022', 'LOC013', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC022_LOC014', 'LOC022', 'LOC014', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC022_LOC015', 'LOC022', 'LOC015', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC022_LOC016', 'LOC022', 'LOC016', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC022_LOC017', 'LOC022', 'LOC017', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC022_LOC018', 'LOC022', 'LOC018', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC022_LOC019', 'LOC022', 'LOC019', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC022_LOC020', 'LOC022', 'LOC020', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC022_LOC021', 'LOC022', 'LOC021', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC022_LOC023', 'LOC022', 'LOC023', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC022_LOC024', 'LOC022', 'LOC024', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC022_LOC025', 'LOC022', 'LOC025', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC022_LOC026', 'LOC022', 'LOC026', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC022_LOC027', 'LOC022', 'LOC027', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC022_LOC028', 'LOC022', 'LOC028', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC022_LOC029', 'LOC022', 'LOC029', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC022_LOC030', 'LOC022', 'LOC030', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC022_LOC031', 'LOC022', 'LOC031', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC023_LOC001', 'LOC023', 'LOC001', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC023_LOC002', 'LOC023', 'LOC002', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC023_LOC003', 'LOC023', 'LOC003', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC023_LOC004', 'LOC023', 'LOC004', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC023_LOC005', 'LOC023', 'LOC005', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC023_LOC006', 'LOC023', 'LOC006', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC023_LOC007', 'LOC023', 'LOC007', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC023_LOC008', 'LOC023', 'LOC008', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC023_LOC009', 'LOC023', 'LOC009', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC023_LOC010', 'LOC023', 'LOC010', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC023_LOC011', 'LOC023', 'LOC011', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC023_LOC012', 'LOC023', 'LOC012', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC023_LOC013', 'LOC023', 'LOC013', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC023_LOC014', 'LOC023', 'LOC014', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC023_LOC015', 'LOC023', 'LOC015', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC023_LOC016', 'LOC023', 'LOC016', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC023_LOC017', 'LOC023', 'LOC017', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC023_LOC018', 'LOC023', 'LOC018', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC023_LOC019', 'LOC023', 'LOC019', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC023_LOC020', 'LOC023', 'LOC020', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC023_LOC021', 'LOC023', 'LOC021', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC023_LOC022', 'LOC023', 'LOC022', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC023_LOC024', 'LOC023', 'LOC024', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC023_LOC025', 'LOC023', 'LOC025', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC023_LOC026', 'LOC023', 'LOC026', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC023_LOC027', 'LOC023', 'LOC027', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC023_LOC028', 'LOC023', 'LOC028', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC023_LOC029', 'LOC023', 'LOC029', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC023_LOC030', 'LOC023', 'LOC030', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC023_LOC031', 'LOC023', 'LOC031', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC024_LOC001', 'LOC024', 'LOC001', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC024_LOC002', 'LOC024', 'LOC002', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC024_LOC003', 'LOC024', 'LOC003', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC024_LOC004', 'LOC024', 'LOC004', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC024_LOC005', 'LOC024', 'LOC005', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC024_LOC006', 'LOC024', 'LOC006', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC024_LOC007', 'LOC024', 'LOC007', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC024_LOC008', 'LOC024', 'LOC008', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC024_LOC009', 'LOC024', 'LOC009', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC024_LOC010', 'LOC024', 'LOC010', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC024_LOC011', 'LOC024', 'LOC011', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC024_LOC012', 'LOC024', 'LOC012', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC024_LOC013', 'LOC024', 'LOC013', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC024_LOC014', 'LOC024', 'LOC014', 'mobil', 'estimated', 13).
travel_time('TT_OSRM_mobil_LOC024_LOC015', 'LOC024', 'LOC015', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC024_LOC016', 'LOC024', 'LOC016', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC024_LOC017', 'LOC024', 'LOC017', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC024_LOC018', 'LOC024', 'LOC018', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC024_LOC019', 'LOC024', 'LOC019', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC024_LOC020', 'LOC024', 'LOC020', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC024_LOC021', 'LOC024', 'LOC021', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC024_LOC022', 'LOC024', 'LOC022', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC024_LOC023', 'LOC024', 'LOC023', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC024_LOC025', 'LOC024', 'LOC025', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC024_LOC026', 'LOC024', 'LOC026', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC024_LOC027', 'LOC024', 'LOC027', 'mobil', 'estimated', 1).
travel_time('TT_OSRM_mobil_LOC024_LOC028', 'LOC024', 'LOC028', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC024_LOC029', 'LOC024', 'LOC029', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC024_LOC030', 'LOC024', 'LOC030', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC024_LOC031', 'LOC024', 'LOC031', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC025_LOC001', 'LOC025', 'LOC001', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC025_LOC002', 'LOC025', 'LOC002', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC025_LOC003', 'LOC025', 'LOC003', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC025_LOC004', 'LOC025', 'LOC004', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC025_LOC005', 'LOC025', 'LOC005', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC025_LOC006', 'LOC025', 'LOC006', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC025_LOC007', 'LOC025', 'LOC007', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC025_LOC008', 'LOC025', 'LOC008', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC025_LOC009', 'LOC025', 'LOC009', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC025_LOC010', 'LOC025', 'LOC010', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC025_LOC011', 'LOC025', 'LOC011', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC025_LOC012', 'LOC025', 'LOC012', 'mobil', 'estimated', 1).
travel_time('TT_OSRM_mobil_LOC025_LOC013', 'LOC025', 'LOC013', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC025_LOC014', 'LOC025', 'LOC014', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC025_LOC015', 'LOC025', 'LOC015', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC025_LOC016', 'LOC025', 'LOC016', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC025_LOC017', 'LOC025', 'LOC017', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC025_LOC018', 'LOC025', 'LOC018', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC025_LOC019', 'LOC025', 'LOC019', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC025_LOC020', 'LOC025', 'LOC020', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC025_LOC021', 'LOC025', 'LOC021', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC025_LOC022', 'LOC025', 'LOC022', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC025_LOC023', 'LOC025', 'LOC023', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC025_LOC024', 'LOC025', 'LOC024', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC025_LOC026', 'LOC025', 'LOC026', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC025_LOC027', 'LOC025', 'LOC027', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC025_LOC028', 'LOC025', 'LOC028', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC025_LOC029', 'LOC025', 'LOC029', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC025_LOC030', 'LOC025', 'LOC030', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC025_LOC031', 'LOC025', 'LOC031', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC026_LOC001', 'LOC026', 'LOC001', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC026_LOC002', 'LOC026', 'LOC002', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC026_LOC003', 'LOC026', 'LOC003', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC026_LOC004', 'LOC026', 'LOC004', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC026_LOC005', 'LOC026', 'LOC005', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC026_LOC006', 'LOC026', 'LOC006', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC026_LOC007', 'LOC026', 'LOC007', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC026_LOC008', 'LOC026', 'LOC008', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC026_LOC009', 'LOC026', 'LOC009', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC026_LOC010', 'LOC026', 'LOC010', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC026_LOC011', 'LOC026', 'LOC011', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC026_LOC012', 'LOC026', 'LOC012', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC026_LOC013', 'LOC026', 'LOC013', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC026_LOC014', 'LOC026', 'LOC014', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC026_LOC015', 'LOC026', 'LOC015', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC026_LOC016', 'LOC026', 'LOC016', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC026_LOC017', 'LOC026', 'LOC017', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC026_LOC018', 'LOC026', 'LOC018', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC026_LOC019', 'LOC026', 'LOC019', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC026_LOC020', 'LOC026', 'LOC020', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC026_LOC021', 'LOC026', 'LOC021', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC026_LOC022', 'LOC026', 'LOC022', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC026_LOC023', 'LOC026', 'LOC023', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC026_LOC024', 'LOC026', 'LOC024', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC026_LOC025', 'LOC026', 'LOC025', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC026_LOC027', 'LOC026', 'LOC027', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC026_LOC028', 'LOC026', 'LOC028', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC026_LOC029', 'LOC026', 'LOC029', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC026_LOC030', 'LOC026', 'LOC030', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC026_LOC031', 'LOC026', 'LOC031', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC027_LOC001', 'LOC027', 'LOC001', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC027_LOC002', 'LOC027', 'LOC002', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC027_LOC003', 'LOC027', 'LOC003', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC027_LOC004', 'LOC027', 'LOC004', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC027_LOC005', 'LOC027', 'LOC005', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC027_LOC006', 'LOC027', 'LOC006', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC027_LOC007', 'LOC027', 'LOC007', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC027_LOC008', 'LOC027', 'LOC008', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC027_LOC009', 'LOC027', 'LOC009', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC027_LOC010', 'LOC027', 'LOC010', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC027_LOC011', 'LOC027', 'LOC011', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC027_LOC012', 'LOC027', 'LOC012', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC027_LOC013', 'LOC027', 'LOC013', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC027_LOC014', 'LOC027', 'LOC014', 'mobil', 'estimated', 13).
travel_time('TT_OSRM_mobil_LOC027_LOC015', 'LOC027', 'LOC015', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC027_LOC016', 'LOC027', 'LOC016', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC027_LOC017', 'LOC027', 'LOC017', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC027_LOC018', 'LOC027', 'LOC018', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC027_LOC019', 'LOC027', 'LOC019', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC027_LOC020', 'LOC027', 'LOC020', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC027_LOC021', 'LOC027', 'LOC021', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC027_LOC022', 'LOC027', 'LOC022', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC027_LOC023', 'LOC027', 'LOC023', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC027_LOC024', 'LOC027', 'LOC024', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC027_LOC025', 'LOC027', 'LOC025', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC027_LOC026', 'LOC027', 'LOC026', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC027_LOC028', 'LOC027', 'LOC028', 'mobil', 'estimated', 3).
travel_time('TT_OSRM_mobil_LOC027_LOC029', 'LOC027', 'LOC029', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC027_LOC030', 'LOC027', 'LOC030', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC027_LOC031', 'LOC027', 'LOC031', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC028_LOC001', 'LOC028', 'LOC001', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC028_LOC002', 'LOC028', 'LOC002', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC028_LOC003', 'LOC028', 'LOC003', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC028_LOC004', 'LOC028', 'LOC004', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC028_LOC005', 'LOC028', 'LOC005', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC028_LOC006', 'LOC028', 'LOC006', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC028_LOC007', 'LOC028', 'LOC007', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC028_LOC008', 'LOC028', 'LOC008', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC028_LOC009', 'LOC028', 'LOC009', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC028_LOC010', 'LOC028', 'LOC010', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC028_LOC011', 'LOC028', 'LOC011', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC028_LOC012', 'LOC028', 'LOC012', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC028_LOC013', 'LOC028', 'LOC013', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC028_LOC014', 'LOC028', 'LOC014', 'mobil', 'estimated', 13).
travel_time('TT_OSRM_mobil_LOC028_LOC015', 'LOC028', 'LOC015', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC028_LOC016', 'LOC028', 'LOC016', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC028_LOC017', 'LOC028', 'LOC017', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC028_LOC018', 'LOC028', 'LOC018', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC028_LOC019', 'LOC028', 'LOC019', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC028_LOC020', 'LOC028', 'LOC020', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC028_LOC021', 'LOC028', 'LOC021', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC028_LOC022', 'LOC028', 'LOC022', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC028_LOC023', 'LOC028', 'LOC023', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC028_LOC024', 'LOC028', 'LOC024', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC028_LOC025', 'LOC028', 'LOC025', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC028_LOC026', 'LOC028', 'LOC026', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC028_LOC027', 'LOC028', 'LOC027', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC028_LOC029', 'LOC028', 'LOC029', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC028_LOC030', 'LOC028', 'LOC030', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC028_LOC031', 'LOC028', 'LOC031', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC029_LOC001', 'LOC029', 'LOC001', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC029_LOC002', 'LOC029', 'LOC002', 'mobil', 'estimated', 14).
travel_time('TT_OSRM_mobil_LOC029_LOC003', 'LOC029', 'LOC003', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC029_LOC004', 'LOC029', 'LOC004', 'mobil', 'estimated', 13).
travel_time('TT_OSRM_mobil_LOC029_LOC005', 'LOC029', 'LOC005', 'mobil', 'estimated', 17).
travel_time('TT_OSRM_mobil_LOC029_LOC006', 'LOC029', 'LOC006', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC029_LOC007', 'LOC029', 'LOC007', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC029_LOC008', 'LOC029', 'LOC008', 'mobil', 'estimated', 14).
travel_time('TT_OSRM_mobil_LOC029_LOC009', 'LOC029', 'LOC009', 'mobil', 'estimated', 13).
travel_time('TT_OSRM_mobil_LOC029_LOC010', 'LOC029', 'LOC010', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC029_LOC011', 'LOC029', 'LOC011', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC029_LOC012', 'LOC029', 'LOC012', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC029_LOC013', 'LOC029', 'LOC013', 'mobil', 'estimated', 14).
travel_time('TT_OSRM_mobil_LOC029_LOC014', 'LOC029', 'LOC014', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC029_LOC015', 'LOC029', 'LOC015', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC029_LOC016', 'LOC029', 'LOC016', 'mobil', 'estimated', 14).
travel_time('TT_OSRM_mobil_LOC029_LOC017', 'LOC029', 'LOC017', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC029_LOC018', 'LOC029', 'LOC018', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC029_LOC019', 'LOC029', 'LOC019', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC029_LOC020', 'LOC029', 'LOC020', 'mobil', 'estimated', 13).
travel_time('TT_OSRM_mobil_LOC029_LOC021', 'LOC029', 'LOC021', 'mobil', 'estimated', 13).
travel_time('TT_OSRM_mobil_LOC029_LOC022', 'LOC029', 'LOC022', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC029_LOC023', 'LOC029', 'LOC023', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC029_LOC024', 'LOC029', 'LOC024', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC029_LOC025', 'LOC029', 'LOC025', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC029_LOC026', 'LOC029', 'LOC026', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC029_LOC027', 'LOC029', 'LOC027', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC029_LOC028', 'LOC029', 'LOC028', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC029_LOC030', 'LOC029', 'LOC030', 'mobil', 'estimated', 11).
travel_time('TT_OSRM_mobil_LOC029_LOC031', 'LOC029', 'LOC031', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC030_LOC001', 'LOC030', 'LOC001', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC030_LOC002', 'LOC030', 'LOC002', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC030_LOC003', 'LOC030', 'LOC003', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC030_LOC004', 'LOC030', 'LOC004', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC030_LOC005', 'LOC030', 'LOC005', 'mobil', 'estimated', 13).
travel_time('TT_OSRM_mobil_LOC030_LOC006', 'LOC030', 'LOC006', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC030_LOC007', 'LOC030', 'LOC007', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC030_LOC008', 'LOC030', 'LOC008', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC030_LOC009', 'LOC030', 'LOC009', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC030_LOC010', 'LOC030', 'LOC010', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC030_LOC011', 'LOC030', 'LOC011', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC030_LOC012', 'LOC030', 'LOC012', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC030_LOC013', 'LOC030', 'LOC013', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC030_LOC014', 'LOC030', 'LOC014', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC030_LOC015', 'LOC030', 'LOC015', 'mobil', 'estimated', 13).
travel_time('TT_OSRM_mobil_LOC030_LOC016', 'LOC030', 'LOC016', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC030_LOC017', 'LOC030', 'LOC017', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC030_LOC018', 'LOC030', 'LOC018', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC030_LOC019', 'LOC030', 'LOC019', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC030_LOC020', 'LOC030', 'LOC020', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC030_LOC021', 'LOC030', 'LOC021', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC030_LOC022', 'LOC030', 'LOC022', 'mobil', 'estimated', 2).
travel_time('TT_OSRM_mobil_LOC030_LOC023', 'LOC030', 'LOC023', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC030_LOC024', 'LOC030', 'LOC024', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC030_LOC025', 'LOC030', 'LOC025', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC030_LOC026', 'LOC030', 'LOC026', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC030_LOC027', 'LOC030', 'LOC027', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC030_LOC028', 'LOC030', 'LOC028', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC030_LOC029', 'LOC030', 'LOC029', 'mobil', 'estimated', 12).
travel_time('TT_OSRM_mobil_LOC030_LOC031', 'LOC030', 'LOC031', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC031_LOC001', 'LOC031', 'LOC001', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC031_LOC002', 'LOC031', 'LOC002', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC031_LOC003', 'LOC031', 'LOC003', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC031_LOC004', 'LOC031', 'LOC004', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC031_LOC005', 'LOC031', 'LOC005', 'mobil', 'estimated', 14).
travel_time('TT_OSRM_mobil_LOC031_LOC006', 'LOC031', 'LOC006', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC031_LOC007', 'LOC031', 'LOC007', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC031_LOC008', 'LOC031', 'LOC008', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC031_LOC009', 'LOC031', 'LOC009', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC031_LOC010', 'LOC031', 'LOC010', 'mobil', 'estimated', 1).
travel_time('TT_OSRM_mobil_LOC031_LOC011', 'LOC031', 'LOC011', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC031_LOC012', 'LOC031', 'LOC012', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC031_LOC013', 'LOC031', 'LOC013', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC031_LOC014', 'LOC031', 'LOC014', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC031_LOC015', 'LOC031', 'LOC015', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC031_LOC016', 'LOC031', 'LOC016', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC031_LOC017', 'LOC031', 'LOC017', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC031_LOC018', 'LOC031', 'LOC018', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC031_LOC019', 'LOC031', 'LOC019', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC031_LOC020', 'LOC031', 'LOC020', 'mobil', 'estimated', 8).
travel_time('TT_OSRM_mobil_LOC031_LOC021', 'LOC031', 'LOC021', 'mobil', 'estimated', 7).
travel_time('TT_OSRM_mobil_LOC031_LOC022', 'LOC031', 'LOC022', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC031_LOC023', 'LOC031', 'LOC023', 'mobil', 'estimated', 5).
travel_time('TT_OSRM_mobil_LOC031_LOC024', 'LOC031', 'LOC024', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC031_LOC025', 'LOC031', 'LOC025', 'mobil', 'estimated', 6).
travel_time('TT_OSRM_mobil_LOC031_LOC026', 'LOC031', 'LOC026', 'mobil', 'estimated', 4).
travel_time('TT_OSRM_mobil_LOC031_LOC027', 'LOC031', 'LOC027', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC031_LOC028', 'LOC031', 'LOC028', 'mobil', 'estimated', 9).
travel_time('TT_OSRM_mobil_LOC031_LOC029', 'LOC031', 'LOC029', 'mobil', 'estimated', 10).
travel_time('TT_OSRM_mobil_LOC031_LOC030', 'LOC031', 'LOC030', 'mobil', 'estimated', 5).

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
fact_source('LOC015', 'SRC_GMAPS_DEST014_ABOUT_TOP_20261205').
fact_source('LOC016', 'SRC_GMAPS_DEST015_ABOUT_TOP_20261205').
fact_source('LOC017', 'SRC_GMAPS_DEST016_ABOUT_20261205').
fact_source('LOC018', 'SRC_GMAPS_DEST017_ABOUT_TOP_20261205').
fact_source('LOC019', 'SRC_GMAPS_DEST018_ABOUT_TOP_20261205').
fact_source('LOC020', 'SRC_GMAPS_DEST019_RINGKASAN_20261205').
fact_source('LOC021', 'SRC_GMAPS_DEST020_ABOUT_TOP_20261205').
fact_source('LOC022', 'SRC_GMAPS_DEST021_ABOUT_20261205').
fact_source('LOC023', 'SRC_GMAPS_DEST022_ABOUT_TOP_20261205').
fact_source('LOC024', 'SRC_GMAPS_DEST023_ABOUT_TOP_20261205').
fact_source('LOC025', 'SRC_GMAPS_DEST024_ABOUT_TOP_20261205').
fact_source('LOC026', 'SRC_GMAPS_DEST025_ABOUT_TOP_20261205').
fact_source('LOC027', 'SRC_GMAPS_DEST026_ABOUT_TOP_20261205').
fact_source('LOC028', 'SRC_GMAPS_DEST027_ABOUT_TOP_20261205').
fact_source('LOC029', 'SRC_GMAPS_DEST028_ABOUT_TOP_20261205').
fact_source('LOC030', 'SRC_GMAPS_DEST029_ABOUT_TOP_20261205').
fact_source('LOC031', 'SRC_GMAPS_DEST030_ABOUT_20261205').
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
fact_source('DEST014', 'SRC_TRAVELOKA_KULINER_20261205').
fact_source('DEST014', 'SRC_DLU_KULINER_20261205').
fact_source('DEST014', 'SRC_GMAPS_DEST014_ABOUT_TOP_20261205').
fact_source('DEST014', 'SRC_GMAPS_DEST014_ABOUT_BOT_20261205').
fact_source('DEST014', 'SRC_GMAPS_DEST014_MUSHOLA_20261205').
fact_source('DEST015', 'SRC_TRAVELOKA_KULINER_20261205').
fact_source('DEST015', 'SRC_DLU_KULINER_20261205').
fact_source('DEST015', 'SRC_DISCOVERASR_KULINER_20261205').
fact_source('DEST015', 'SRC_GMAPS_DEST015_ABOUT_TOP_20261205').
fact_source('DEST015', 'SRC_GMAPS_DEST015_ABOUT_BOT_20261205').
fact_source('DEST016', 'SRC_TRAVELOKA_KULINER_20261205').
fact_source('DEST016', 'SRC_DISCOVERASR_KULINER_20261205').
fact_source('DEST016', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('DEST016', 'SRC_GMAPS_DEST016_ABOUT_20261205').
fact_source('DEST016', 'SRC_GMAPS_DEST016_MUSHOLA_20261205').
fact_source('DEST017', 'SRC_DLU_KULINER_20261205').
fact_source('DEST017', 'SRC_DISCOVERASR_KULINER_20261205').
fact_source('DEST017', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('DEST017', 'SRC_GMAPS_DEST017_ABOUT_TOP_20261205').
fact_source('DEST017', 'SRC_GMAPS_DEST017_ABOUT_BOT_20261205').
fact_source('DEST017', 'SRC_GMAPS_DEST017_MUSHOLA_20261205').
fact_source('DEST018', 'SRC_TRAVELOKA_KULINER_20261205').
fact_source('DEST018', 'SRC_DLU_KULINER_20261205').
fact_source('DEST018', 'SRC_DISCOVERASR_KULINER_20261205').
fact_source('DEST018', 'SRC_GMAPS_DEST018_ABOUT_TOP_20261205').
fact_source('DEST018', 'SRC_GMAPS_DEST018_ABOUT_BOT_20261205').
fact_source('DEST019', 'SRC_TRAVELOKA_KULINER_20261205').
fact_source('DEST019', 'SRC_DLU_KULINER_20261205').
fact_source('DEST019', 'SRC_GMAPS_DEST019_RINGKASAN_20261205').
fact_source('DEST019', 'SRC_GMAPS_DEST019_ULASAN_20261205').
fact_source('DEST020', 'SRC_DLU_KULINER_20261205').
fact_source('DEST020', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('DEST020', 'SRC_GMAPS_DEST020_ABOUT_TOP_20261205').
fact_source('DEST020', 'SRC_GMAPS_DEST020_ABOUT_BOT_20261205').
fact_source('DEST020', 'SRC_GMAPS_DEST020_MUSHOLA_20261205').
fact_source('DEST021', 'SRC_DLU_KULINER_20261205').
fact_source('DEST021', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('DEST021', 'SRC_GMAPS_DEST021_HOURS_20261205').
fact_source('DEST021', 'SRC_GMAPS_DEST021_ABOUT_20261205').
fact_source('DEST022', 'SRC_DLU_KULINER_20261205').
fact_source('DEST022', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('DEST022', 'SRC_GMAPS_DEST022_ABOUT_TOP_20261205').
fact_source('DEST022', 'SRC_GMAPS_DEST022_ABOUT_BOT_20261205').
fact_source('DEST023', 'SRC_DLU_KULINER_20261205').
fact_source('DEST023', 'SRC_GMAPS_DEST023_ABOUT_TOP_20261205').
fact_source('DEST023', 'SRC_GMAPS_DEST023_ABOUT_BOT_20261205').
fact_source('DEST023', 'SRC_GMAPS_DEST023_MUSHOLA_20261205').
fact_source('DEST023', 'SRC_GMAPS_DEST023_KURSI_RODA_20261205').
fact_source('DEST024', 'SRC_DLU_KULINER_20261205').
fact_source('DEST024', 'SRC_GMAPS_DEST024_ABOUT_TOP_20261205').
fact_source('DEST024', 'SRC_GMAPS_DEST024_ABOUT_BOT_20261205').
fact_source('DEST024', 'SRC_GMAPS_DEST024_MUSHOLA_20261205').
fact_source('DEST025', 'SRC_TRAVELOKA_KULINER_20261205').
fact_source('DEST025', 'SRC_GMAPS_DEST025_ABOUT_TOP_20261205').
fact_source('DEST025', 'SRC_GMAPS_DEST025_ABOUT_BOT_20261205').
fact_source('DEST026', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('DEST026', 'SRC_GMAPS_DEST026_ABOUT_TOP_20261205').
fact_source('DEST026', 'SRC_GMAPS_DEST026_ABOUT_BOT_20261205').
fact_source('DEST027', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('DEST027', 'SRC_GMAPS_DEST027_ABOUT_TOP_20261205').
fact_source('DEST027', 'SRC_GMAPS_DEST027_ABOUT_BOT_20261205').
fact_source('DEST028', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('DEST028', 'SRC_GMAPS_DEST028_ABOUT_TOP_20261205').
fact_source('DEST028', 'SRC_GMAPS_DEST028_ABOUT_BOT_20261205').
fact_source('DEST029', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('DEST029', 'SRC_GMAPS_DEST029_ABOUT_TOP_20261205').
fact_source('DEST029', 'SRC_GMAPS_DEST029_ABOUT_MID_20261205').
fact_source('DEST029', 'SRC_GMAPS_DEST029_ABOUT_BOT_20261205').
fact_source('DEST030', 'SRC_DISCOVERASR_KULINER_20261205').
fact_source('DEST030', 'SRC_GMAPS_DEST030_ABOUT_20261205').
fact_source('DEST030', 'SRC_GMAPS_DEST030_SUASANA_20261205').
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
fact_source('SCH_DEST014_20261201', 'SRC_GMAPS_DEST014_ABOUT_TOP_20261205').
fact_source('SCH_DEST014_20261201', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST014_20261202', 'SRC_GMAPS_DEST014_ABOUT_TOP_20261205').
fact_source('SCH_DEST014_20261202', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST014_20261203', 'SRC_GMAPS_DEST014_ABOUT_TOP_20261205').
fact_source('SCH_DEST014_20261203', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST014_20261204', 'SRC_GMAPS_DEST014_ABOUT_TOP_20261205').
fact_source('SCH_DEST014_20261204', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST014_20261205', 'SRC_GMAPS_DEST014_ABOUT_TOP_20261205').
fact_source('SCH_DEST014_20261205', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST014_20261206', 'SRC_GMAPS_DEST014_ABOUT_TOP_20261205').
fact_source('SCH_DEST014_20261206', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST014_20261207', 'SRC_GMAPS_DEST014_ABOUT_TOP_20261205').
fact_source('SCH_DEST014_20261207', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST015_20261201', 'SRC_GMAPS_DEST015_ABOUT_TOP_20261205').
fact_source('SCH_DEST015_20261201', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST015_20261202', 'SRC_GMAPS_DEST015_ABOUT_TOP_20261205').
fact_source('SCH_DEST015_20261202', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST015_20261203', 'SRC_GMAPS_DEST015_ABOUT_TOP_20261205').
fact_source('SCH_DEST015_20261203', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST015_20261204', 'SRC_GMAPS_DEST015_ABOUT_TOP_20261205').
fact_source('SCH_DEST015_20261204', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST015_20261205', 'SRC_GMAPS_DEST015_ABOUT_TOP_20261205').
fact_source('SCH_DEST015_20261205', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST015_20261206', 'SRC_GMAPS_DEST015_ABOUT_TOP_20261205').
fact_source('SCH_DEST015_20261206', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST015_20261207', 'SRC_GMAPS_DEST015_ABOUT_TOP_20261205').
fact_source('SCH_DEST015_20261207', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST016_20261201', 'SRC_GMAPS_DEST016_ABOUT_20261205').
fact_source('SCH_DEST016_20261201', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST016_20261202', 'SRC_GMAPS_DEST016_ABOUT_20261205').
fact_source('SCH_DEST016_20261202', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST016_20261203', 'SRC_GMAPS_DEST016_ABOUT_20261205').
fact_source('SCH_DEST016_20261203', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST016_20261204', 'SRC_GMAPS_DEST016_ABOUT_20261205').
fact_source('SCH_DEST016_20261204', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST016_20261205', 'SRC_GMAPS_DEST016_ABOUT_20261205').
fact_source('SCH_DEST016_20261205', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST016_20261206', 'SRC_GMAPS_DEST016_ABOUT_20261205').
fact_source('SCH_DEST016_20261206', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST016_20261207', 'SRC_GMAPS_DEST016_ABOUT_20261205').
fact_source('SCH_DEST016_20261207', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST017_20261201', 'SRC_GMAPS_DEST017_ABOUT_TOP_20261205').
fact_source('SCH_DEST017_20261201', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST017_20261202', 'SRC_GMAPS_DEST017_ABOUT_TOP_20261205').
fact_source('SCH_DEST017_20261202', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST017_20261203', 'SRC_GMAPS_DEST017_ABOUT_TOP_20261205').
fact_source('SCH_DEST017_20261203', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST017_20261204', 'SRC_GMAPS_DEST017_ABOUT_TOP_20261205').
fact_source('SCH_DEST017_20261204', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST017_20261205', 'SRC_GMAPS_DEST017_ABOUT_TOP_20261205').
fact_source('SCH_DEST017_20261205', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST017_20261206', 'SRC_GMAPS_DEST017_ABOUT_TOP_20261205').
fact_source('SCH_DEST017_20261206', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST017_20261207', 'SRC_GMAPS_DEST017_ABOUT_TOP_20261205').
fact_source('SCH_DEST017_20261207', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST018_20261201', 'SRC_GMAPS_DEST018_ABOUT_TOP_20261205').
fact_source('SCH_DEST018_20261201', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST018_20261202', 'SRC_GMAPS_DEST018_ABOUT_TOP_20261205').
fact_source('SCH_DEST018_20261202', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST018_20261203', 'SRC_GMAPS_DEST018_ABOUT_TOP_20261205').
fact_source('SCH_DEST018_20261203', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST018_20261204', 'SRC_GMAPS_DEST018_ABOUT_TOP_20261205').
fact_source('SCH_DEST018_20261204', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST018_20261205', 'SRC_GMAPS_DEST018_ABOUT_TOP_20261205').
fact_source('SCH_DEST018_20261205', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST018_20261206', 'SRC_GMAPS_DEST018_ABOUT_TOP_20261205').
fact_source('SCH_DEST018_20261206', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST018_20261207', 'SRC_GMAPS_DEST018_ABOUT_TOP_20261205').
fact_source('SCH_DEST018_20261207', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST019_20261201', 'SRC_GMAPS_DEST019_RINGKASAN_20261205').
fact_source('SCH_DEST019_20261201', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST019_20261202', 'SRC_GMAPS_DEST019_RINGKASAN_20261205').
fact_source('SCH_DEST019_20261202', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST019_20261203', 'SRC_GMAPS_DEST019_RINGKASAN_20261205').
fact_source('SCH_DEST019_20261203', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST019_20261204', 'SRC_GMAPS_DEST019_RINGKASAN_20261205').
fact_source('SCH_DEST019_20261204', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST019_20261205', 'SRC_GMAPS_DEST019_RINGKASAN_20261205').
fact_source('SCH_DEST019_20261205', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST019_20261206', 'SRC_GMAPS_DEST019_RINGKASAN_20261205').
fact_source('SCH_DEST019_20261206', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST019_20261207', 'SRC_GMAPS_DEST019_RINGKASAN_20261205').
fact_source('SCH_DEST019_20261207', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST020_20261201', 'SRC_GMAPS_DEST020_ABOUT_TOP_20261205').
fact_source('SCH_DEST020_20261201', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST020_20261202', 'SRC_GMAPS_DEST020_ABOUT_TOP_20261205').
fact_source('SCH_DEST020_20261202', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST020_20261203', 'SRC_GMAPS_DEST020_ABOUT_TOP_20261205').
fact_source('SCH_DEST020_20261203', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST020_20261204', 'SRC_GMAPS_DEST020_ABOUT_TOP_20261205').
fact_source('SCH_DEST020_20261204', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST020_20261205', 'SRC_GMAPS_DEST020_ABOUT_TOP_20261205').
fact_source('SCH_DEST020_20261205', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST020_20261206', 'SRC_GMAPS_DEST020_ABOUT_TOP_20261205').
fact_source('SCH_DEST020_20261206', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST020_20261207', 'SRC_GMAPS_DEST020_ABOUT_TOP_20261205').
fact_source('SCH_DEST020_20261207', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST021_20261201', 'SRC_GMAPS_DEST021_ABOUT_20261205').
fact_source('SCH_DEST021_20261201', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST021_20261202', 'SRC_GMAPS_DEST021_ABOUT_20261205').
fact_source('SCH_DEST021_20261202', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST021_20261203', 'SRC_GMAPS_DEST021_ABOUT_20261205').
fact_source('SCH_DEST021_20261203', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST021_20261204', 'SRC_GMAPS_DEST021_ABOUT_20261205').
fact_source('SCH_DEST021_20261204', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST021_20261205', 'SRC_GMAPS_DEST021_ABOUT_20261205').
fact_source('SCH_DEST021_20261205', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST021_20261206', 'SRC_GMAPS_DEST021_ABOUT_20261205').
fact_source('SCH_DEST021_20261206', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST021_20261207', 'SRC_GMAPS_DEST021_ABOUT_20261205').
fact_source('SCH_DEST021_20261207', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST022_20261201', 'SRC_GMAPS_DEST022_ABOUT_TOP_20261205').
fact_source('SCH_DEST022_20261201', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST022_20261202', 'SRC_GMAPS_DEST022_ABOUT_TOP_20261205').
fact_source('SCH_DEST022_20261202', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST022_20261203', 'SRC_GMAPS_DEST022_ABOUT_TOP_20261205').
fact_source('SCH_DEST022_20261203', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST022_20261204', 'SRC_GMAPS_DEST022_ABOUT_TOP_20261205').
fact_source('SCH_DEST022_20261204', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST022_20261205', 'SRC_GMAPS_DEST022_ABOUT_TOP_20261205').
fact_source('SCH_DEST022_20261205', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST022_20261206', 'SRC_GMAPS_DEST022_ABOUT_TOP_20261205').
fact_source('SCH_DEST022_20261206', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST022_20261207', 'SRC_GMAPS_DEST022_ABOUT_TOP_20261205').
fact_source('SCH_DEST022_20261207', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST023_20261201', 'SRC_GMAPS_DEST023_ABOUT_TOP_20261205').
fact_source('SCH_DEST023_20261201', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST023_20261202', 'SRC_GMAPS_DEST023_ABOUT_TOP_20261205').
fact_source('SCH_DEST023_20261202', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST023_20261203', 'SRC_GMAPS_DEST023_ABOUT_TOP_20261205').
fact_source('SCH_DEST023_20261203', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST023_20261204', 'SRC_GMAPS_DEST023_ABOUT_TOP_20261205').
fact_source('SCH_DEST023_20261204', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST023_20261205', 'SRC_GMAPS_DEST023_ABOUT_TOP_20261205').
fact_source('SCH_DEST023_20261205', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST023_20261206', 'SRC_GMAPS_DEST023_ABOUT_TOP_20261205').
fact_source('SCH_DEST023_20261206', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST023_20261207', 'SRC_GMAPS_DEST023_ABOUT_TOP_20261205').
fact_source('SCH_DEST023_20261207', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST024_20261201', 'SRC_GMAPS_DEST024_ABOUT_TOP_20261205').
fact_source('SCH_DEST024_20261201', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST024_20261202', 'SRC_GMAPS_DEST024_ABOUT_TOP_20261205').
fact_source('SCH_DEST024_20261202', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST024_20261203', 'SRC_GMAPS_DEST024_ABOUT_TOP_20261205').
fact_source('SCH_DEST024_20261203', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST024_20261204', 'SRC_GMAPS_DEST024_ABOUT_TOP_20261205').
fact_source('SCH_DEST024_20261204', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST024_20261205', 'SRC_GMAPS_DEST024_ABOUT_TOP_20261205').
fact_source('SCH_DEST024_20261205', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST024_20261206', 'SRC_GMAPS_DEST024_ABOUT_TOP_20261205').
fact_source('SCH_DEST024_20261206', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST024_20261207', 'SRC_GMAPS_DEST024_ABOUT_TOP_20261205').
fact_source('SCH_DEST024_20261207', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST025_20261201', 'SRC_GMAPS_DEST025_ABOUT_TOP_20261205').
fact_source('SCH_DEST025_20261201', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST025_20261202', 'SRC_GMAPS_DEST025_ABOUT_TOP_20261205').
fact_source('SCH_DEST025_20261202', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST025_20261203', 'SRC_GMAPS_DEST025_ABOUT_TOP_20261205').
fact_source('SCH_DEST025_20261203', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST025_20261204', 'SRC_GMAPS_DEST025_ABOUT_TOP_20261205').
fact_source('SCH_DEST025_20261204', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST025_20261205', 'SRC_GMAPS_DEST025_ABOUT_TOP_20261205').
fact_source('SCH_DEST025_20261205', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST025_20261206', 'SRC_GMAPS_DEST025_ABOUT_TOP_20261205').
fact_source('SCH_DEST025_20261206', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST025_20261207', 'SRC_GMAPS_DEST025_ABOUT_TOP_20261205').
fact_source('SCH_DEST025_20261207', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST026_20261201', 'SRC_GMAPS_DEST026_ABOUT_TOP_20261205').
fact_source('SCH_DEST026_20261201', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST026_20261202', 'SRC_GMAPS_DEST026_ABOUT_TOP_20261205').
fact_source('SCH_DEST026_20261202', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST026_20261203', 'SRC_GMAPS_DEST026_ABOUT_TOP_20261205').
fact_source('SCH_DEST026_20261203', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST026_20261204', 'SRC_GMAPS_DEST026_ABOUT_TOP_20261205').
fact_source('SCH_DEST026_20261204', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST026_20261205', 'SRC_GMAPS_DEST026_ABOUT_TOP_20261205').
fact_source('SCH_DEST026_20261205', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST026_20261206', 'SRC_GMAPS_DEST026_ABOUT_TOP_20261205').
fact_source('SCH_DEST026_20261206', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST026_20261207', 'SRC_GMAPS_DEST026_ABOUT_TOP_20261205').
fact_source('SCH_DEST026_20261207', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST027_20261201', 'SRC_GMAPS_DEST027_ABOUT_TOP_20261205').
fact_source('SCH_DEST027_20261201', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST027_20261202', 'SRC_GMAPS_DEST027_ABOUT_TOP_20261205').
fact_source('SCH_DEST027_20261202', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST027_20261203', 'SRC_GMAPS_DEST027_ABOUT_TOP_20261205').
fact_source('SCH_DEST027_20261203', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST027_20261204', 'SRC_GMAPS_DEST027_ABOUT_TOP_20261205').
fact_source('SCH_DEST027_20261204', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST027_20261205', 'SRC_GMAPS_DEST027_ABOUT_TOP_20261205').
fact_source('SCH_DEST027_20261205', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST027_20261206', 'SRC_GMAPS_DEST027_ABOUT_TOP_20261205').
fact_source('SCH_DEST027_20261206', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST027_20261207', 'SRC_GMAPS_DEST027_ABOUT_TOP_20261205').
fact_source('SCH_DEST027_20261207', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST028_20261201', 'SRC_GMAPS_DEST028_ABOUT_TOP_20261205').
fact_source('SCH_DEST028_20261201', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST028_20261202', 'SRC_GMAPS_DEST028_ABOUT_TOP_20261205').
fact_source('SCH_DEST028_20261202', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST028_20261203', 'SRC_GMAPS_DEST028_ABOUT_TOP_20261205').
fact_source('SCH_DEST028_20261203', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST028_20261204', 'SRC_GMAPS_DEST028_ABOUT_TOP_20261205').
fact_source('SCH_DEST028_20261204', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST028_20261205', 'SRC_GMAPS_DEST028_ABOUT_TOP_20261205').
fact_source('SCH_DEST028_20261205', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST028_20261206', 'SRC_GMAPS_DEST028_ABOUT_TOP_20261205').
fact_source('SCH_DEST028_20261206', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST028_20261207', 'SRC_GMAPS_DEST028_ABOUT_TOP_20261205').
fact_source('SCH_DEST028_20261207', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST029_20261201', 'SRC_GMAPS_DEST029_ABOUT_TOP_20261205').
fact_source('SCH_DEST029_20261201', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST029_20261202', 'SRC_GMAPS_DEST029_ABOUT_TOP_20261205').
fact_source('SCH_DEST029_20261202', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST029_20261203', 'SRC_GMAPS_DEST029_ABOUT_TOP_20261205').
fact_source('SCH_DEST029_20261203', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST029_20261204', 'SRC_GMAPS_DEST029_ABOUT_TOP_20261205').
fact_source('SCH_DEST029_20261204', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST029_20261205', 'SRC_GMAPS_DEST029_ABOUT_TOP_20261205').
fact_source('SCH_DEST029_20261205', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST029_20261206', 'SRC_GMAPS_DEST029_ABOUT_TOP_20261205').
fact_source('SCH_DEST029_20261206', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST029_20261207', 'SRC_GMAPS_DEST029_ABOUT_TOP_20261205').
fact_source('SCH_DEST029_20261207', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST030_20261201', 'SRC_GMAPS_DEST030_ABOUT_20261205').
fact_source('SCH_DEST030_20261201', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST030_20261202', 'SRC_GMAPS_DEST030_ABOUT_20261205').
fact_source('SCH_DEST030_20261202', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST030_20261203', 'SRC_GMAPS_DEST030_ABOUT_20261205').
fact_source('SCH_DEST030_20261203', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST030_20261204', 'SRC_GMAPS_DEST030_ABOUT_20261205').
fact_source('SCH_DEST030_20261204', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST030_20261205', 'SRC_GMAPS_DEST030_ABOUT_20261205').
fact_source('SCH_DEST030_20261205', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST030_20261206', 'SRC_GMAPS_DEST030_ABOUT_20261205').
fact_source('SCH_DEST030_20261206', 'SRC_ASUMSI_SLOT_KULINER_20261205').
fact_source('SCH_DEST030_20261207', 'SRC_GMAPS_DEST030_ABOUT_20261205').
fact_source('SCH_DEST030_20261207', 'SRC_ASUMSI_SLOT_KULINER_20261205').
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
fact_source('TAR_DEST014_WNI_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST014_WNI_UMUM', 'SRC_TRAVELOKA_KULINER_20261205').
fact_source('TAR_DEST014_WNI_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST014_WNA_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST014_WNA_UMUM', 'SRC_TRAVELOKA_KULINER_20261205').
fact_source('TAR_DEST014_WNA_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST014_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST014_UMUM', 'SRC_TRAVELOKA_KULINER_20261205').
fact_source('TAR_DEST014_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST015_WNI_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST015_WNI_UMUM', 'SRC_TRAVELOKA_KULINER_20261205').
fact_source('TAR_DEST015_WNI_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST015_WNI_UMUM', 'SRC_DISCOVERASR_KULINER_20261205').
fact_source('TAR_DEST015_WNA_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST015_WNA_UMUM', 'SRC_TRAVELOKA_KULINER_20261205').
fact_source('TAR_DEST015_WNA_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST015_WNA_UMUM', 'SRC_DISCOVERASR_KULINER_20261205').
fact_source('TAR_DEST015_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST015_UMUM', 'SRC_TRAVELOKA_KULINER_20261205').
fact_source('TAR_DEST015_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST015_UMUM', 'SRC_DISCOVERASR_KULINER_20261205').
fact_source('TAR_DEST016_WNI_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST016_WNI_UMUM', 'SRC_TRAVELOKA_KULINER_20261205').
fact_source('TAR_DEST016_WNI_UMUM', 'SRC_DISCOVERASR_KULINER_20261205').
fact_source('TAR_DEST016_WNI_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST016_WNA_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST016_WNA_UMUM', 'SRC_TRAVELOKA_KULINER_20261205').
fact_source('TAR_DEST016_WNA_UMUM', 'SRC_DISCOVERASR_KULINER_20261205').
fact_source('TAR_DEST016_WNA_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST016_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST016_UMUM', 'SRC_TRAVELOKA_KULINER_20261205').
fact_source('TAR_DEST016_UMUM', 'SRC_DISCOVERASR_KULINER_20261205').
fact_source('TAR_DEST016_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST017_WNI_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST017_WNI_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST017_WNI_UMUM', 'SRC_DISCOVERASR_KULINER_20261205').
fact_source('TAR_DEST017_WNI_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST017_WNA_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST017_WNA_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST017_WNA_UMUM', 'SRC_DISCOVERASR_KULINER_20261205').
fact_source('TAR_DEST017_WNA_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST017_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST017_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST017_UMUM', 'SRC_DISCOVERASR_KULINER_20261205').
fact_source('TAR_DEST017_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST018_WNI_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST018_WNI_UMUM', 'SRC_TRAVELOKA_KULINER_20261205').
fact_source('TAR_DEST018_WNI_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST018_WNI_UMUM', 'SRC_DISCOVERASR_KULINER_20261205').
fact_source('TAR_DEST018_WNA_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST018_WNA_UMUM', 'SRC_TRAVELOKA_KULINER_20261205').
fact_source('TAR_DEST018_WNA_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST018_WNA_UMUM', 'SRC_DISCOVERASR_KULINER_20261205').
fact_source('TAR_DEST018_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST018_UMUM', 'SRC_TRAVELOKA_KULINER_20261205').
fact_source('TAR_DEST018_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST018_UMUM', 'SRC_DISCOVERASR_KULINER_20261205').
fact_source('TAR_DEST019_WNI_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST019_WNI_UMUM', 'SRC_TRAVELOKA_KULINER_20261205').
fact_source('TAR_DEST019_WNI_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST019_WNA_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST019_WNA_UMUM', 'SRC_TRAVELOKA_KULINER_20261205').
fact_source('TAR_DEST019_WNA_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST019_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST019_UMUM', 'SRC_TRAVELOKA_KULINER_20261205').
fact_source('TAR_DEST019_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST020_WNI_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST020_WNI_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST020_WNI_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST020_WNA_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST020_WNA_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST020_WNA_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST020_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST020_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST020_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST021_WNI_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST021_WNI_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST021_WNI_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST021_WNA_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST021_WNA_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST021_WNA_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST021_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST021_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST021_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST022_WNI_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST022_WNI_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST022_WNI_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST022_WNA_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST022_WNA_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST022_WNA_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST022_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST022_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST022_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST023_WNI_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST023_WNI_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST023_WNA_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST023_WNA_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST023_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST023_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST024_WNI_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST024_WNI_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST024_WNA_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST024_WNA_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST024_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST024_UMUM', 'SRC_DLU_KULINER_20261205').
fact_source('TAR_DEST025_WNI_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST025_WNI_UMUM', 'SRC_TRAVELOKA_KULINER_20261205').
fact_source('TAR_DEST025_WNA_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST025_WNA_UMUM', 'SRC_TRAVELOKA_KULINER_20261205').
fact_source('TAR_DEST025_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST025_UMUM', 'SRC_TRAVELOKA_KULINER_20261205').
fact_source('TAR_DEST026_WNI_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST026_WNI_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST026_WNA_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST026_WNA_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST026_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST026_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST027_WNI_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST027_WNI_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST027_WNA_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST027_WNA_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST027_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST027_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST028_WNI_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST028_WNI_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST028_WNA_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST028_WNA_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST028_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST028_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST029_WNI_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST029_WNI_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST029_WNA_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST029_WNA_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST029_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST029_UMUM', 'SRC_KEMENPAR_KULINER_20261205').
fact_source('TAR_DEST030_WNI_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST030_WNI_UMUM', 'SRC_DISCOVERASR_KULINER_20261205').
fact_source('TAR_DEST030_WNA_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST030_WNA_UMUM', 'SRC_DISCOVERASR_KULINER_20261205').
fact_source('TAR_DEST030_UMUM', 'SRC_ASUMSI_TARIF_KULINER_20261205').
fact_source('TAR_DEST030_UMUM', 'SRC_DISCOVERASR_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC001_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC002_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC003_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC004_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC005_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC006_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC007_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC008_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC009_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC010_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC011_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC012_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC013_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC014_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC015_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC016_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC017_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC018_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC019_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC020_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC021_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC022_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC023_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC024_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC025_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC026_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC027_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC028_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC030', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC029_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC030_LOC031', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC001', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC002', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC003', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC004', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC005', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC006', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC007', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC008', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC009', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC010', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC011', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC012', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC013', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC014', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC015', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC016', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC017', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC018', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC019', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC020', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC021', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC022', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC023', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC024', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC025', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC026', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC027', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC028', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC029', 'SRC_OSRM_KULINER_20261205').
fact_source('TT_OSRM_mobil_LOC031_LOC030', 'SRC_OSRM_KULINER_20261205').

:- dynamic field_source/3.
field_source('DEST001', 'name', 'SRC011').
field_source('DEST001', 'payment_methods', 'SRC011').
field_source('DEST001', 'payment_methods_complete', 'SRC011').
field_source('DEST001', 'facilities.akses_kursi_roda', 'SRC_GMAPS_DEST001_DEST002_ABOUT_20261205').
field_source('DEST001', 'facilities.ramah_anak', 'SRC008').
field_source('DEST001', 'address', 'SRC_PORTAL_DETAIL_oDOPbN7g').
field_source('DEST001', 'description', 'SRC_PORTAL_DETAIL_oDOPbN7g').
field_source('DEST001', 'published_hours', 'SRC_PORTAL_DETAIL_oDOPbN7g').
field_source('DEST001', 'visit_requirements', 'SRC_PORTAL_DETAIL_oDOPbN7g').
field_source('DEST001', 'facilities.tempat_ibadah', 'SRC_GMAPS_DEST001_DEST002_MUSHOLA_20261205').
field_source('DEST002', 'name', 'SRC012').
field_source('DEST002', 'payment_methods', 'SRC012').
field_source('DEST002', 'payment_methods_complete', 'SRC012').
field_source('DEST002', 'facilities.akses_kursi_roda', 'SRC_GMAPS_DEST001_DEST002_ABOUT_20261205').
field_source('DEST002', 'facilities.ramah_anak', 'SRC008').
field_source('DEST002', 'address', 'SRC_PORTAL_DETAIL_354e7v6l').
field_source('DEST002', 'description', 'SRC_PORTAL_DETAIL_354e7v6l').
field_source('DEST002', 'published_hours', 'SRC_PORTAL_DETAIL_354e7v6l').
field_source('DEST002', 'visit_requirements', 'SRC_PORTAL_DETAIL_354e7v6l').
field_source('DEST002', 'facilities.tempat_ibadah', 'SRC_GMAPS_DEST001_DEST002_MUSHOLA_20261205').
field_source('DEST003', 'name', 'SRC013').
field_source('DEST003', 'payment_methods', 'SRC013').
field_source('DEST003', 'payment_methods_complete', 'SRC013').
field_source('DEST003', 'facilities.akses_kursi_roda', 'SRC_GMAPS_DEST003_ABOUT_20261205').
field_source('DEST003', 'facilities.ramah_anak', 'SRC_GMAPS_DEST003_ABOUT_20261205').
field_source('DEST003', 'address', 'SRC_PORTAL_DETAIL_9yOkPv8Z').
field_source('DEST003', 'description', 'SRC_PORTAL_DETAIL_9yOkPv8Z').
field_source('DEST003', 'published_hours', 'SRC_PORTAL_DETAIL_9yOkPv8Z').
field_source('DEST003', 'visit_requirements', 'SRC_PORTAL_DETAIL_9yOkPv8Z').
field_source('DEST003', 'facilities.tempat_ibadah', 'SRC_GMAPS_DEST003_MUSHOLA_20261205').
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
field_source('DEST005', 'facilities.ramah_anak', 'SRC_GMAPS_DEST005_ABOUT_20261205').
field_source('DEST005', 'facilities.ramah_anak', 'SRC_GMAPS_DEST005_ANAK_20261205').
field_source('DEST005', 'facilities.toilet_disabilitas', 'SRC_GMAPS_DEST005_ABOUT_20261205').
field_source('DEST006', 'name', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('DEST006', 'payment_methods', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('DEST006', 'payment_methods_complete', 'SRC_PORTAL_DETAIL_RWv5k4ED').
field_source('DEST006', 'facilities.akses_kursi_roda', 'SRC_GMAPS_DEST006_ABOUT_20261205').
field_source('DEST006', 'facilities.tempat_ibadah', 'SRC_GMAPS_DEST006_MUSHOLA_20261205').
field_source('DEST006', 'facilities.ramah_anak', 'SRC_GMAPS_DEST006_RAMAH_ANAK_20261205').
field_source('DEST007', 'name', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('DEST007', 'payment_methods', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('DEST007', 'payment_methods_complete', 'SRC_PORTAL_DETAIL_Ykv7dNZ6').
field_source('DEST007', 'facilities.tempat_ibadah', 'SRC_PORTAL_SIS_HOS_20261201').
field_source('DEST007', 'facilities.toilet_disabilitas', 'SRC_SISPARNAS_HOS_20261203').
field_source('DEST007', 'facilities.ramah_anak', 'SRC_DELIKJATIM_HOS_ANAK_20261203').
field_source('DEST008', 'name', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('DEST008', 'payment_methods', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('DEST008', 'payment_methods_complete', 'SRC_PORTAL_DETAIL_zV4xJv8y').
field_source('DEST008', 'facilities.tempat_ibadah', 'SRC_GMAPS_DEST008_MUSHOLA_20261205').
field_source('DEST008', 'facilities.ramah_anak', 'SRC_GMAPS_DEST008_ABOUT_20261205').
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
field_source('DEST010', 'facilities.akses_kursi_roda', 'SRC_GMAPS_DEST010_ABOUT_20261205').
field_source('DEST010', 'facilities.tempat_ibadah', 'SRC_GMAPS_DEST010_MASJID_20261205').
field_source('DEST010', 'facilities.ramah_anak', 'SRC_GMAPS_DEST010_ABOUT_20261205').
field_source('DEST011', 'name', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('DEST011', 'payment_methods', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('DEST011', 'payment_methods_complete', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('DEST011', 'booking_policy', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('DEST011', 'visit_notes', 'SRC_PORTAL_DETAIL_n9OVm4KJ').
field_source('DEST011', 'facilities.akses_kursi_roda', 'SRC_GMAPS_DEST011_KALIMAS_ABOUT_20261205').
field_source('DEST011', 'facilities.akses_kursi_roda', 'SRC_GMAPS_DEST011_TAMAN_PRESTASI_ABOUT_20261205').
field_source('DEST011', 'facilities.tempat_ibadah', 'SRC_GMAPS_DEST011_KALIMAS_MUSHOLA_20261205').
field_source('DEST011', 'facilities.tempat_ibadah', 'SRC_GMAPS_DEST011_TAMAN_PRESTASI_MUSHOLA_20261205').
field_source('DEST011', 'facilities.ramah_anak', 'SRC_GMAPS_DEST011_KALIMAS_ABOUT_20261205').
field_source('DEST011', 'facilities.ramah_anak', 'SRC_GMAPS_DEST011_TAMAN_PRESTASI_ABOUT_20261205').
field_source('DEST012', 'name', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('DEST012', 'payment_methods', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('DEST012', 'payment_methods_complete', 'SRC_PORTAL_DETAIL_0gv2ZvxQ').
field_source('DEST012', 'facilities.ramah_anak', 'SRC_GMAPS_DEST012_ABOUT_20261205').
field_source('DEST012', 'facilities.ramah_anak', 'SRC_GMAPS_DEST012_KIDS_20261205').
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
field_source('DEST013', 'facilities.akses_kursi_roda', 'SRC_GMAPS_DEST013_ABOUT_20261205').
field_source('DEST013', 'facilities.tempat_ibadah', 'SRC_GMAPS_DEST013_MUSHOLA_20261205').
field_source('DEST013', 'setting', 'SRC_GMAPS_DEST013_OUTDOOR_20261205').
field_source('DEST014', 'name', 'SRC_GMAPS_DEST014_ABOUT_TOP_20261205').
field_source('DEST014', 'address', 'SRC_GMAPS_DEST014_ABOUT_TOP_20261205').
field_source('DEST014', 'setting', 'SRC_GMAPS_DEST014_ABOUT_TOP_20261205').
field_source('DEST014', 'payment_methods', 'SRC_GMAPS_DEST014_ABOUT_BOT_20261205').
field_source('DEST014', 'payment_methods', 'SRC_ASUMSI_TUNAI_KULINER_20261213').
field_source('DEST014', 'payment_methods_complete', 'SRC_GMAPS_DEST014_ABOUT_BOT_20261205').
field_source('DEST014', 'categories', 'SRC_TRAVELOKA_KULINER_20261205').
field_source('DEST014', 'categories', 'SRC_DLU_KULINER_20261205').
field_source('DEST014', 'facilities.akses_kursi_roda', 'SRC_GMAPS_DEST014_ABOUT_TOP_20261205').
field_source('DEST014', 'facilities.tempat_ibadah', 'SRC_GMAPS_DEST014_MUSHOLA_20261205').
field_source('DEST014', 'facilities.ramah_anak', 'SRC_GMAPS_DEST014_ABOUT_BOT_20261205').
field_source('DEST014', 'facilities.toilet', 'SRC_GMAPS_DEST014_ABOUT_BOT_20261205').
field_source('DEST015', 'name', 'SRC_GMAPS_DEST015_ABOUT_TOP_20261205').
field_source('DEST015', 'address', 'SRC_GMAPS_DEST015_ABOUT_TOP_20261205').
field_source('DEST015', 'setting', 'SRC_GMAPS_DEST015_ABOUT_TOP_20261205').
field_source('DEST015', 'payment_methods', 'SRC_GMAPS_DEST015_ABOUT_BOT_20261205').
field_source('DEST015', 'payment_methods_complete', 'SRC_GMAPS_DEST015_ABOUT_BOT_20261205').
field_source('DEST015', 'categories', 'SRC_TRAVELOKA_KULINER_20261205').
field_source('DEST015', 'categories', 'SRC_DLU_KULINER_20261205').
field_source('DEST015', 'categories', 'SRC_DISCOVERASR_KULINER_20261205').
field_source('DEST015', 'facilities.akses_kursi_roda', 'SRC_GMAPS_DEST015_ABOUT_TOP_20261205').
field_source('DEST016', 'name', 'SRC_GMAPS_DEST016_ABOUT_20261205').
field_source('DEST016', 'address', 'SRC_GMAPS_DEST016_ABOUT_20261205').
field_source('DEST016', 'setting', 'SRC_GMAPS_DEST016_ABOUT_20261205').
field_source('DEST016', 'payment_methods', 'SRC_GMAPS_DEST016_ABOUT_20261205').
field_source('DEST016', 'payment_methods_complete', 'SRC_GMAPS_DEST016_ABOUT_20261205').
field_source('DEST016', 'categories', 'SRC_TRAVELOKA_KULINER_20261205').
field_source('DEST016', 'categories', 'SRC_DISCOVERASR_KULINER_20261205').
field_source('DEST016', 'categories', 'SRC_KEMENPAR_KULINER_20261205').
field_source('DEST016', 'facilities.akses_kursi_roda', 'SRC_GMAPS_DEST016_ABOUT_20261205').
field_source('DEST016', 'facilities.tempat_ibadah', 'SRC_GMAPS_DEST016_MUSHOLA_20261205').
field_source('DEST016', 'facilities.ramah_anak', 'SRC_GMAPS_DEST016_ABOUT_20261205').
field_source('DEST016', 'facilities.toilet', 'SRC_GMAPS_DEST016_ABOUT_20261205').
field_source('DEST017', 'name', 'SRC_GMAPS_DEST017_ABOUT_TOP_20261205').
field_source('DEST017', 'address', 'SRC_GMAPS_DEST017_ABOUT_TOP_20261205').
field_source('DEST017', 'setting', 'SRC_GMAPS_DEST017_ABOUT_TOP_20261205').
field_source('DEST017', 'payment_methods', 'SRC_GMAPS_DEST017_ABOUT_BOT_20261205').
field_source('DEST017', 'payment_methods_complete', 'SRC_GMAPS_DEST017_ABOUT_BOT_20261205').
field_source('DEST017', 'categories', 'SRC_DLU_KULINER_20261205').
field_source('DEST017', 'categories', 'SRC_DISCOVERASR_KULINER_20261205').
field_source('DEST017', 'categories', 'SRC_KEMENPAR_KULINER_20261205').
field_source('DEST017', 'facilities.akses_kursi_roda', 'SRC_GMAPS_DEST017_ABOUT_TOP_20261205').
field_source('DEST017', 'facilities.tempat_ibadah', 'SRC_GMAPS_DEST017_MUSHOLA_20261205').
field_source('DEST017', 'facilities.ramah_anak', 'SRC_GMAPS_DEST017_ABOUT_BOT_20261205').
field_source('DEST017', 'facilities.toilet', 'SRC_GMAPS_DEST017_MUSHOLA_20261205').
field_source('DEST018', 'name', 'SRC_GMAPS_DEST018_ABOUT_TOP_20261205').
field_source('DEST018', 'address', 'SRC_GMAPS_DEST018_ABOUT_TOP_20261205').
field_source('DEST018', 'setting', 'SRC_GMAPS_DEST018_ABOUT_TOP_20261205').
field_source('DEST018', 'payment_methods', 'SRC_NAGANTOUR_SEGO_SAMBEL_20261213').
field_source('DEST018', 'payment_methods', 'SRC_ASUMSI_TUNAI_KULINER_20261213').
field_source('DEST018', 'payment_methods_complete', 'SRC_GMAPS_DEST018_ABOUT_BOT_20261205').
field_source('DEST018', 'categories', 'SRC_TRAVELOKA_KULINER_20261205').
field_source('DEST018', 'categories', 'SRC_DLU_KULINER_20261205').
field_source('DEST018', 'categories', 'SRC_DISCOVERASR_KULINER_20261205').
field_source('DEST018', 'facilities.akses_kursi_roda', 'SRC_GMAPS_DEST018_ABOUT_TOP_20261205').
field_source('DEST018', 'facilities.toilet', 'SRC_GMAPS_DEST018_ABOUT_BOT_20261205').
field_source('DEST018', 'facilities.tempat_ibadah', 'SRC_NAGANTOUR_SEGO_SAMBEL_20261213').
field_source('DEST019', 'name', 'SRC_GMAPS_DEST019_RINGKASAN_20261205').
field_source('DEST019', 'address', 'SRC_GMAPS_DEST019_RINGKASAN_20261205').
field_source('DEST019', 'setting', 'SRC_GMAPS_DEST019_RINGKASAN_20261205').
field_source('DEST019', 'payment_methods', 'SRC_GMAPS_DEST019_RINGKASAN_20261205').
field_source('DEST019', 'payment_methods', 'SRC_ASUMSI_TUNAI_KULINER_20261213').
field_source('DEST019', 'payment_methods_complete', 'SRC_GMAPS_DEST019_RINGKASAN_20261205').
field_source('DEST019', 'categories', 'SRC_TRAVELOKA_KULINER_20261205').
field_source('DEST019', 'categories', 'SRC_DLU_KULINER_20261205').
field_source('DEST019', 'facilities.tempat_ibadah', 'SRC_CATATAN_PENGGUNA_KAZA_20261213').
field_source('DEST020', 'name', 'SRC_GMAPS_DEST020_ABOUT_TOP_20261205').
field_source('DEST020', 'address', 'SRC_GMAPS_DEST020_ABOUT_TOP_20261205').
field_source('DEST020', 'setting', 'SRC_GMAPS_DEST020_ABOUT_TOP_20261205').
field_source('DEST020', 'payment_methods', 'SRC_GMAPS_DEST020_ABOUT_BOT_20261205').
field_source('DEST020', 'payment_methods_complete', 'SRC_GMAPS_DEST020_ABOUT_BOT_20261205').
field_source('DEST020', 'categories', 'SRC_DLU_KULINER_20261205').
field_source('DEST020', 'categories', 'SRC_KEMENPAR_KULINER_20261205').
field_source('DEST020', 'facilities.akses_kursi_roda', 'SRC_GMAPS_DEST020_ABOUT_TOP_20261205').
field_source('DEST020', 'facilities.tempat_ibadah', 'SRC_GMAPS_DEST020_MUSHOLA_20261205').
field_source('DEST020', 'facilities.ramah_anak', 'SRC_GMAPS_DEST020_ABOUT_BOT_20261205').
field_source('DEST020', 'facilities.toilet', 'SRC_GMAPS_DEST020_ABOUT_BOT_20261205').
field_source('DEST021', 'name', 'SRC_GMAPS_DEST021_ABOUT_20261205').
field_source('DEST021', 'address', 'SRC_GMAPS_DEST021_ABOUT_20261205').
field_source('DEST021', 'setting', 'SRC_GMAPS_DEST021_ABOUT_20261205').
field_source('DEST021', 'payment_methods', 'SRC_GMAPS_DEST021_ABOUT_20261205').
field_source('DEST021', 'payment_methods_complete', 'SRC_GMAPS_DEST021_ABOUT_20261205').
field_source('DEST021', 'categories', 'SRC_DLU_KULINER_20261205').
field_source('DEST021', 'categories', 'SRC_KEMENPAR_KULINER_20261205').
field_source('DEST021', 'facilities.akses_kursi_roda', 'SRC_GMAPS_DEST021_ABOUT_20261205').
field_source('DEST021', 'facilities.ramah_anak', 'SRC_GMAPS_DEST021_ABOUT_20261205').
field_source('DEST021', 'facilities.toilet', 'SRC_GMAPS_DEST021_ABOUT_20261205').
field_source('DEST022', 'name', 'SRC_GMAPS_DEST022_ABOUT_TOP_20261205').
field_source('DEST022', 'address', 'SRC_GMAPS_DEST022_ABOUT_TOP_20261205').
field_source('DEST022', 'setting', 'SRC_GMAPS_DEST022_ABOUT_TOP_20261205').
field_source('DEST022', 'payment_methods', 'SRC_GMAPS_DEST022_ABOUT_BOT_20261205').
field_source('DEST022', 'payment_methods', 'SRC_ASUMSI_TUNAI_KULINER_20261213').
field_source('DEST022', 'payment_methods_complete', 'SRC_GMAPS_DEST022_ABOUT_BOT_20261205').
field_source('DEST022', 'categories', 'SRC_DLU_KULINER_20261205').
field_source('DEST022', 'categories', 'SRC_KEMENPAR_KULINER_20261205').
field_source('DEST022', 'facilities.akses_kursi_roda', 'SRC_GMAPS_DEST022_ABOUT_TOP_20261205').
field_source('DEST022', 'facilities.ramah_anak', 'SRC_GMAPS_DEST022_ABOUT_BOT_20261205').
field_source('DEST022', 'facilities.toilet', 'SRC_GMAPS_DEST022_ABOUT_BOT_20261205').
field_source('DEST023', 'name', 'SRC_GMAPS_DEST023_ABOUT_TOP_20261205').
field_source('DEST023', 'address', 'SRC_GMAPS_DEST023_ABOUT_TOP_20261205').
field_source('DEST023', 'setting', 'SRC_GMAPS_DEST023_ABOUT_TOP_20261205').
field_source('DEST023', 'payment_methods', 'SRC_GMAPS_DEST023_ABOUT_BOT_20261205').
field_source('DEST023', 'payment_methods', 'SRC_ASUMSI_TUNAI_KULINER_20261213').
field_source('DEST023', 'payment_methods_complete', 'SRC_GMAPS_DEST023_ABOUT_BOT_20261205').
field_source('DEST023', 'categories', 'SRC_DLU_KULINER_20261205').
field_source('DEST023', 'facilities.tempat_ibadah', 'SRC_GMAPS_DEST023_MUSHOLA_20261205').
field_source('DEST023', 'facilities.ramah_anak', 'SRC_GMAPS_DEST023_ABOUT_BOT_20261205').
field_source('DEST023', 'facilities.toilet', 'SRC_GMAPS_DEST023_ABOUT_BOT_20261205').
field_source('DEST024', 'name', 'SRC_GMAPS_DEST024_ABOUT_TOP_20261205').
field_source('DEST024', 'address', 'SRC_GMAPS_DEST024_ABOUT_TOP_20261205').
field_source('DEST024', 'setting', 'SRC_GMAPS_DEST024_ABOUT_TOP_20261205').
field_source('DEST024', 'payment_methods', 'SRC_GMAPS_DEST024_ABOUT_BOT_20261205').
field_source('DEST024', 'payment_methods', 'SRC_ASUMSI_TUNAI_KULINER_20261213').
field_source('DEST024', 'payment_methods_complete', 'SRC_GMAPS_DEST024_ABOUT_BOT_20261205').
field_source('DEST024', 'categories', 'SRC_DLU_KULINER_20261205').
field_source('DEST024', 'facilities.akses_kursi_roda', 'SRC_GMAPS_DEST024_ABOUT_TOP_20261205').
field_source('DEST024', 'facilities.tempat_ibadah', 'SRC_GMAPS_DEST024_MUSHOLA_20261205').
field_source('DEST024', 'facilities.ramah_anak', 'SRC_GMAPS_DEST024_ABOUT_BOT_20261205').
field_source('DEST024', 'facilities.toilet', 'SRC_GMAPS_DEST024_ABOUT_BOT_20261205').
field_source('DEST025', 'name', 'SRC_GMAPS_DEST025_ABOUT_TOP_20261205').
field_source('DEST025', 'address', 'SRC_GMAPS_DEST025_ABOUT_TOP_20261205').
field_source('DEST025', 'setting', 'SRC_GMAPS_DEST025_ABOUT_TOP_20261205').
field_source('DEST025', 'payment_methods', 'SRC_GMAPS_DEST025_ABOUT_BOT_20261205').
field_source('DEST025', 'payment_methods_complete', 'SRC_GMAPS_DEST025_ABOUT_BOT_20261205').
field_source('DEST025', 'categories', 'SRC_TRAVELOKA_KULINER_20261205').
field_source('DEST025', 'facilities.akses_kursi_roda', 'SRC_GMAPS_DEST025_ABOUT_TOP_20261205').
field_source('DEST025', 'facilities.toilet', 'SRC_GMAPS_DEST025_ABOUT_BOT_20261205').
field_source('DEST026', 'name', 'SRC_GMAPS_DEST026_ABOUT_TOP_20261205').
field_source('DEST026', 'address', 'SRC_GMAPS_DEST026_ABOUT_TOP_20261205').
field_source('DEST026', 'setting', 'SRC_GMAPS_DEST026_ABOUT_TOP_20261205').
field_source('DEST026', 'payment_methods', 'SRC_GMAPS_DEST026_ABOUT_BOT_20261205').
field_source('DEST026', 'payment_methods_complete', 'SRC_GMAPS_DEST026_ABOUT_BOT_20261205').
field_source('DEST026', 'categories', 'SRC_KEMENPAR_KULINER_20261205').
field_source('DEST026', 'facilities.akses_kursi_roda', 'SRC_GMAPS_DEST026_ABOUT_TOP_20261205').
field_source('DEST026', 'facilities.toilet', 'SRC_GMAPS_DEST026_ABOUT_BOT_20261205').
field_source('DEST027', 'name', 'SRC_GMAPS_DEST027_ABOUT_TOP_20261205').
field_source('DEST027', 'address', 'SRC_GMAPS_DEST027_ABOUT_TOP_20261205').
field_source('DEST027', 'setting', 'SRC_GMAPS_DEST027_ABOUT_TOP_20261205').
field_source('DEST027', 'payment_methods', 'SRC_GMAPS_DEST027_ABOUT_BOT_20261205').
field_source('DEST027', 'payment_methods', 'SRC_ASUMSI_TUNAI_KULINER_20261213').
field_source('DEST027', 'payment_methods_complete', 'SRC_GMAPS_DEST027_ABOUT_BOT_20261205').
field_source('DEST027', 'categories', 'SRC_KEMENPAR_KULINER_20261205').
field_source('DEST027', 'facilities.akses_kursi_roda', 'SRC_GMAPS_DEST027_ABOUT_TOP_20261205').
field_source('DEST027', 'facilities.toilet', 'SRC_GMAPS_DEST027_ABOUT_BOT_20261205').
field_source('DEST028', 'name', 'SRC_GMAPS_DEST028_ABOUT_TOP_20261205').
field_source('DEST028', 'address', 'SRC_GMAPS_DEST028_ABOUT_TOP_20261205').
field_source('DEST028', 'setting', 'SRC_GMAPS_DEST028_ABOUT_TOP_20261205').
field_source('DEST028', 'payment_methods', 'SRC_GMAPS_DEST028_ABOUT_BOT_20261205').
field_source('DEST028', 'payment_methods_complete', 'SRC_GMAPS_DEST028_ABOUT_BOT_20261205').
field_source('DEST028', 'categories', 'SRC_KEMENPAR_KULINER_20261205').
field_source('DEST028', 'facilities.akses_kursi_roda', 'SRC_GMAPS_DEST028_ABOUT_TOP_20261205').
field_source('DEST028', 'facilities.toilet', 'SRC_GMAPS_DEST028_ABOUT_BOT_20261205').
field_source('DEST029', 'name', 'SRC_GMAPS_DEST029_ABOUT_TOP_20261205').
field_source('DEST029', 'address', 'SRC_GMAPS_DEST029_ABOUT_TOP_20261205').
field_source('DEST029', 'setting', 'SRC_GMAPS_DEST029_ABOUT_TOP_20261205').
field_source('DEST029', 'payment_methods', 'SRC_GMAPS_DEST029_ABOUT_BOT_20261205').
field_source('DEST029', 'payment_methods_complete', 'SRC_GMAPS_DEST029_ABOUT_BOT_20261205').
field_source('DEST029', 'categories', 'SRC_KEMENPAR_KULINER_20261205').
field_source('DEST029', 'facilities.akses_kursi_roda', 'SRC_GMAPS_DEST029_ABOUT_TOP_20261205').
field_source('DEST029', 'facilities.ramah_anak', 'SRC_GMAPS_DEST029_ABOUT_BOT_20261205').
field_source('DEST029', 'facilities.toilet', 'SRC_GMAPS_DEST029_ABOUT_MID_20261205').
field_source('DEST029', 'facilities.wifi', 'SRC_GMAPS_DEST029_ABOUT_MID_20261205').
field_source('DEST030', 'name', 'SRC_GMAPS_DEST030_ABOUT_20261205').
field_source('DEST030', 'address', 'SRC_GMAPS_DEST030_ABOUT_20261205').
field_source('DEST030', 'setting', 'SRC_GMAPS_DEST030_ABOUT_20261205').
field_source('DEST030', 'payment_methods', 'SRC_GMAPS_DEST030_ABOUT_20261205').
field_source('DEST030', 'payment_methods', 'SRC_ASUMSI_TUNAI_KULINER_20261213').
field_source('DEST030', 'payment_methods_complete', 'SRC_GMAPS_DEST030_ABOUT_20261205').
field_source('DEST030', 'categories', 'SRC_DISCOVERASR_KULINER_20261205').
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
