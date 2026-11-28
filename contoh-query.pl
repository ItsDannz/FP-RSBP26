% Contoh query ringkas untuk belajar dan presentasi.
:- encoding(utf8).
:- use_module(library(http/json)).
:- ensure_loaded('kb/facts_simulate.pl').
:- ensure_loaded('kb/rules.pl').

:- dynamic direktori_contoh/1.
:- prolog_load_context(directory,D), asserta(direktori_contoh(D)).

permintaan_contoh(Permintaan) :-
    direktori_contoh(Direktori),
    directory_file_path(Direktori,'tests/fixtures/permintaan_simulasi.json',Berkas),
    setup_call_cleanup(
        open(Berkas,read,Masukan,[encoding(utf8)]),
        json_read_dict(Masukan,Permintaan),
        close(Masukan)).

paket_contoh(Paket) :-
    permintaan_contoh(Permintaan),
    siapkan_paket(Permintaan,['SIM_A','SIM_B'],Paket).

contoh_anggaran(Biaya) :-
    paket_contoh(Paket),
    anggaran_cukup(Paket),
    biaya_paket(Paket,Biaya).

contoh_hasil(Status,Biaya,Selesai) :-
    paket_contoh(Paket),
    status_paket(Paket,Status),
    biaya_paket(Paket,Biaya),
    Selesai = Paket.selesai.
