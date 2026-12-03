:- encoding(utf8).
:- use_module(library(plunit)).
:- use_module(library(http/json)).
:- ensure_loaded('../kb/facts_simulate.pl').
:- ensure_loaded('../kb/rules.pl').

:- dynamic review_directory/1.
:- prolog_load_context(directory,D), asserta(review_directory(D)).
:- meta_predicate review_with_facts(?,+,0).

review_base(R) :-
    review_directory(D), directory_file_path(D,'fixtures/permintaan_simulasi.json',Path),
    setup_call_cleanup(open(Path,read,In,[encoding(utf8)]),json_read_dict(In,R),close(In)).
review_eval(Patch,Route,E) :- review_base(B),R=B.put(Patch),evaluate_candidate(R,Route,E).
review_rule(E,Rule,State) :- member(C,E.checks),C.rule_id==Rule,C.outcome==State,!.
review_missing(E,Ref) :- member(M,E.missing_information),M.reference==Ref,!.
review_missing_field(E,Ref,Field) :-
    member(M,E.missing_information),M.reference==Ref,M.field==Field,!.
review_with_facts(Pattern,Replacement,Goal) :-
    findall(Pattern,call(Pattern),Old),
    setup_call_cleanup(
        (retractall(Pattern),maplist(assertz,Replacement)),
        Goal,
        (retractall(Pattern),maplist(assertz,Old))).
review_tariff(Price,Goal) :-
    review_with_facts(tariff('TAR_A_UMUM',_,_,_,_,_,_,_),
        [tariff('TAR_A_UMUM','SIM_A',umum,'2026-12-07',unknown,unknown,unknown,Price)],Goal).
:- meta_predicate review_tariff(+,0).

:- begin_tests(hazza_reasoning).

test(tc01_feasible_and_waiting) :-
    review_eval(_{},['SIM_A','SIM_B'],E),
    assertion(E.status==layak),assertion(E.ticket_total_rp=:=60000),
    assertion(E.finish_min=:=695),
    E.visits=[A,_],assertion(A.wait_min=:=10),assertion(A.start_min=:=540).

test(tc02_budget_exceeded) :-
    review_eval(_{budget_total_tickets_rp:59999},['SIM_A','SIM_B'],E),
    assertion(E.status==tidak_layak),assertion(review_rule(E,'R03',fail)).

test(tc03_deadline_exceeded) :-
    review_eval(_{deadline_min:694},['SIM_A','SIM_B'],E),
    assertion(E.status==tidak_layak),assertion(review_rule(E,'R06',fail)).

test(tc04_reverse_order) :-
    review_eval(_{},['SIM_B','SIM_A'],E),
    assertion(E.status==tidak_layak),assertion(review_rule(E,'R04',fail)).

test(tc05_unknown_tariff) :-
    review_tariff(unknown,(
        review_eval(_{},['SIM_A','SIM_B'],E),
        assertion(E.status==belum_dapat_dipastikan),
        assertion(E.ticket_total_rp==null),assertion(E.finish_min=:=695),
        assertion(review_missing(E,'TAR_A_UMUM')))).

test(tc06_unknown_travel) :-
    review_with_facts(travel_time('TT_LOC_001_LOC_002',_,_,_,_,_),
        [travel_time('TT_LOC_001_LOC_002','LOC_001','LOC_002',mobil,unknown,unknown)],(
        review_eval(_{},['SIM_A','SIM_B'],E),
        assertion(E.status==belum_dapat_dipastikan),assertion(E.finish_min==null),
        assertion(E.ticket_total_rp=:=60000),assertion(review_rule(E,'R05',unknown)))).

test(tc07_unknown_facility) :-
    review_eval(_{required_facilities:[akses_kursi_roda]},['SIM_A','SIM_C'],E),
    assertion(E.status==layak_bersyarat),assertion(E.finish_min=:=690),
    assertion(review_rule(E,'R07',unknown)),
    assertion(review_missing(E,'SIM_C.facilities.akses_kursi_roda')).

