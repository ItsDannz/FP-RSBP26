% Rincian perhitungan dipisahkan dari aturan utama.
:- encoding(utf8).
:- use_module(library(lists)).
:- use_module(library(apply)).
:- use_module(library(error)).
:- use_module(library(date)).
% Fakta dimuat terpisah: muat_kb.pl untuk aplikasi, fixture untuk tes.
:- dynamic kb_dataset_kind/1, source/5, location/4, destination/4, category/2.
:- dynamic facility/3, payment_method/2, payment_list_complete/2.
:- dynamic schedule/8, visit_window/3, tariff/8, tariff_conditions/2, tariff_registration_note/2.
:- dynamic travel_time/6, fact_source/2, field_source/3.

% Fungsi pendukung untuk membaca data, menghitung nilai, dan mencatat bukti.
% Mulai belajar dari rules.pl; file ini berisi rincian perhitungannya.
normalisasi_masukan(V, N) :-
    ( var(V) -> throw(error(instantiation_error, evaluate_candidate/3))
    ; V == null -> N = unknown
    ; V == @(null) -> N = unknown
    ; V == @(true) -> N = true
    ; V == @(false) -> N = false
    ; string(V) -> atom_string(N, V)
    ; is_dict(V) -> dict_pairs(V, Tag, P), maplist(normalisasi_pasangan, P, Q), dict_pairs(N, Tag, Q)
    ; is_list(V) -> maplist(normalisasi_masukan, V, N)
    ; N = V ).
normalisasi_pasangan(K-V, K-N) :- normalisasi_masukan(V, N).
ambil_atribut(D, K, Default, V) :- (get_dict(K, D, V) -> true ; V = Default).
atribut_wajib(D, K, V) :-
    (get_dict(K, D, V) -> true ; throw(error(existence_error(key,K), evaluate_candidate/3))).
bilangan_nonnegatif(N) :- must_be(integer, N), (N >= 0 -> true ; domain_error(not_less_than_zero, N)).
angka_diketahui(N) :- integer(N), N >= 0.
nilai_json(unknown, null) :- !.
nilai_json(N, N).
jumlahkan(Ns, Total) :- (memberchk(unknown, Ns) -> Total = unknown ; sum_list(Ns, Total)).
validasi_permintaan(R, Route) :-
    must_be(dict, R), must_be(list, Route),
    maplist(atribut_wajib(R), [request_id,date,start_location_id,end_location_id,
        departure_min,deadline_min,destination_count,mode,visitor_counts,
        budget_total_tickets_rp,visit_durations], _),
    maplist(bilangan_nonnegatif, [R.departure_min,R.deadline_min,R.budget_total_tickets_rp]),
    ( R.deadline_min >= R.departure_min, R.deadline_min < 1440 -> true
    ; domain_error(same_day_time_window, R) ),
    (memberchk(R.destination_count, [2,3]) -> true ; domain_error(destination_count,R.destination_count)),
    hari_tanggal(R.date, _),
    maplist(destinasi_dikenal, Route),
    maplist(lokasi_dikenal, [R.start_location_id,R.end_location_id]),
    must_be(list, R.visitor_counts), maplist(validasi_jumlah_wisatawan, R.visitor_counts, Counts),
    sum_list(Counts, N), (N > 0 -> true ; domain_error(positive_visitor_count,N)),
    findall(C, (member(V,R.visitor_counts), C=V.visitor_category), Cats),
    sort(Cats, UniqueCats),
    (same_length(Cats,UniqueCats) -> true ; domain_error(unique_visitor_categories,Cats)),
    forall(member(Key,[preferred_categories,required_categories,required_facilities,
                       available_payment_methods]),
           (ambil_atribut(R,Key,[],Values),must_be(list,Values),maplist(must_be(atom),Values))),
    forall(member(Key,[max_ticket_per_person_rp,max_interdestination_travel_min,max_visit_duration_min]),
           (ambil_atribut(R,Key,unknown,Value),(Value==unknown -> true ; bilangan_nonnegatif(Value)))),
    forall(member(Key,[distinct_category_assignment,avoid_outdoor_when_raining]),
           (ambil_atribut(R,Key,false,Value),must_be(boolean,Value))),
    must_be(atom,R.request_id),must_be(atom,R.mode),
    ambil_atribut(R,weather,unknown,Weather),
    (memberchk(Weather,[cerah,hujan,unknown]) -> true ; domain_error(weather,Weather)),
    must_be(list, R.visit_durations),maplist(validasi_durasi,R.visit_durations).
