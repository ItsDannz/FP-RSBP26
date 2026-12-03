% CQ1/CQ2: penyaringan destinasi tunggal, tanpa menyimpulkan kelayakan rute.
%
% Mode:
% - visit    : memeriksa kunjungan dengan durasi dari request (CQ2).
% - schedule : hanya memeriksa status jadwal buka pada tanggal (CQ1).
% - auto     : visit jika durasi diketahui atau max_visit_duration_min diminta;
%              selain itu schedule. Pilihan ini menjaga CQ1 tetap dapat dijawab
%              ketika durasi rencana belum diisi, tanpa mengarang durasi.
nilai_destinasi(R,D,Categories,Result) :-
    nilai_destinasi(R,D,Categories,auto,Result).

nilai_destinasi(R,D,Categories,Mode0,Result) :-
    pilih_mode(R,D,Mode0,Mode),
    kategori_destinasi(D,Known),
    (Categories==[] -> CatState=pass,CatMissing=[]
    ; member(C,Categories),memberchk(C,Known) -> CatState=pass,CatMissing=[]
    ; Known==[] -> CatState=unknown,
      catat_data_kurang(D,categories,'Kategori destinasi belum tersedia.',CM),CatMissing=[CM]
    ; CatState=fail,CatMissing=[]),
    buat_pemeriksaan('R01',CatState,[D],
        'Destinasi harus memiliki sedikitnya satu kategori filter bila diminta.',CatMissing,CatCheck),
    biaya_destinasi(R,D,Price,PriceChecks),Price=price(D,Total,_),
    periksa_anggaran(R,[Price],Total,BudgetChecks),
    periksa_mode(R,D,Mode,Start,End,Wait,SId,ScheduleState,Windows,ModeChecks),
    periksa_kebutuhan(R,D,Needs),
    append([[CatCheck],PriceChecks,BudgetChecks,ModeChecks,Needs],Checks),
    include(pemeriksaan_gagal,Checks,Violations),
    findall(M,(member(Check,Checks),member(M,Check.missing_information)),M0),sort(M0,Missing),
    (Violations\=[] -> Status=tidak_layak
    ; semua_terpenuhi_kecuali_fasilitas_checks(Checks) ->
        ( ada_fasilitas_belum_diketahui_checks(Checks) -> Status=layak_bersyarat
        ; Status=layak )
    ; member(Check,Checks),Check.outcome==unknown -> Status=belum_dapat_dipastikan
    ; Status=layak),
    maplist(nilai_json,[Total,Start,End,Wait,SId],[JT,JS,JE,JW,JI]),
    catatan_pendaftaran(R,[D],Notes),
    catatan_fasilitas_preferensi(R,[D],CatatanPreferensi),
    Result=destination_result{destination_id:D,status:Status,ticket_total_rp:JT,
        mode:Mode,schedule_status:ScheduleState,schedule_id:JI,windows:Windows,
        visit:visit{destination_id:D,start_min:JS,end_min:JE,wait_min:JW,schedule_id:JI},
        scope:destinasi_tunggal_tanpa_perjalanan,violations:Violations,
        missing_information:Missing,checks:Checks,registration_notes:Notes,
        preferred_facility_notes:CatatanPreferensi}.

semua_terpenuhi_kecuali_fasilitas_checks(Checks) :-
    forall(member(Check,Checks),
        ( Check.outcome == pass
        ; Check.outcome == unknown,
          get_dict(reason_code, Check, fasilitas_belum_diketahui) )).

ada_fasilitas_belum_diketahui_checks(Checks) :-
    member(Check,Checks),
    Check.outcome == unknown,
    get_dict(reason_code, Check, fasilitas_belum_diketahui).

pilih_mode(_,_,visit,visit) :- !.
pilih_mode(_,_,schedule,schedule) :- !.
pilih_mode(R,D,auto,Mode) :-
    ( ambil_atribut(R,max_visit_duration_min,unknown,Cap), Cap \== unknown -> Mode=visit
    ; durasi_kunjungan(R,D,Dur), angka_diketahui(Dur) -> Mode=visit
    ; Mode=schedule ).

periksa_mode(R,D,visit,Start,End,Wait,SId,belum_diketahui,[],Checks) :-
    !,
    hitung_kunjungan(R,D,R.departure_min,Start,End,Wait,SId,TimeChecks),
    periksa_batas(End,R.deadline_min,DeadlineState),
    buat_pemeriksaan('R06',DeadlineState,['request.deadline_min'],
        'Kunjungan tunggal harus selesai dalam jendela waktu; perjalanan belum dihitung.',[],DeadlineCheck),
    append(TimeChecks,[DeadlineCheck],Checks).
periksa_mode(R,D,schedule,unknown,unknown,unknown,SId,ScheduleState,Windows,Checks) :-
    periksa_jadwal_buka(R,D,ScheduleState,SId,Windows,Check),
    Checks=[Check].

% CQ1: cukup membuktikan status buka/tutup pada tanggal, tanpa durasi kunjungan.
periksa_jadwal_buka(R,D,ScheduleState,SId,Windows,Check) :-
    pilih_jadwal(D,R.date,Ss),
    findall(Id,member(s(Id,_,_),Ss),Ids0),
    ( Ids0==[] -> atomic_list_concat([D,schedule],'.',Ref), Refs=[Ref]
    ; Refs=Ids0 ),
    findall(S,member(s(_,S,_),Ss),Statuses0),sort(Statuses0,Statuses),
    findall(w(O,C,Id),(member(s(Id,open,_),Ss),visit_window(Id,O,C)),W0),
    sort(W0,W1),
    ( Ss\=[],forall(member(s(_,_,C),Ss),C==true) -> Complete=true ; Complete=false ),
    ( Ss==[] ->
        Outcome=unknown,ScheduleState=belum_diketahui,SId=unknown,Windows=[],
        catat_data_kurang(Ref,schedule,'Jadwal untuk tanggal ini belum tersedia.',M),Missing=[M],
        Why='Jadwal belum diketahui.'
    ; Statuses==[closed],Complete==true ->
        Outcome=fail,ScheduleState=tutup,SId=unknown,Windows=[],Missing=[],
        Why='Destinasi tutup.'
    ; Statuses\=[open] ->
        Outcome=unknown,ScheduleState=belum_diketahui,SId=unknown,Windows=[],
        findall(M,(member(Id,Ids0),catat_data_kurang(Id,schedule,
            'Status jadwal tidak pasti atau bertentangan.',M)),Missing),
        Why='Status jadwal belum pasti.'
    ; W1==[] ->
        Outcome=unknown,ScheduleState=belum_diketahui,SId=unknown,Windows=[],
        findall(M,(member(Id,Ids0),catat_data_kurang(Id,schedule,
            'Sesi buka belum tersedia.',M)),Missing),
        Why='Sesi buka belum tersedia.'
    ; Outcome=pass,ScheduleState=buka,Missing=[],
      W1=[w(_,_,FirstId)|_],SId=FirstId,
      findall(window{open_min:O,close_min:C},member(w(O,C,_),W1),Windows),
      Why='Destinasi buka pada tanggal ini.'
    ),
    buat_pesan('~w: status jadwal ~w. ~w',[D,ScheduleState,Why],Msg),
    buat_pemeriksaan('R04',Outcome,Refs,Msg,Missing,Check).
