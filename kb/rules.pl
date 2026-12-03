% ATURAN UTAMA BAGIAN HAZZA
% Paket di sini adalah hasil perhitungan KB dan permintaan, bukan fakta
% "layak" yang dimasukkan manual. Lihat siapkan_paket/3 di mesin.pl.
% File ini memuat aturan saja; dataset dipilih oleh pemanggil.
:- encoding(utf8).
:- ensure_loaded('perhitungan.pl').

% Paket layak jika keenam kelompok syarat terbukti terpenuhi.
paket_layak(Paket) :-
    struktur_sesuai(Paket),
    anggaran_cukup(Paket),
    jadwal_sesuai(Paket),
    waktu_cukup(Paket),
    kebutuhan_terpenuhi(Paket),
    kondisi_sesuai(Paket).

% R01: jumlah, pengulangan, dan kategori wajib.
struktur_sesuai(Paket) :-
    semua_terpenuhi(Paket, 'R01').

% R02-R03: biaya berasal dari jumlah wisatawan x tarif yang berlaku.
anggaran_cukup(Paket) :-
    semua_terpenuhi(Paket, 'R02'),
    semua_terpenuhi(Paket, 'R03'),
    biaya_paket(Paket, Biaya),
    anggaran_paket(Paket, Anggaran),
    Biaya =< Anggaran.

% R04: seluruh kunjungan masuk dalam sesi operasional.
jadwal_sesuai(Paket) :-
    semua_terpenuhi(Paket, 'R04').

% R05-R06: rute diketahui, batas perjalanan dan deadline terpenuhi.
waktu_cukup(Paket) :-
    semua_terpenuhi(Paket, 'R05'),
    semua_terpenuhi(Paket, 'R06').

% R07: fasilitas wajib serta metode pembayaran sesuai.
kebutuhan_terpenuhi(Paket) :-
    semua_terpenuhi(Paket, 'R07').

% R08: pilihan menghindari outdoor saat hujan dipenuhi.
kondisi_sesuai(Paket) :-
    semua_terpenuhi(Paket, 'R08').

% Dua nilai ini diambil dari perhitungan dan permintaan wisatawan.
biaya_paket(Paket, Biaya) :-
    Biaya = Paket.total_tiket,
    integer(Biaya).

anggaran_paket(Paket, Anggaran) :-
    Permintaan = Paket.permintaan,
    Anggaran = Permintaan.budget_total_tickets_rp.

% Satu kelompok harus memiliki bukti dan seluruh buktinya berstatus pass.
% Daftar kosong tidak dianggap bukti bahwa suatu syarat terpenuhi.
semua_terpenuhi(Paket, Aturan) :-
    findall(Bukti,
        (member(Bukti, Paket.pemeriksaan), Bukti.rule_id == Aturan),
        DaftarBukti),
    DaftarBukti \= [],
    forall(member(Bukti, DaftarBukti), Bukti.outcome == pass).

alasan_tidak_layak(Paket, Bukti) :-
    member(Bukti, Paket.pemeriksaan),
    Bukti.outcome == fail.

data_belum_diketahui(Paket, Bukti) :-
    member(Bukti, Paket.pemeriksaan),
    Bukti.outcome == unknown.

% R09: pelanggaran terbukti didahulukan, lalu data belum pasti.
% Gagal membuktikan paket_layak saja bukan bukti paket tidak layak.
% Jika satu-satunya data yang belum pasti adalah fasilitas wajib, paket tetap
% dilaporkan sebagai layak_bersyarat: syarat lain terbukti, fasilitas perlu dicek.
status_paket(Paket, Status) :-
    ( alasan_tidak_layak(Paket, _) -> Status = tidak_layak
    ; semua_terpenuhi_kecuali_fasilitas(Paket) ->
        ( ada_fasilitas_belum_diketahui(Paket) -> Status = layak_bersyarat
        ; Status = layak )
    ; data_belum_diketahui(Paket, _) -> Status = belum_dapat_dipastikan
    ; Status = belum_dapat_dipastikan
    ).

semua_terpenuhi_kecuali_fasilitas(Paket) :-
    forall(member(Bukti, Paket.pemeriksaan),
        ( Bukti.outcome == pass
        ; Bukti.outcome == unknown,
          get_dict(reason_code, Bukti, fasilitas_belum_diketahui) )).

ada_fasilitas_belum_diketahui(Paket) :-
    member(Bukti, Paket.pemeriksaan),
    Bukti.outcome == unknown,
    get_dict(reason_code, Bukti, fasilitas_belum_diketahui).

% Penghubung antarmuka dan format keluaran berada di file terpisah.
:- ensure_loaded('mesin.pl').
:- ensure_loaded('query_destinasi.pl').
