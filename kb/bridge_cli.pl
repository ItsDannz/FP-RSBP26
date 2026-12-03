% Antarmuka JSON. Fakta aplikasi selalu dipilih melalui berkas sementara.
:- encoding(utf8).
:- use_module(library(http/json)).

bridge_main :- catch(bridge_run, Error, bridge_error(Error)).
bridge_run :-
    current_prolog_flag(argv, [RulesFile,FactsFile]),
    load_files(RulesFile, [if(not_loaded)]), load_files(FactsFile, []),
    json_read_dict(current_input, Payload), normalisasi_masukan(Payload, Input),
    (bridge_process(Input, Result) -> true ; throw(error(bridge_failed,bridge_main/0))),
    bridge_json(Result,Json), json_write_dict(current_output, Json, [width(0)]), nl.
bridge_error(Error) :-
    message_to_string(Error, Message),
    json_write_dict(current_output, _{error:Message}, [width(0)]), nl, halt(2).

bridge_process(I, Result) :-
    ( I.operation == evaluate -> evaluate_candidate(I.request,I.route,Result)
    ; I.operation == search ->
        validasi_permintaan(I.request,[]),
        maplist(evaluate_candidate(I.request),I.routes,Results),
        bridge_report(I.request,Results,I.search_complete,Result)
    ; I.operation == summarize -> bridge_report(I.request,I.results,I.search_complete,Result)
    ; I.operation == rank -> rank_feasible(I.results,Ranked), Result=_{ranked:Ranked}
    ; I.operation == filter_destinations ->
        validasi_permintaan(I.request,[]),
        maplist(must_be(atom),I.categories),
        ( get_dict(mode,I,Mode0) ->
            ( memberchk(Mode0,[auto,schedule,visit]) -> Mode=Mode0
            ; domain_error(filter_mode,Mode0) )
        ; Mode=auto ),
        findall(E,(destination(D,_,_,_),nilai_destinasi(I.request,D,I.categories,Mode,E)),Results),
        Result=_{results:Results,scope:destinasi_tunggal_tanpa_perjalanan}
    ; domain_error(bridge_operation,I.operation) ).

bridge_report(Request,Results,Complete,Report) :-
    summarize_search(Request,Results,Complete,Summary),
    include(bridge_status(layak),Results,Feasible),
    partition(bridge_known_score,Feasible,Known,Unranked), rank_feasible(Known,Ranked),
    jelaskan_peringkat(Ranked,RankingReasons),
    include(bridge_status(tidak_layak),Results,Infeasible),
    include(bridge_status(belum_dapat_dipastikan),Results,Uncertain),
    include(bridge_status(layak_bersyarat),Results,ConditionalAll),
    partition(bridge_known_score,ConditionalAll,ConditionalKnown,ConditionalUnranked),
    rank_conditional(ConditionalKnown,ConditionalRanked),
    append(ConditionalRanked,ConditionalUnranked,Conditional),
    jelaskan_peringkat(ConditionalRanked,ConditionalReasons),
    length(Results,Count), (Unranked==[] -> RankingComplete=true ; RankingComplete=false),
    (ConditionalUnranked==[] -> ConditionalRankingComplete=true ; ConditionalRankingComplete=false),
    Report=report{status:Summary.status,search_complete:Complete,evaluated_count:Count,
        ranked_feasible:Ranked,unranked_feasible:Unranked,ranking_complete:RankingComplete,
        infeasible:Infeasible,uncertain:Uncertain,conditional_feasible:Conditional,
        conditional_ranking_complete:ConditionalRankingComplete,
        suggestions:Summary.suggestions,ranking_explanations:RankingReasons,
        conditional_ranking_explanations:ConditionalReasons}.
bridge_status(Status,Result) :- Result.status == Status.
bridge_known_score(Result) :- integer(Result.preference_score).

bridge_json(unknown,null) :- !.
bridge_json(Value,Json) :- is_dict(Value), !,
    dict_pairs(Value,Tag,Pairs),maplist(bridge_pair,Pairs,Converted),dict_pairs(Json,Tag,Converted).
bridge_json(Value,Json) :- is_list(Value), !,maplist(bridge_json,Value,Json).
bridge_json(Value,Value).
bridge_pair(Key-unknown,Key-unknown) :- memberchk(Key,[outcome,status]), !.
bridge_pair(Key-Value,Key-Json) :- bridge_json(Value,Json).