validasi_durasi(V) :-
    must_be(dict,V),must_be(atom,V.destination_id),
    (V.duration_min==unknown -> true ; bilangan_nonnegatif(V.duration_min)).
validasi_jumlah_wisatawan(V, N) :- must_be(dict,V), must_be(atom,V.visitor_category), N=V.count, bilangan_nonnegatif(N).
destinasi_dikenal(D) :-
    must_be(atom,D), (destination(D,_,_,_) -> true ; existence_error(destination,D)).
lokasi_dikenal(L) :-
    must_be(atom,L), (location(L,_,_,_) -> true ; existence_error(location,L)).
hari_tanggal(A, Day) :-
    must_be(atom,A),
    ( atomic_list_concat([YA,MA,DA], '-', A),
      atom_length(YA,4),atom_length(MA,2),atom_length(DA,2),
      catch(maplist(atom_number,[YA,MA,DA],[Y,M,D]),_,fail),
      catch(date_time_stamp(date(Y,M,D,0,0,0,0,-,-), Stamp),_,fail),
      stamp_date_time(Stamp,date(Y,M,D,_,_,_,_,_,_), 'UTC')
    -> day_of_the_week(date(Y,M,D),Day)
    ; domain_error(iso_date,A) ).
nomor_hari(N, N) :- integer(N), between(1,7,N), !.
nomor_hari(A, N) :- atom(A),downcase_atom(A,L),nth1(N,[senin,selasa,rabu,kamis,jumat,sabtu,minggu],L).
nomor_hari(A, N) :- atom(A),downcase_atom(A,L),nth1(N,[monday,tuesday,wednesday,thursday,friday,saturday,sunday],L).
% Tanpa tanggal khusus: hari mingguan atau setiap hari dalam masa berlaku.
% Jika hari kosong, sedikitnya satu batas tanggal harus diketahui.
berlaku_periode(Date, On, Day, From, Until) :-
    On == unknown,
    ( Day == unknown -> \+ (From == unknown, Until == unknown)
    ; nomor_hari(Day,N), hari_tanggal(Date,N) ),
    (From == unknown -> true ; Date @>= From),
    (Until == unknown -> true ; Date @=< Until).
buat_pemeriksaan(Rule, Outcome, Refs, Message, Missing, C) :-
    findall(S, (member(Ref,Refs), sumber_referensi(Ref,S)), S0),
    sort(S0,Sources),
    C=check{rule_id:Rule,outcome:Outcome,references:Refs,source_ids:Sources,
            calculation:Message,missing_information:Missing}.
% Referensi atribut menggunakan sumber khusus bila ada. Referensi satu ID
% rekaman mengumpulkan sumber umum dan sumber atributnya.
sumber_referensi(Ref,S) :-
    atomic_list_concat([Id|Fields],'.',Ref),
    ( Fields == [] ->
        (current_predicate(fact_source/2),fact_source(Id,S) ; field_source(Id,_,S))
    ; atomic_list_concat(Fields,'.',Path),Fields=[Top|_],
      (field_source(Id,Path,_) -> field_source(Id,Path,S)
      ; field_source(Id,Top,_) -> field_source(Id,Top,S)
      ; current_predicate(fact_source/2),fact_source(Id,S)) ).
catat_data_kurang(Ref, Field, Why, M) :- M=missing{reference:Ref,field:Field,reason:Why}.
pemeriksaan_gagal(C) :- C.outcome == fail.
hasil_layak(E) :- E.status == layak.
hasil_bersyarat(E) :- E.status == layak_bersyarat.
buat_pesan(Format, Args, Text) :- format(string(Text), Format, Args).

