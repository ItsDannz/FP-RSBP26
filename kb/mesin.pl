% MESIN PENILAIAN DAN ANTARMUKA INTEGRASI
% Muat kb/rules.pl sebagai pintu masuk. Nama antarmuka tim tetap tersedia.
:- encoding(utf8).

% Menghitung biaya, jadwal, dan bukti untuk satu kandidat urutan.
siapkan_paket(PermintaanAwal, RuteAwal, Paket) :-
    normalisasi_masukan(PermintaanAwal, Permintaan),
    normalisasi_masukan(RuteAwal, Rute),
    validasi_permintaan(Permintaan, Rute),
    periksa_struktur(Permintaan, Rute, BuktiStruktur),
    hitung_biaya_paket(Permintaan, Rute, Harga, TotalTiket, BuktiBiaya),
    hitung_perjalanan(Permintaan, Rute, Harga,
        Kunjungan, Perjalanan, Selesai, BuktiWaktu),
    maplist(periksa_kebutuhan(Permintaan), Rute, BuktiKebutuhanPerDestinasi),
    append(BuktiKebutuhanPerDestinasi, BuktiKebutuhan),
    append([BuktiStruktur, BuktiBiaya, BuktiWaktu, BuktiKebutuhan], Bukti),
    Paket = paket{permintaan:Permintaan, rute:Rute, total_tiket:TotalTiket,
        kunjungan:Kunjungan, perjalanan:Perjalanan, selesai:Selesai,
        pemeriksaan:Bukti}.

hitung_biaya_paket(Permintaan, Rute, Harga, Total, Bukti) :-
    maplist(biaya_destinasi(Permintaan), Rute, Harga, BuktiPerDestinasi),
    append(BuktiPerDestinasi, BuktiTarif),
    findall(Subtotal, member(price(_, Subtotal, _), Harga), DaftarSubtotal),
    jumlahkan(DaftarSubtotal, Total),
    periksa_anggaran(Permintaan, Harga, Total, BuktiAnggaran),
    append(BuktiTarif, BuktiAnggaran, Bukti).

% Keputusan memakai aturan di rules.pl. Keluaran tetap sesuai kontrak tim.
nilai_kandidat(PermintaanAwal, RuteAwal, Hasil) :-
    siapkan_paket(PermintaanAwal, RuteAwal, Paket),
    status_paket(Paket, Status),
    susun_hasil(Paket, Status, Hasil).

susun_hasil(Paket, Status, Hasil) :-
    Permintaan = Paket.permintaan,
    hitung_preferensi(Permintaan, Paket.rute, Status, Skor, BuktiSkor),
    hitung_preferensi_fasilitas(Permintaan, Paket.rute, Status, SkorFasilitas),
    buat_pemeriksaan('R09', pass, ['request.constraints'],
        'Status diambil dari pelanggaran dan data wajib belum pasti.', [], BuktiStatus),
    buat_pemeriksaan('R11', pass, ['checks'],
        'Setiap pemeriksaan menyertakan referensi dan penjelasan.', [], BuktiPenjelasan),
    append([Paket.pemeriksaan, BuktiSkor, [BuktiStatus, BuktiPenjelasan]], SemuaBukti),
    include(pemeriksaan_gagal, Paket.pemeriksaan, Pelanggaran),
    findall(Data,
        (member(Bukti, SemuaBukti), member(Data, Bukti.missing_information)),
        DataKurangAwal),
    sort(DataKurangAwal, DataKurang),
    nilai_json(Paket.total_tiket, TotalJSON),
    nilai_json(Paket.selesai, SelesaiJSON),
    nilai_json(Skor, SkorJSON),
    nilai_json(SkorFasilitas, SkorFasilitasJSON),
    catatan_pendaftaran(Permintaan,Paket.rute,Catatan),
    catatan_fasilitas_preferensi(Permintaan,Paket.rute,CatatanPreferensi),
    Hasil = result{request_id:Permintaan.request_id, route:Paket.rute,
        status:Status, ticket_total_rp:TotalJSON, finish_min:SelesaiJSON,
        preference_score:SkorJSON, preferred_facility_score:SkorFasilitasJSON,
        visits:Paket.kunjungan, legs:Paket.perjalanan,
        violations:Pelanggaran, missing_information:DataKurang, checks:SemuaBukti,
        registration_notes:Catatan, preferred_facility_notes:CatatanPreferensi}.

% Ketentuan pemesanan dicatat, tanpa dianggap bukti kelayakan tarif.
catatan_pendaftaran(R,Route,Notes) :-
    findall(note{destination_id:D,tariff_id:Id,note:Text,source_ids:Sources,
                 status:tidak_dievaluasi_otomatis},
        (member(D,Route),member(V,R.visitor_counts),V.count>0,kategori_tarif(V,D,Cat),
         pilih_tarif(D,Cat,R.date,Ts),member(t(Id,_),Ts),tariff_registration_note(Id,Text),
         findall(S,sumber_referensi(Id,S),S0),sort(S0,Sources)),N0),sort(N0,Notes).

% Fasilitas yang hanya diinginkan dicatat, tetapi tidak menjadi syarat wajib.
catatan_fasilitas_preferensi(R,Route,Notes) :-
    ambil_atribut(R,preferred_facilities,[],Fasilitas),
    findall(note{destination_id:D,facility:F,state:S,status:tidak_dievaluasi_otomatis},
        (member(D,Route),member(F,Fasilitas),
         ( facility(D,F,S) -> true ; S=unknown )),N0),
    sort(N0,Notes).

