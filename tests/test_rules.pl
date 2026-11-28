:- encoding(utf8).
:- use_module(library(plunit)).
:- ensure_loaded('../kb/rules.pl').

% TODO Hazza: tambahkan pengujian penalaran setelah evaluate_candidate/3 dibuat.
% Acuan: examples/kasus-uji.json. Gunakan jawaban manual pada expected_fields.
% Berkas ini baru kerangka; belum berisi kasus uji penalaran yang dijalankan.
% Wajib bedakan tarif nol, tarif unknown, kegagalan terbukti, dan data kosong.