test(tc08_false_facility) :-
    review_with_facts(facility('SIM_B',tempat_ibadah,_),
        [facility('SIM_B',tempat_ibadah,false)],(
        review_eval(_{required_facilities:[tempat_ibadah]},['SIM_A','SIM_B'],E),
        assertion(E.status==tidak_layak),assertion(review_rule(E,'R07',fail)))).

test(tc09_rain_preference) :-
    review_eval(_{weather:hujan,avoid_outdoor_when_raining:true},['SIM_A','SIM_B'],E),
    assertion(E.status==tidak_layak),assertion(review_rule(E,'R08',fail)).

test(tc10_multiple_tariff_categories) :-
    review_eval(_{budget_total_tickets_rp:75000,
        visitor_counts:[_{visitor_category:umum,count:2},_{visitor_category:pelajar,count:1}]},
        ['SIM_A','SIM_B'],E),
    assertion(E.status==layak),assertion(E.ticket_total_rp=:=75000).

test(tc11_zero_tariff) :-
    review_tariff(0,(
        review_eval(_{},['SIM_A','SIM_B'],E),
        assertion(E.status==layak),assertion(E.ticket_total_rp=:=20000))).

test(tc12_known_violation_has_priority) :-
    review_tariff(unknown,(
        review_eval(_{},['SIM_B','SIM_A'],E),
        assertion(E.status==tidak_layak),assertion(E.ticket_total_rp==null),
        assertion(review_rule(E,'R04',fail)),assertion(review_rule(E,'R02',unknown)))).

test(tc13_payment_mismatch) :-
    review_eval(_{available_payment_methods:[qris]},['SIM_A','SIM_B'],E),
    assertion(E.status==tidak_layak),assertion(review_rule(E,'R07',fail)).

test(tc14_interdestination_limit) :-
    review_eval(_{max_interdestination_travel_min:14},['SIM_A','SIM_B'],E),
    assertion(E.status==tidak_layak),assertion(review_rule(E,'R06',fail)).

test(tc15_exact_deadline) :-
    review_eval(_{deadline_min:695},['SIM_A','SIM_B'],E),
    assertion(E.status==layak),assertion(E.finish_min=:=695).

test(tc16_three_distinct_categories) :-
    review_eval(_{destination_count:3,deadline_min:900,
        required_categories:[budaya,alam,edukasi],distinct_category_assignment:true},
        ['SIM_A','SIM_B','SIM_C'],E),
    assertion(E.status==layak),assertion(E.ticket_total_rp=:=90000),assertion(E.finish_min=:=760).

test(ranking_prefers_more_matching_interests) :-
    review_eval(_{},['SIM_A','SIM_B'],AB),review_eval(_{},['SIM_A','SIM_C'],AC),
    rank_feasible([AC,AB],Ranked),Ranked=[First,_],
    assertion(First.route==['SIM_A','SIM_B']).

test(incomplete_search_does_not_claim_impossibility) :-
    review_base(R),review_eval(_{budget_total_tickets_rp:1},['SIM_A','SIM_B'],E),
    summarize_search(R,[E],false,S),assertion(S.status==pencarian_belum_lengkap).

test(unknown_search_requests_verification) :-
    review_base(R),review_eval(_{required_facilities:[akses_kursi_roda]},['SIM_A','SIM_C'],E),
    summarize_search(R,[E],true,S),assertion(S.status==layak_bersyarat),
    assertion((member(X,S.suggestions),get_dict(action,X,verifikasi_fasilitas))).