% Alasan urutan memakai prioritas yang sama dengan kunci R10.
jelaskan_peringkat([],[]).
jelaskan_peringkat([_],[]).
jelaskan_peringkat([A,B|Rest],[Why|Whys]) :-
    alasan_perbandingan(A,B,Criterion,Difference,Message),
    Why=ranking_reason{rule_id:'R10',route:A.route,compared_to:B.route,
        criterion:Criterion,difference:Difference,message:Message,
        scope:di_antara_paket_diperingkat},
    jelaskan_peringkat([B|Rest],Whys).
alasan_perbandingan(A,B,preference_score,N,Message) :-
    A.preference_score>B.preference_score,!,N is A.preference_score-B.preference_score,
    buat_pesan('Mencakup ~w minat lebih banyak.',[N],Message).
alasan_perbandingan(A,B,preferred_facility_score,N,Message) :-
    A.preferred_facility_score>B.preferred_facility_score,!,N is A.preferred_facility_score-B.preferred_facility_score,
    buat_pesan('Mencakup ~w fasilitas diinginkan lebih banyak.',[N],Message).
alasan_perbandingan(A,B,ticket_total_rp,N,Message) :-
    A.ticket_total_rp<B.ticket_total_rp,!,N is B.ticket_total_rp-A.ticket_total_rp,
    buat_pesan('Skor minat dan fasilitas sama; total tiket ~w rupiah lebih murah.',[N],Message).
alasan_perbandingan(A,B,finish_min,N,Message) :-
    A.finish_min<B.finish_min,!,N is B.finish_min-A.finish_min,
    buat_pesan('Skor dan biaya sama; selesai ~w menit lebih awal.',[N],Message).
alasan_perbandingan(_,_,route,0,'Skor, biaya, dan waktu sama; urutan ID menjadi pemecah seri.').

% R10: hanya paket layak/bersyarat dengan skor diketahui yang diperingkat.
urutkan_paket_layak(DaftarHasil, Terurut) :-
    urutkan_status(DaftarHasil, layak, Terurut).
urutkan_paket_bersyarat(DaftarHasil, Terurut) :-
    urutkan_status(DaftarHasil, layak_bersyarat, Terurut).
urutkan_status(DaftarHasil, Tipe, Terurut) :-
    include(hasil_status_skor(Tipe), DaftarHasil, Paket),
    maplist(kunci_peringkat, Paket, Pasangan),
    keysort(Pasangan, PasanganTerurut),
    ambil_hasil_berurutan(PasanganTerurut, Terurut).
hasil_status_skor(Tipe, Hasil) :- Hasil.status==Tipe, integer(Hasil.preference_score).

% R12: kelengkapan pencarian ditentukan pembangkit kandidat milik Azhar.
ringkas_pencarian(PermintaanAwal, DaftarHasil, PencarianLengkap, Ringkasan) :-
    normalisasi_masukan(PermintaanAwal, Permintaan),
    must_be(boolean, PencarianLengkap),
    include(hasil_layak, DaftarHasil, PaketLayak),
    include(hasil_bersyarat, DaftarHasil, PaketBersyarat),
    status_pencarian(Permintaan, DaftarHasil, PencarianLengkap,
        PaketLayak, PaketBersyarat, Status, Usulan),
    Ringkasan = summary{status:Status, search_complete:PencarianLengkap,
        feasible_packages:PaketLayak, conditional_packages:PaketBersyarat,
        suggestions:Usulan}.

status_pencarian(Permintaan, DaftarHasil, Lengkap, PaketLayak, PaketBersyarat, Status, Usulan) :-
    ( PaketLayak \= [] ->
        Status = ditemukan_paket_layak, Usulan = []
    ; Lengkap == false ->
        Status = pencarian_belum_lengkap, kumpulkan_usulan(Permintaan,DaftarHasil,Usulan)
    ; PaketBersyarat \= [] ->
        Status = layak_bersyarat,
        Usulan = [suggestion{action:verifikasi_fasilitas, status:usulan,
            message:'Verifikasi fasilitas wajib yang belum diketahui sebelum memesan.'}]
    ; member(Hasil, DaftarHasil), Hasil.status == belum_dapat_dipastikan ->
        Status = belum_dapat_dipastikan,
        kumpulkan_usulan(Permintaan,DaftarHasil,Lain),
        Usulan = [suggestion{action:verifikasi_data, status:usulan,
            message:'Lengkapi missing_information sebelum menyimpulkan tidak ada paket.'}|Lain]
    ; Status = tidak_ada_paket_layak,
      kumpulkan_usulan(Permintaan,DaftarHasil,Usulan)
    ).
kumpulkan_usulan(Permintaan,DaftarHasil,Usulan) :-
      findall(Saran,
        (member(Hasil, DaftarHasil), usulan_perubahan(Permintaan, Hasil, Saran)),
        UsulanAwal),
      sort(UsulanAwal, Usulan).

% Alias agar bagian Azhar tetap dapat memakai kontrak antarmuka semula.
evaluate_candidate(Permintaan, Rute, Hasil) :-
    nilai_kandidat(Permintaan, Rute, Hasil).
rank_feasible(DaftarHasil, Terurut) :-
    urutkan_paket_layak(DaftarHasil, Terurut).
rank_conditional(DaftarHasil, Terurut) :-
    urutkan_paket_bersyarat(DaftarHasil, Terurut).
summarize_search(Permintaan, DaftarHasil, Lengkap, Ringkasan) :-
    ringkas_pencarian(Permintaan, DaftarHasil, Lengkap, Ringkasan).