% R01: jumlah destinasi dan kategori.
kategori_destinasi(D, Cs) :- findall(C,category(D,C),C0), sort(C0,Cs).
periksa_struktur(R, Route, [C1,C2,C3]) :-
    length(Route,N), sort(Route,Unique),
    (N =:= R.destination_count, same_length(Route,Unique) -> S1=pass ; S1=fail),
    buat_pemeriksaan('R01',S1,['request.destination_count'],
        'Jumlah destinasi harus sesuai dan tidak boleh berulang.',[],C1),
    maplist(kategori_destinasi,Route,Sets), append(Sets,All), sort(All,Union),
    ambil_atribut(R,required_categories,[],Required),
    ( forall(member(K,Required),memberchk(K,Union)) -> S2=pass, M2=[]
    ; memberchk([],Sets) -> S2=unknown,
      catat_data_kurang('request.required_categories',categories,'Kategori destinasi belum lengkap.',M), M2=[M]
    ; S2=fail, M2=[] ),
    buat_pemeriksaan('R01',S2,Route,'Paket harus mencakup kategori wajib.',M2,C2),
    ambil_atribut(R,distinct_category_assignment,false,Distinct),
    ( Distinct \== true -> S3=pass, M3=[]
    ; penugasan_kategori(Sets,[]) -> S3=pass, M3=[]
    ; memberchk([],Sets) -> S3=unknown,
      catat_data_kurang('request.distinct_category_assignment',categories,'Kategori diperlukan untuk penugasan berbeda.',M0),M3=[M0]
    ; S3=fail, M3=[] ),
    buat_pemeriksaan('R01',S3,Route,'Setiap destinasi dapat diberi kategori berbeda bila diminta.',M3,C3).
penugasan_kategori([], _).
penugasan_kategori([Cs|Rest], Used) :- member(C,Cs), \+ memberchk(C,Used), penugasan_kategori(Rest,[C|Used]).

% R02-R03: tarif, biaya wisatawan, dan anggaran.
pilih_tarif(D, Cat, Date, Ts) :-
    findall(t(Id,P),tariff(Id,D,Cat,Date,_,_,_,P),Exact),
    ( Exact \= [] -> Ts=Exact
    ; findall(t(Id,P),(tariff(Id,D,Cat,On,Day,F,U,P),
                      berlaku_periode(Date,On,Day,F,U)),Ts) ).
harga_tiket(R,D,Cat,Price,Refs,Missing) :-
    harga_tiket_bersyarat(R,D,Cat,visitor{},Price,Refs,Missing,_).
harga_tiket_bersyarat(R,D,Cat,V,Price,Refs,Missing,State) :-
    pilih_tarif(D,Cat,R.date,Ts), findall(Id,member(t(Id,_),Ts),Ids),
    ( Ids=[] -> atomic_list_concat([D,tariff,Cat],'.',Ref), BaseRefs=[Ref]
    ; BaseRefs=Ids ),
    findall(option(Id,P,S,Rs,Ms),(member(t(Id,P),Ts),
        periksa_syarat_tarif(Id,V,S,Rs,Ms)),Options),
    findall(Ref,(member(option(_,_,_,Rs,_),Options),member(Ref,Rs)),ConditionRefs),
    append(BaseRefs,ConditionRefs,AllRefs),sort(AllRefs,Refs),
    % Tarif bersyarat yang gagal bukan alasan menolak tarif lain yang berlaku.
    exclude(opsi_tarif_gagal,Options,Possible),
    findall(M,(member(option(_,_,unknown,_,Ms),Possible),member(M,Ms)),ConditionMissing),
    findall(P,member(option(_,P,_,_,_),Possible),Ps),sort(Ps,Unique),
    ( Options\=[], Possible=[] -> Price=unknown,State=fail,Missing=[]
    ; member(option(_,_,pass,_,_),Possible), Unique=[Only], angka_diketahui(Only)
    -> Price=Only, State=pass,Missing=[]
    ; Price=unknown,
      State=unknown,
      informasi_harga_kurang(Possible,BaseRefs,PriceMissing),
      append(ConditionMissing,PriceMissing,Missing) ).
opsi_tarif_gagal(option(_,_,fail,_,_)).
informasi_harga_kurang([],Refs,Missing) :- !,
    findall(M,(member(Ref,Refs),catat_data_kurang(Ref,tariff,
        'Tarif untuk kategori dan tanggal ini belum tersedia.',M)),Missing).
informasi_harga_kurang(Options,_,Missing) :-
    findall(M,(member(option(Id,P,_,_,_),Options),\+ angka_diketahui(P),
        catat_data_kurang(Id,amount_rp,'Nominal tarif belum diketahui.',M)),UnknownPrices),
    findall(P,(member(option(_,P,_,_,_),Options),angka_diketahui(P)),Ps),sort(Ps,Unique),
    (Unique=[_,_|_] ->
        findall(M,(member(option(Id,_,_,_,_),Options),catat_data_kurang(Id,tariff_selection,
            'Beberapa harga masih mungkin berlaku; perlu verifikasi atau aturan pemilihan tarif.',M)),Conflicts)
    ; Conflicts=[]),
    append(UnknownPrices,Conflicts,Missing).
tarif_tanpa_syarat(Id) :-
    findall(Cs,tariff_conditions(Id,Cs),All),sort(All,[[]]).
