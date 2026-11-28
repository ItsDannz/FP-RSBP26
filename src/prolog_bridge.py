"""Kontrak penghubung; Azhar mengintegrasikan mesin penalaran Hazza."""


def evaluate_candidate(knowledge, request, route):
    """Kembalikan hasil sesuai kontrak-modul.md setelah bridge diimplementasi.

    TODO Azhar: muat fakta aplikasi dan aturan melalui kb/muat_kb.pl,
    lalu panggil evaluate_candidate/3 yang sudah diimplementasikan Hazza.
    JSON belum diketahui (null) perlu dipetakan ke atom unknown pada Prolog.
    Kesalahan implementasi tidak boleh dipalsukan menjadi status domain unknown.
    """
    raise NotImplementedError(
        "Bridge Python–Prolog belum diimplementasikan. "
        "Hubungkan src/prolog_bridge.py ke evaluate_candidate/3 melalui kb/muat_kb.pl."
    )
