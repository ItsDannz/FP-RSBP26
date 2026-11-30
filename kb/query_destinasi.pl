% CQ1/CQ2: penyaringan destinasi tunggal, tanpa menyimpulkan kelayakan rute.
nilai_destinasi(R,D,Categories,Result) :-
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
    hitung_kunjungan(R,D,R.departure_min,Start,End,Wait,SId,TimeChecks),
    periksa_batas(End,R.deadline_min,DeadlineState),
    buat_pemeriksaan('R06',DeadlineState,['request.deadline_min'],
        'Kunjungan tunggal harus selesai dalam jendela waktu; perjalanan belum dihitung.',[],DeadlineCheck),
    periksa_kebutuhan(R,D,Needs),
    append([[CatCheck],PriceChecks,BudgetChecks,TimeChecks,[DeadlineCheck],Needs],Checks),
    include(pemeriksaan_gagal,Checks,Violations),
    findall(M,(member(Check,Checks),member(M,Check.missing_information)),M0),sort(M0,Missing),
    (Violations\=[] -> Status=tidak_layak
    ; member(Check,Checks),Check.outcome==unknown -> Status=belum_dapat_dipastikan
    ; Status=layak),
    maplist(nilai_json,[Total,Start,End,Wait,SId],[JT,JS,JE,JW,JI]),
    catatan_pendaftaran(R,[D],Notes),
    Result=destination_result{destination_id:D,status:Status,ticket_total_rp:JT,
        visit:visit{destination_id:D,start_min:JS,end_min:JE,wait_min:JW,schedule_id:JI},
        scope:destinasi_tunggal_tanpa_perjalanan,violations:Violations,
        missing_information:Missing,checks:Checks,registration_notes:Notes}.