periksa_syarat_tarif(Id,V,State,Refs,Missing) :-
    findall(Cs,tariff_conditions(Id,Cs),Lists),sort(Lists,Unique),
    ( Unique=[Conditions],is_list(Conditions) ->
        findall(S-Ref-Ms,(member(Condition,Conditions),
            periksa_bukti_syarat(V,Condition,S,Ref,Ms)),Results),
        findall(Ref,member(_-Ref-_,Results),Refs),
        findall(M,(member(_-_-Ms,Results),member(M,Ms)),Missing),
        (member(fail-_-_,Results) -> State=fail
        ; member(unknown-_-_,Results) -> State=unknown ; State=pass)
    ; State=unknown,Refs=[Id],catat_data_kurang(Id,conditions,'Daftar syarat belum pasti.',M),Missing=[M] ).
periksa_bukti_syarat(V,Condition,State,Ref,Missing) :-
    ambil_atribut(V,visitor_category,wisatawan,Category),
    atomic_list_concat([request,visitor_counts,Category,condition_evidence,Condition],'.',Ref),
    ambil_atribut(V,condition_evidence,evidence{},Evidence),
    ambil_atribut(Evidence,Condition,unknown,Value),
    ( Value==true -> State=pass,Missing=[]
    ; Value==false -> State=fail,Missing=[]
    ; State=unknown,catat_data_kurang(Ref,Condition,'Syarat ini belum diverifikasi untuk seluruh wisatawan dalam kelompok tarif.',M),Missing=[M] ).
kategori_tarif(V,D,Category) :-
    ambil_atribut(V,tariff_categories,categories{},Mapping),
    ambil_atribut(Mapping,D,V.visitor_category,Category).
biaya_destinasi(R,D,price(D,Total,Lines),Checks) :-
    include(jumlah_positif,R.visitor_counts,Visitors),
    maplist(biaya_kategori(R,D),Visitors,Lines,Checks),
    findall(Sub,member(cost(_,_,_,Sub,_),Lines),Subs), jumlahkan(Subs,Total).
jumlah_positif(V) :- V.count > 0.
biaya_kategori(R,D,V,cost(D,Category,P,Sub,Refs),C) :-
    kategori_tarif(V,D,Category),
    harga_tiket_bersyarat(R,D,Category,V,P,Refs,Missing,State),
    (angka_diketahui(P) -> Sub is V.count*P ; Sub=unknown),
    buat_pesan('Destinasi ~w, kategori tarif ~w: jumlah ~w × tarif ~w = ~w; kelayakan tarif ~w.',
        [D,Category,V.count,P,Sub,State],Msg),
    buat_pemeriksaan('R02',State,Refs,Msg,Missing,C).
periksa_anggaran(R,Prices,Total,[BudgetCheck|Checks]) :-
    findall(S,(member(price(_,_,Ls),Prices),member(cost(_,_,_,S,_),Ls),angka_diketahui(S)),Known),
    sum_list(Known,Lower),
    (Lower > R.budget_total_tickets_rp -> State=fail
    ; Total == unknown -> State=unknown
    ; State=pass),
    buat_pesan('Total tiket ~w; bagian yang sudah diketahui ~w; anggaran ~w.',
        [Total,Lower,R.budget_total_tickets_rp],Msg),
    buat_pemeriksaan('R03',State,['request.budget_total_tickets_rp'],Msg,[],BudgetCheck),
    ambil_atribut(R,max_ticket_per_person_rp,unknown,Cap),
    (Cap == unknown -> CapChecks=[]
    ; bilangan_nonnegatif(Cap),
      findall(C,(member(price(_,_,Ls),Prices),member(cost(D,Cat,P,_,Refs),Ls),
        periksa_batas(P,Cap,S), buat_pesan('Tarif ~w/~w = ~w; batas per orang per destinasi ~w.',[D,Cat,P,Cap],M),
        buat_pemeriksaan('R03',S,['request.max_ticket_per_person_rp'|Refs],M,[],C)),CapChecks)),
    periksa_total_per_orang(R,Prices,TotalChecks),
    append(CapChecks,TotalChecks,Checks).