test(alternative_is_only_a_proposal) :-
    review_base(B),R=B.put(_{budget_total_tickets_rp:59999}),
    evaluate_candidate(R,['SIM_A','SIM_B'],E),summarize_search(R,[E],true,S),
    assertion(S.status==tidak_ada_paket_layak),
    assertion((member(X,S.suggestions),get_dict(action,X,tinjau_anggaran),
               get_dict(value,X,60000),get_dict(status,X,usulan_belum_dievaluasi))),
    assertion(R.budget_total_tickets_rp=:=59999).

test(specific_closed_day_overrides_weekly_opening) :-
    review_with_facts(schedule('SCH_A',_,_,_,_,_,_,_),
        [schedule('SCH_A','SIM_A','2026-12-07',unknown,unknown,unknown,closed,true)],
      review_with_facts(schedule('SCH_A_WEEK',_,_,_,_,_,_,_),
        [schedule('SCH_A_WEEK','SIM_A',unknown,senin,unknown,unknown,open,true)],
        review_with_facts(visit_window('SCH_A_WEEK',_,_),[visit_window('SCH_A_WEEK',540,1000)],(
          review_eval(_{},['SIM_A','SIM_B'],E),assertion(E.status==tidak_layak),
          assertion(review_rule(E,'R04',fail)))))).

test(incomplete_schedule_without_known_window_is_unknown) :-
    review_with_facts(schedule('SCH_A',_,_,_,_,_,_,_),
        [schedule('SCH_A','SIM_A','2026-12-07',unknown,unknown,unknown,open,false)],
      review_with_facts(visit_window('SCH_A',_,_),[],(
        review_eval(_{},['SIM_A','SIM_B'],E),
        assertion(E.status==belum_dapat_dipastikan),assertion(review_rule(E,'R04',unknown))))).

test(invalid_calendar_date,[throws(error(domain_error(iso_date,_),_))]) :-
    review_eval(_{date:'2026-02-30'},['SIM_A','SIM_B'],_).

test(unknown_special_tariff_condition_is_not_assumed_true) :-
    review_with_facts(tariff_conditions('TAR_A_UMUM',_),
        [tariff_conditions('TAR_A_UMUM',[kartu_khusus])],(
        review_eval(_{},['SIM_A','SIM_B'],E),
        assertion(E.status==belum_dapat_dipastikan),assertion(E.ticket_total_rp==null))).

test(conflicting_tariff_is_unknown) :-
    review_with_facts(tariff('TAR_CONFLICT',_,_,_,_,_,_,_),
        [tariff('TAR_CONFLICT','SIM_A',umum,'2026-12-07',unknown,unknown,unknown,25000)],(
        review_eval(_{},['SIM_A','SIM_B'],E),
        assertion(E.status==belum_dapat_dipastikan),assertion(E.ticket_total_rp==null))).

test(return_trip_is_required) :-
    review_with_facts(travel_time('TT_LOC_002_LOC_000',_,_,_,_,_),[],(
        review_eval(_{},['SIM_A','SIM_B'],E),
        assertion(E.status==belum_dapat_dipastikan),assertion(E.finish_min==null))).

test(known_partial_cost_can_already_exceed_budget) :-
    review_tariff(unknown,(
        review_eval(_{budget_total_tickets_rp:10000},['SIM_A','SIM_B'],E),
        assertion(E.status==tidak_layak),assertion(review_rule(E,'R03',fail)))).

test(required_category_not_covered) :-
    review_eval(_{required_categories:[kuliner]},['SIM_A','SIM_B'],E),
    assertion(E.status==tidak_layak),assertion(review_rule(E,'R01',fail)).

test(weekly_schedule_applies) :-
    review_with_facts(schedule('SCH_A',_,_,_,_,_,_,_),
        [schedule('SCH_A','SIM_A',unknown,senin,unknown,unknown,open,true)],(
        review_eval(_{},['SIM_A','SIM_B'],E),assertion(E.status==layak))).

