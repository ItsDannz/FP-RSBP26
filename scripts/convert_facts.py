"""Konversi JSON KB menjadi fakta Prolog; bukan mesin inferensi."""

import argparse
from collections import defaultdict
from pathlib import Path

from src.data_loader import load_knowledge


def term(value):
    """Pertahankan perbedaan null, false, dan 0 pada representasi formal."""
    if value is None:
        return "unknown"
    if isinstance(value, bool):
        return "true" if value else "false"
    if isinstance(value, (int, float)):
        return str(value)
    if isinstance(value, str):
        escaped = value.replace("\\", "\\\\").replace("'", "''")
        escaped = escaped.replace("\n", "\\n").replace("\r", "\\r").replace("\t", "\\t")
        return "'" + escaped + "'"
    if isinstance(value, list):
        return "[" + ", ".join(term(item) for item in value) + "]"
    if isinstance(value, dict):
        pairs = ", ".join(f"kv({term(k)}, {term(v)})" for k, v in value.items())
        return "json([" + pairs + "])"
    raise TypeError(f"Jenis nilai tidak didukung: {type(value).__name__}")


def convert(kb):
    groups = defaultdict(list)

    def add(predicate, *values):
        groups[(predicate, len(values))].append(
            predicate + "(" + ", ".join(term(v) for v in values) + ")."
        )

    add("kb_dataset_kind", kb.get("metadata", {}).get("dataset_kind"))
    for r in kb["sources"]:
        add("source", r["id"], r.get("kind"), r.get("url"), r.get("retrieved_at"), r.get("verification_status"))
    for r in kb["locations"]:
        add("location", r["id"], r["name"], r.get("latitude"), r.get("longitude"))
    for r in kb["destinations"]:
        add("destination", r["id"], r["name"], r["location_id"], r.get("setting"))
        for category in r.get("categories", []):
            add("category", r["id"], category)
        for facility, state in r.get("facilities", {}).items():
            add("facility", r["id"], facility, state)
        for method in r.get("payment_methods", []):
            add("payment_method", r["id"], method)
        add("payment_list_complete", r["id"], r.get("payment_methods_complete"))
    for r in kb["schedules"]:
        add("schedule", r["id"], r["destination_id"], r.get("date"), r.get("day_of_week"),
            r.get("valid_from"), r.get("valid_until"), r.get("status"), r.get("complete"))
        for window in r.get("windows", []):
            add("visit_window", r["id"], window["open_min"], window["close_min"])
    for r in kb["tariffs"]:
        add("tariff", r["id"], r["destination_id"], r["visitor_category"], r.get("date"),
            r.get("day_of_week"), r.get("valid_from"), r.get("valid_until"), r.get("amount_rp"))
        add("tariff_conditions", r["id"], r.get("conditions", []))
        for note in r.get("registration_notes", []):
            add("tariff_registration_note", r["id"], note)
    for r in kb["travel_times"]:
        add("travel_time", r["id"], r["origin_id"], r["destination_id"],
            r["mode"], r.get("status"), r.get("duration_min"))
    for name in ("locations", "destinations", "schedules", "tariffs", "travel_times"):
        for r in kb[name]:
            for source in r.get("source_ids", []):
                add("fact_source", r["id"], source)
            for field, sources in r.get("field_sources", {}).items():
                for source in sources:
                    add("field_source", r["id"], field, source)
    lines = [
        ":- encoding(utf8).",
        "% Dihasilkan oleh scripts/convert_facts.py; perbarui data JSON sumber.",
        "% unknown = nilai belum diketahui; false = bukti negatif; 0 = nol diketahui.",
        "% Lihat kb_dataset_kind/1 untuk membedakan simulasi dari data nyata.",
        "",
    ]
    for (predicate, arity), facts in groups.items():
        lines.append(f":- dynamic {predicate}/{arity}.")
        lines.extend(facts)
        lines.append("")
    return "\n".join(lines).rstrip() + "\n"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--input", type=Path, required=True)
    parser.add_argument("--output", type=Path, default=Path("kb/facts.pl"))
    args = parser.parse_args()
    text = convert(load_knowledge(args.input))
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(text, encoding="utf-8")
    print(f"Fakta tersimpan di {args.output}")


if __name__ == "__main__":
    main()