% R03: batas kumulatif per orang untuk seluruh destinasi dalam paket.
periksa_total_per_orang(R,Prices,Checks) :-
    ambil_atribut(R,max_total_per_person_rp,unknown,Cap),
    ( Cap == unknown -> Checks=[]
    ; bilangan_nonnegatif(Cap),
      findall(C,(member(V,R.visitor_counts),V.count>0,
        total_harga_per_orang(V,Prices,Sum,Refs),
        periksa_batas(Sum,Cap,S),
        buat_pesan('Total tiket per orang kategori ~w = ~w; batas kumulatif ~w.',
            [V.visitor_category,Sum,Cap],M),
        buat_pemeriksaan('R03',S,['request.max_total_per_person_rp'|Refs],M,[],C)),Checks)).

total_harga_per_orang(V,Prices,Sum,Refs) :-
    findall(P-Rs,
        (member(price(D,_,Lines),Prices),kategori_tarif(V,D,Cat),
         member(cost(D,Cat,P,_,Rs),Lines)),Pairs),
    length(Prices,Expected),length(Pairs,Actual),
    findall(R,(member(_-Rs,Pairs),member(R,Rs)),Refs0),sort(Refs0,Refs),
    ( Actual =:= Expected -> findall(P,member(P-_,Pairs),Ps),jumlahkan(Ps,Sum)
    ; Sum = unknown ).
periksa_batas(unknown,_,unknown) :- !.
periksa_batas(Value,Cap,Status) :- (Value =< Cap -> Status=pass ; Status=fail).

% R04-R06: sesi kunjungan, perjalanan, waktu tunggu, dan deadline.
pilih_jadwal(D,Date,Ss) :-
    findall(s(Id,Status,Complete),schedule(Id,D,Date,_,_,_,Status,Complete),Exact),
    ( Exact \= [] -> Ss=Exact
    ; findall(s(Id,S,C),(schedule(Id,D,On,Day,F,U,S,C),berlaku_periode(Date,On,Day,F,U)),Ss) ).
durasi_kunjungan(R,D,Dur) :-
    findall(N,(member(V,R.visit_durations),V.destination_id==D,N=V.duration_min),Ns),
    sort(Ns,Us), (Us=[N],angka_diketahui(N) -> Dur=N ; Dur=unknown).
hitung_ruas(R,From,To,Inter,Dur,Leg,Checks) :-
    findall(t(Id,S,N),travel_time(Id,From,To,R.mode,S,N),Ts),
    findall(Id,member(t(Id,_,_),Ts),Ids0),
    (Ids0=[] -> atomic_list_concat([From,To,R.mode],':',Ref),Ids=[Ref] ; Ids=Ids0),
    findall(S-N,member(t(_,S,N),Ts),Pairs),sort(Pairs,Unique),
    (From==To -> Dur=0,State=pass,Missing=[]
    ; Unique=[estimated-N],angka_diketahui(N) -> Dur=N,State=pass,Missing=[]
    ; Unique=[unreachable-_] -> Dur=unknown,State=fail,Missing=[]
    ; Dur=unknown,State=unknown,
      findall(M,(member(Id,Ids),catat_data_kurang(Id,duration_min,'Rute atau durasi belum pasti.',M)),Missing)),
    buat_pesan('Perjalanan ~w → ~w, moda ~w, durasi ~w.',[From,To,R.mode,Dur],Msg),
    buat_pemeriksaan('R05',State,Ids,Msg,Missing,C1),
    nilai_json(Dur,JDur),
    (Ids=[Only] -> TravelId=Only ; TravelId=Ids),
    Leg=leg{origin_id:From,destination_id:To,duration_min:JDur,travel_fact_id:TravelId},
    ambil_atribut(R,max_interdestination_travel_min,unknown,Cap),
    (Inter==true, Cap\==unknown -> bilangan_nonnegatif(Cap),periksa_batas(Dur,Cap,S2),
        buat_pesan('Durasi antardestinasi ~w; batas ~w.',[Dur,Cap],M2),
        buat_pemeriksaan('R06',S2,['request.max_interdestination_travel_min'|Ids],M2,[],C2),Checks=[C1,C2]
    ; Checks=[C1]).