test(jadwal_rentang_terbuka_memungkinkan_paket_layak) :-
    review_with_facts(schedule('SCH_A',_,_,_,_,_,_,_),
        [schedule('SCH_A','SIM_A',unknown,unknown,'2026-12-06','2026-12-08',open,true)],(
        review_eval(_{},['SIM_A','SIM_B'],E),
        assertion(E.status==layak),assertion(E.finish_min=:=695),
        assertion(review_rule(E,'R04',pass)))).

test(jadwal_rentang_tutup_menggugurkan_paket) :-
    review_with_facts(schedule('SCH_A',_,_,_,_,_,_,_),
        [schedule('SCH_A','SIM_A',unknown,unknown,'2026-12-06','2026-12-08',closed,true)],(
        review_eval(_{},['SIM_A','SIM_B'],E),
        assertion(E.status==tidak_layak),assertion(review_rule(E,'R04',fail)))).

test(tarif_rentang_digunakan_untuk_menghitung_biaya) :-
    review_with_facts(tariff('TAR_A_UMUM',_,_,_,_,_,_,_),
        [tariff('TAR_A_UMUM','SIM_A',umum,unknown,unknown,'2026-12-06','2026-12-08',25000)],(
        review_eval(_{},['SIM_A','SIM_B'],E),
        assertion(E.status==layak),assertion(E.ticket_total_rp=:=70000))).

test(jadwal_rentang_mencakup_batas_dan_menolak_tanggal_di_luarnya) :-
    review_with_facts(schedule('SCH_A',_,_,_,_,_,_,_),
        [schedule('SCH_A','SIM_A',unknown,unknown,'2026-12-06','2026-12-08',open,true)],
        forall(member(Tanggal-Hasil,[
            '2026-12-05'-[],
            '2026-12-06'-[s('SCH_A',open,true)],
            '2026-12-08'-[s('SCH_A',open,true)],
            '2026-12-09'-[]]),
            (pilih_jadwal('SIM_A',Tanggal,Jadwal),assertion(Jadwal==Hasil)))).

test(tarif_rentang_mencakup_batas_dan_menolak_tanggal_di_luarnya) :-
    review_with_facts(tariff('TAR_A_UMUM',_,_,_,_,_,_,_),
        [tariff('TAR_A_UMUM','SIM_A',umum,unknown,unknown,'2026-12-06','2026-12-08',25000)],
        forall(member(Tanggal-Hasil,[
            '2026-12-05'-[],
            '2026-12-06'-[t('TAR_A_UMUM',25000)],
            '2026-12-08'-[t('TAR_A_UMUM',25000)],
            '2026-12-09'-[]]),
            (pilih_tarif('SIM_A',umum,Tanggal,Tarif),assertion(Tarif==Hasil)))).

test(tanggal_khusus_menggantikan_jadwal_rentang) :-
    review_with_facts(schedule('SCH_A',_,_,_,_,_,_,_),
        [schedule('SCH_A','SIM_A','2026-12-07',unknown,unknown,unknown,closed,true)],
      review_with_facts(schedule('SCH_A_RANGE',_,_,_,_,_,_,_),
        [schedule('SCH_A_RANGE','SIM_A',unknown,unknown,'2026-12-06','2026-12-08',open,true)],
        review_with_facts(visit_window('SCH_A_RANGE',_,_),[visit_window('SCH_A_RANGE',540,660)],(
          pilih_jadwal('SIM_A','2026-12-07',Jadwal),
          assertion(Jadwal==[s('SCH_A',closed,true)]),
          review_eval(_{},['SIM_A','SIM_B'],E),assertion(E.status==tidak_layak))))).

test(tanggal_khusus_menggantikan_tarif_rentang) :-
    review_with_facts(tariff('TAR_A_RANGE',_,_,_,_,_,_,_),
        [tariff('TAR_A_RANGE','SIM_A',umum,unknown,unknown,'2026-12-06','2026-12-08',25000)],(
        pilih_tarif('SIM_A',umum,'2026-12-07',Tarif),
        assertion(Tarif==[t('TAR_A_UMUM',20000)]),
        review_eval(_{},['SIM_A','SIM_B'],E),assertion(E.ticket_total_rp=:=60000))).

