:- encoding(utf8).
:- ensure_loaded('facts.pl').

% Pemilik: Hazza. Spesifikasi lengkap: aturan-dan-cq.md dan kontrak-modul.md.
% Request dan Route adalah masukan; Result mengikuti bentuk hasil satu kandidat.
% TODO: sepakati normalisasi string/atom dan bentuk Request bersama Azhar.
evaluate_candidate(_Request, _Route, _Result) :-
    throw(error(not_implemented(evaluate_candidate/3),
                context(evaluate_candidate/3,
                        'Implementasikan aturan R01-R12 sebelum menilai paket.'))).

% R01: jumlah destinasi, keunikan, kategori wajib.
% R02: tarif berlaku dan biaya menurut kategori wisatawan.
% R03: batas anggaran dan tarif individu jika diminta.
% R04: sesi, waktu tunggu, mulai dan selesai kunjungan.
% R05: perjalanan berarah termasuk titik awal dan akhir.
% R06: deadline serta batas durasi perjalanan/kunjungan.
% R07: fasilitas wajib dan metode pembayaran.
% R08: pilihan menghindari outdoor ketika hujan.
% R09: layak, tidak_layak, atau belum_dapat_dipastikan.
% R10: pembandingan preferensi paket yang layak.
% R11: jejak fakta dan aturan yang digunakan.
% R12: konflik serta alternatif tanpa perubahan batasan otomatis.