tambah_waktu(A,B,T) :- (angka_diketahui(A),angka_diketahui(B) -> T is A+B ; T=unknown).
hitung_kunjungan(R,D,Arrival,Start,End,Wait,ScheduleId,Checks) :-
    durasi_kunjungan(R,D,Duration), pilih_jadwal(D,R.date,Ss),
    findall(Id,member(s(Id,_,_),Ss),Ids0),
    (Ids0=[] -> atomic_list_concat([D,schedule],'.',Ref),Ids=[Ref] ; Ids=Ids0),
    findall(S,member(s(_,S,_),Ss),Statuses0),sort(Statuses0,Statuses),
    findall(w(O,C,Id),(member(s(Id,open,_),Ss),visit_window(Id,O,C)),Windows),
    (Ss\=[],forall(member(s(_,_,C),Ss),C==true) -> Complete=true ; Complete=false),
    ( Ss\=[], Statuses=[closed], Complete==true -> State=fail,ScheduleMissing=[],Why='Destinasi tutup.'
    ; Ss == [] -> State=unknown,
      findall(M,(member(Id,Ids),catat_data_kurang(Id,schedule,'Jadwal untuk tanggal ini belum tersedia.',M)),ScheduleMissing),
      Why='Jadwal belum diketahui.'
    ; Statuses\=[open] -> State=unknown,
      findall(M,(member(Id,Ids),catat_data_kurang(Id,schedule,'Status jadwal tidak pasti atau bertentangan.',M)),ScheduleMissing),
      Why='Status jadwal belum pasti.'
    ; Duration==unknown -> State=unknown,
      ScheduleMissing=[],
      Why='Durasi kunjungan belum pasti.'
    ; angka_diketahui(Arrival),
      findall(S-E-Id,(member(w(O,C,Id),Windows),S is max(Arrival,O),E is S+Duration,E=<C),Fits),
      Fits\=[] -> sort(Fits,[Start-End-ScheduleId|_]),Wait is Start-Arrival,
      State=pass,ScheduleMissing=[],Why='Seluruh kunjungan berada dalam satu sesi.'
    ; Complete==true, angka_diketahui(Duration),
      ( angka_diketahui(Arrival)
      ; forall(member(w(O,C,_),Windows),Duration>C-O) )
      -> State=fail,ScheduleMissing=[],Why='Tidak ada sesi lengkap yang dapat menampung kunjungan.'
    ; State=unknown, Why='Waktu kunjungan belum dapat dipastikan.',
      (Complete==false ->
        findall(M,(member(Id,Ids),catat_data_kurang(Id,schedule,'Daftar sesi belum lengkap.',M)),ScheduleMissing)
      ; ScheduleMissing=[]) ),
    % Durasi kosong tetap dilaporkan ketika jadwal juga unknown. Penutupan
    % yang sudah terbukti tetap gagal tanpa meminta durasi untuk tempat itu.
    (State==unknown,Duration==unknown ->
      catat_data_kurang(D,visit_duration_min,'Durasi kunjungan belum diketahui atau bertentangan.',DurationMissing),
      Missing=[DurationMissing|ScheduleMissing]
    ; Missing=ScheduleMissing),
    (State==pass -> true ; Start=unknown,End=unknown,Wait=unknown,ScheduleId=unknown),
    buat_pesan('~w: tiba ~w, mulai ~w, selesai ~w. ~w',[D,Arrival,Start,End,Why],Msg),
    buat_pemeriksaan('R04',State,Ids,Msg,Missing,RawCheck),
    (Ss\=[],Statuses=[closed],Complete==true -> Cause=destination_closed
    ; State==fail -> Cause=no_fitting_session
    ; State==pass -> Cause=visit_fits ; Cause=schedule_or_time_unknown),
    C1=RawCheck.put(reason_code,Cause),
    ambil_atribut(R,max_visit_duration_min,unknown,Cap),
    (Cap\==unknown -> bilangan_nonnegatif(Cap),periksa_batas(Duration,Cap,S2),
      buat_pemeriksaan('R06',S2,[D,'request.max_visit_duration_min'],
        'Durasi kunjungan diperiksa terhadap batas permintaan.',[],C2),Checks=[C1,C2]
    ; Checks=[C1]).
hitung_perjalanan(R,Route,Prices,Visits,Legs,Finish,Checks) :-
    susun_kunjungan(Route,R,Prices,R.start_location_id,R.departure_min,false,
            Visits,VisitLegs,LastLocation,LastEnd,StepChecks),
    hitung_ruas(R,LastLocation,R.end_location_id,false,Back,BackLeg,BackChecks),
    tambah_waktu(LastEnd,Back,Finish),
    periksa_batas(Finish,R.deadline_min,DeadlineState),
    buat_pesan('Tiba titik akhir ~w; deadline ~w.',[Finish,R.deadline_min],Msg),
    buat_pemeriksaan('R06',DeadlineState,['request.deadline_min'],Msg,[],DeadlineCheck),
    append(VisitLegs,[BackLeg],Legs),append([StepChecks,BackChecks,[DeadlineCheck]],Checks).