test(pola_mingguan_tetap_memeriksa_hari_dan_masa_berlaku) :-
    review_with_facts(schedule('SCH_A',_,_,_,_,_,_,_),
        [schedule('SCH_A','SIM_A',unknown,senin,'2026-12-07','2026-12-14',open,true)],
      review_with_facts(tariff('TAR_A_UMUM',_,_,_,_,_,_,_),
        [tariff('TAR_A_UMUM','SIM_A',umum,unknown,senin,'2026-12-07','2026-12-14',20000)],
        forall(member(Tanggal-HasilJadwal-HasilTarif,[
            '2026-11-30'-[]-[],
            '2026-12-07'-[s('SCH_A',open,true)]-[t('TAR_A_UMUM',20000)],
            '2026-12-08'-[]-[],
            '2026-12-14'-[s('SCH_A',open,true)]-[t('TAR_A_UMUM',20000)],
            '2026-12-21'-[]-[]]),(
            pilih_jadwal('SIM_A',Tanggal,Jadwal),assertion(Jadwal==HasilJadwal),
            pilih_tarif('SIM_A',umum,Tanggal,Tarif),assertion(Tarif==HasilTarif))))).

test(rentang_dengan_satu_batas_tanggal_didukung) :-
    forall(member(Dari-Sampai-Tanggal-Jumlah,[
        '2026-12-07'-unknown-'2026-12-08'-1,
        '2026-12-07'-unknown-'2026-12-06'-0,
        unknown-'2026-12-07'-'2026-12-06'-1,
        unknown-'2026-12-07'-'2026-12-08'-0]),
      review_with_facts(schedule('SCH_A',_,_,_,_,_,_,_),
        [schedule('SCH_A','SIM_A',unknown,unknown,Dari,Sampai,open,true)],
        review_with_facts(tariff('TAR_A_UMUM',_,_,_,_,_,_,_),
          [tariff('TAR_A_UMUM','SIM_A',umum,unknown,unknown,Dari,Sampai,20000)],(
          pilih_jadwal('SIM_A',Tanggal,Jadwal),length(Jadwal,Jumlah),
          pilih_tarif('SIM_A',umum,Tanggal,Tarif),length(Tarif,Jumlah))))).

test(semua_aturan_tanggal_kosong_tetap_belum_diketahui) :-
    review_with_facts(schedule('SCH_A',_,_,_,_,_,_,_),
        [schedule('SCH_A','SIM_A',unknown,unknown,unknown,unknown,open,true)],
      review_with_facts(tariff('TAR_A_UMUM',_,_,_,_,_,_,_),
        [tariff('TAR_A_UMUM','SIM_A',umum,unknown,unknown,unknown,unknown,20000)],(
        review_eval(_{},['SIM_A','SIM_B'],E),
        assertion(E.status==belum_dapat_dipastikan),
        assertion(E.ticket_total_rp==null),assertion(E.finish_min==null),
        assertion(review_rule(E,'R02',unknown)),assertion(review_rule(E,'R04',unknown))))).

test(earliest_session_that_fits_is_selected) :-
    review_with_facts(visit_window('SCH_A',_,_),
        [visit_window('SCH_A',540,570),visit_window('SCH_A',600,660)],(
        review_eval(_{},['SIM_A','SIM_B'],E),E.visits=[A,_],
        assertion(E.status==layak),assertion(A.start_min=:=600),assertion(A.wait_min=:=70))).

test(field_provenance_overrides_record_source) :-
    review_with_facts(field_source('SIM_C',facilities,_),
        [field_source('SIM_C',facilities,'SRC_FACILITY')],(
        review_eval(_{required_facilities:[akses_kursi_roda]},['SIM_A','SIM_C'],E),
        once((member(C,E.checks),C.references==['SIM_C.facilities.akses_kursi_roda'])),
        assertion(C.source_ids==['SRC_FACILITY']))).

