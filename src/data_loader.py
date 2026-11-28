"""Membaca format pertukaran JSON; pemilik fakta dan model: Faqih."""

import json
from pathlib import Path


COLLECTIONS = (
    "sources", "locations", "destinations", "schedules", "tariffs", "travel_times"
)


def load_json_object(path):
    with Path(path).open(encoding="utf-8") as stream:
        value = json.load(stream)
    if not isinstance(value, dict):
        raise ValueError("Akar JSON harus berupa objek.")
    return value


def load_knowledge(path):
    """Validasi struktur dasar; bukan evaluasi aturan kelayakan R01–R12."""
    kb = load_json_object(path)
    if kb.get("schema_version") != "0.1":
        raise ValueError("schema_version yang didukung starter adalah 0.1.")
    for name in COLLECTIONS:
        rows = kb.get(name)
        if not isinstance(rows, list):
            raise ValueError(f"{name} harus berupa daftar.")
        ids = []
        for row in rows:
            if not isinstance(row, dict) or not isinstance(row.get("id"), str):
                raise ValueError(f"Setiap rekaman {name} harus memiliki ID string.")
            ids.append(row["id"])
        if len(ids) != len(set(ids)):
            raise ValueError(f"ID ganda ditemukan pada {name}.")
    return kb