susun_kunjungan([],_,_,Loc,Time,_,[],[],Loc,Time,[]).
susun_kunjungan([D|Ds],R,Prices,From,PreviousEnd,Inter,[V|Vs],[L|Ls],EndLoc,EndTime,Checks) :-
    destination(D,_,Loc,_), hitung_ruas(R,From,Loc,Inter,Travel,L,LegChecks),
    tambah_waktu(PreviousEnd,Travel,Arrival),
    hitung_kunjungan(R,D,Arrival,Start,End,Wait,SId,VisitChecks),
    memberchk(price(D,Subtotal,_),Prices),
    maplist(nilai_json,[Arrival,Start,End,Wait,Subtotal],[JA,JS,JE,JW,JT]),
    nilai_json(SId,JId),
    V=visit{destination_id:D,arrival_min:JA,start_min:JS,end_min:JE,
            wait_min:JW,schedule_id:JId,ticket_subtotal_rp:JT},
    susun_kunjungan(Ds,R,Prices,Loc,End,true,Vs,Ls,EndLoc,EndTime,TailChecks),
    append([LegChecks,VisitChecks,TailChecks],Checks).

% R07-R08: fasilitas, pembayaran, dan kondisi hujan.
periksa_kebutuhan(R,D,Checks) :-
    ambil_atribut(R,required_facilities,[],Facilities),
    maplist(periksa_fasilitas(D),Facilities,FCs),
    periksa_pembayaran(R,D,PC), periksa_cuaca(R,D,WC), append(FCs,[PC,WC],Checks).
periksa_fasilitas(D,F,C) :-
    findall(V,facility(D,F,V),Vs),sort(Vs,Unique),
    atomic_list_concat([D,facilities,F],'.',Ref),
    (Unique=[true] -> State=pass,Missing=[],Cause=fasilitas_tersedia
    ; Unique=[false] -> State=fail,Missing=[],Cause=fasilitas_tidak_tersedia
    ; State=unknown,catat_data_kurang(Ref,F,'Fasilitas belum terverifikasi atau bertentangan.',M),Missing=[M],
      Cause=fasilitas_belum_diketahui),
    buat_pesan('Fasilitas wajib ~w pada ~w: ~w.',[F,D,State],Msg),
    buat_pemeriksaan('R07',State,[Ref],Msg,Missing,C0),
    C=C0.put(reason_code,Cause).
periksa_pembayaran(R,D,C) :-
    ambil_atribut(R,available_payment_methods,[],UserMethods),
    findall(P,payment_method(D,P),Methods),
    (member(P,Methods),memberchk(P,UserMethods) -> State=pass,Missing=[]
    ; findall(V,payment_list_complete(D,V),Vs),sort(Vs,[true]) -> State=fail,Missing=[]
    ; State=unknown,catat_data_kurang(D,payment_methods,'Daftar metode pembayaran belum lengkap.',M),Missing=[M]),
    buat_pemeriksaan('R07',State,[D,'request.available_payment_methods'],
            'Periksa irisan metode pembayaran wisatawan dan destinasi.',Missing,C).
periksa_cuaca(R,D,C) :-
    ambil_atribut(R,avoid_outdoor_when_raining,false,Avoid),ambil_atribut(R,weather,unknown,Weather),
    destination(D,_,_,Setting),
    ( Avoid\==true -> State=pass,Missing=[]
    ; Setting==indoor -> State=pass,Missing=[]
    ; Weather==cerah -> State=pass,Missing=[]
    ; Weather==hujan,Setting==outdoor -> State=fail,Missing=[]
    ; State=unknown,catat_data_kurang(D,weather_or_setting,
        'Perlu kepastian cuaca atau aktivitas yang tetap di dalam ruangan.',M),Missing=[M]),
    buat_pemeriksaan('R08',State,[D,'request.weather','request.avoid_outdoor_when_raining'],
            'Penghindaran outdoor hanya berlaku ketika dipilih wisatawan.',Missing,C).

% R10-R12: preferensi, penjelasan, dan usulan perubahan.
hitung_preferensi(R,Route,Status,Score,Checks) :-
    ( Status\==layak, Status\==layak_bersyarat -> Score=unknown,Checks=[]
    ; ambil_atribut(R,preferred_categories,[],Wanted),maplist(kategori_destinasi,Route,Sets),
      (Wanted==[] -> Score=0,State=pass,Matches=[]
      ; memberchk([],Sets) -> Score=unknown,State=unknown,Matches=[] ;
        append(Sets,All),sort(All,Unique),
        include(termasuk_dalam(Unique),Wanted,Matches0),sort(Matches0,Matches),
        length(Matches,Score),State=pass),
      buat_pemeriksaan('R10',State,Route,'Skor adalah jumlah minat berbeda yang tercakup.',[],Raw),
      C=Raw.put(matched_categories,Matches),Checks=[C] ).
