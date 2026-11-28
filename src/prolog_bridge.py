"""Kontrak penghubung; Azhar mengintegrasikan mesin penalaran Hazza."""


def evaluate_candidate(knowledge, request, route):
    """Kembalikan hasil sesuai kontrak-modul.md setelah bridge diimplementasi.

    TODO Azhar: hubungkan ke evaluate_candidate/3 pada kb/rules.pl.
    TODO Hazza: implementasikan penilaian dan jejak aturan di Prolog.
    JSON belum diketahui (null) perlu dipetakan ke atom unknown pada Prolog.
    Kesalahan implementasi tidak boleh dipalsukan menjadi status domain unknown.
    """
    raise NotImplementedError(
        "Mesin penalaran dan bridge belum diimplementasikan. "
        "Kerjakan kb/rules.pl (Hazza) dan src/prolog_bridge.py (Azhar)."
    )