test(enam_syarat_dan_aturan_utama_terbukti) :-
    review_base(R), siapkan_paket(R,['SIM_A','SIM_B'],Paket),
    assertion(struktur_sesuai(Paket)),
    assertion(anggaran_cukup(Paket)),
    assertion(jadwal_sesuai(Paket)),
    assertion(waktu_cukup(Paket)),
    assertion(kebutuhan_terpenuhi(Paket)),
    assertion(kondisi_sesuai(Paket)),
    assertion(paket_layak(Paket)),
    biaya_paket(Paket,Biaya), assertion(Biaya=:=60000).

test(alias_indonesia_dan_antarmuka_tim_memberi_hasil_sama) :-
    review_base(R), nilai_kandidat(R,['SIM_A','SIM_B'],Indonesia),
    evaluate_candidate(R,['SIM_A','SIM_B'],KontrakTim),
    assertion(Indonesia==KontrakTim).

test(tarif_belum_diketahui_tidak_membuktikan_paket_layak) :-
    review_tariff(unknown,(
        review_base(R), siapkan_paket(R,['SIM_A','SIM_B'],Paket),
        assertion(\+ paket_layak(Paket)),
        assertion(status_paket(Paket,belum_dapat_dipastikan)),
        assertion(\+ status_paket(Paket,tidak_layak)))).

test(pelanggaran_didahulukan_meski_status_query_sudah_diisi) :-
    review_tariff(unknown,(
        review_base(R), siapkan_paket(R,['SIM_B','SIM_A'],Paket),
        assertion(status_paket(Paket,tidak_layak)),
        assertion(\+ status_paket(Paket,belum_dapat_dipastikan)),
        assertion(\+ paket_layak(Paket)))).

test(daftar_bukti_kosong_tidak_dianggap_terpenuhi) :-
    assertion(\+ struktur_sesuai(paket{pemeriksaan:[]})).

test(jadwal_tidak_ada_dan_durasi_kosong_dilaporkan_bersama) :-
    review_with_facts(schedule('SCH_A',_,_,_,_,_,_,_),[],(
        review_eval(_{visit_durations:[]},['SIM_A','SIM_B'],E),
        assertion(E.status==belum_dapat_dipastikan),
        assertion(review_missing(E,'SIM_A.schedule')),
        assertion(review_missing_field(E,'SIM_A',visit_duration_min)))).

test(status_jadwal_unknown_tidak_menutupi_durasi_kosong) :-
    review_with_facts(schedule('SCH_A',_,_,_,_,_,_,_),
        [schedule('SCH_A','SIM_A','2026-12-07',unknown,unknown,unknown,unknown,false)],(
        review_eval(_{visit_durations:[]},['SIM_A','SIM_B'],E),
        assertion(E.status==belum_dapat_dipastikan),
        assertion(review_missing(E,'SCH_A')),
        assertion(review_missing_field(E,'SIM_A',visit_duration_min)))).

test(jadwal_tutup_tetap_gagal_meski_durasi_kosong) :-
    review_with_facts(schedule('SCH_A',_,_,_,_,_,_,_),
        [schedule('SCH_A','SIM_A','2026-12-07',unknown,unknown,unknown,closed,true)],(
        review_eval(_{visit_durations:[]},['SIM_A','SIM_B'],E),
        assertion(E.status==tidak_layak),assertion(review_rule(E,'R04',fail)),
        assertion(\+ review_missing_field(E,'SIM_A',visit_duration_min)))).

test(fakta_aplikasi_tidak_dimuat_oleh_pengujian) :-
    assertion(\+ (source_file(Berkas), sub_atom(Berkas,_,_,0,'/kb/facts.pl'))).

:- end_tests(hazza_reasoning).
