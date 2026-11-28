"""Pembentukan kandidat urutan; pemilik: Azhar."""

from itertools import permutations


def generate_candidates(destination_ids, destination_count):
    """Hasil masih berupa kandidat, belum rekomendasi yang terbukti layak."""
    ids = list(destination_ids)
    if destination_count not in (2, 3):
        raise ValueError("Versi awal mendukung 2 atau 3 destinasi.")
    if len(ids) != len(set(ids)):
        raise ValueError("ID destinasi harus unik.")
    return permutations(ids, destination_count)