termasuk_dalam(Set,X) :- memberchk(X,Set).

% Preferensi fasilitas dihitung terpisah dari skor kategori. Fasilitas yang
% belum diketahui atau false tidak dihitung sebagai terpenuhi.
hitung_preferensi_fasilitas(R,Route,Status,Score) :-
    ( Status\==layak, Status\==layak_bersyarat -> Score=unknown
    ; ambil_atribut(R,preferred_facilities,[],Wanted),
      findall(F,(member(D,Route),member(F,Wanted),
          findall(V,facility(D,F,V),Vs),sort(Vs,[true])),Matches0),
      sort(Matches0,Matches),length(Matches,Score) ).

kunci_peringkat(E, Key-E) :-
    (integer(E.preference_score) -> Neg is -E.preference_score
    ; throw(error(domain_error(known_preference_score,E),rank_feasible/2))),
    ( integer(E.preferred_facility_score) -> NegF is -E.preferred_facility_score
    ; NegF = 0 ),
    Key=key(Neg,NegF,E.ticket_total_rp,E.finish_min,E.route).
ambil_hasil_berurutan([],[]).
ambil_hasil_berurutan([_-V|Xs],[V|Vs]) :- ambil_hasil_berurutan(Xs,Vs).
usulan_perubahan(_,E,S) :-
    member(C,E.violations),C.rule_id=='R03',
    memberchk('request.budget_total_tickets_rp',C.references),
    ( integer(E.ticket_total_rp) -> Value=E.ticket_total_rp ; Value=unknown ),
    S=suggestion{action:tinjau_anggaran,value:Value,rule_id:'R03',route:E.route,
                 message:'Tinjau anggaran berdasarkan total tiket atau batas bawah biaya kandidat ini.',
                 status:usulan_belum_dievaluasi,scope:kandidat_ini}.
usulan_perubahan(_,E,S) :-
    member(C,E.violations),C.rule_id=='R03',
    memberchk('request.max_ticket_per_person_rp',C.references),
    S=suggestion{action:tinjau_batas_tiket,rule_id:'R03',route:E.route,
                 message:'Tinjau batas tiket per orang atau pilih destinasi dengan tarif lebih rendah.',
                 status:usulan_belum_dievaluasi,scope:kandidat_ini}.
usulan_perubahan(_,E,S) :-
    member(C,E.violations),C.rule_id=='R06',
    memberchk('request.deadline_min',C.references),integer(E.finish_min),
    S=suggestion{action:tinjau_deadline,value:E.finish_min,rule_id:'R06',route:E.route,
                 message:'Tinjau batas selesai berdasarkan waktu tiba akhir kandidat ini.',
                 status:usulan_belum_dievaluasi,scope:kandidat_ini}.
usulan_perubahan(_,E,S) :-
    member(C,E.violations),C.rule_id=='R04',get_dict(reason_code,C,destination_closed),
    S=suggestion{action:pilih_tanggal_atau_destinasi_lain,rule_id:'R04',route:E.route,
                 message:'Destinasi tutup. Pilih tanggal dengan jadwal buka terverifikasi atau ganti destinasi.',
                 status:usulan_belum_dievaluasi,scope:kandidat_ini}.
usulan_perubahan(_,E,S) :-
    member(C,E.violations),C.rule_id=='R04',get_dict(reason_code,C,no_fitting_session),
    S=suggestion{action:tinjau_jam_atau_durasi_kunjungan,rule_id:'R04',route:E.route,
                 message:'Kunjungan tidak muat dalam sesi. Tinjau waktu tiba, durasi, atau destinasi.',
                 status:usulan_belum_dievaluasi,scope:kandidat_ini}.
usulan_perubahan(_,E,S) :-
    member(C,E.violations),memberchk(C.rule_id,['R01','R02','R05','R06','R07','R08']),
    S=suggestion{action:coba_destinasi_atau_urutan_lain,rule_id:C.rule_id,route:E.route,
                 message:'Tinjau destinasi, urutan, atau persyaratan sesuai pelanggaran yang tercatat.',
                 status:usulan_belum_dievaluasi,scope:kandidat_ini}.
