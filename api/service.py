"""Thin read-only service layer wrapping src/data_loader.py, src/planner.py, and src/prolog_bridge.py."""

from __future__ import annotations

from copy import deepcopy
from datetime import date as dt_date
from functools import lru_cache
from itertools import combinations, permutations
from math import perm
from pathlib import Path
import time
from typing import Any

from src.data_loader import (
    knowledge_warnings,
    load_json_object,
    load_knowledge,
    load_request,
    request_warnings,
    summarize_knowledge_completeness,
    validate_request,
)
from src.planner import plan_packages
from src.prolog_bridge import (
    evaluate_candidate,
    evaluate_candidates,
    filter_destinations,
    find_swipl_executable,
)

ROOT = Path(__file__).resolve().parents[1]
KB_PATH = ROOT / "data/kb-nyata.json"
DEFAULT_PORTAL_REQUEST_PATH = ROOT / "data/permintaan-portal.json"

PRIMARY_FACILITIES = [
    "akses_kursi_roda",
    "tempat_ibadah",
    "ramah_anak",
    "toilet_disabilitas",
]

PRESET_DEFINITIONS = [
    {
        "id": "portal_default",
        "code": "PORTAL",
        "title": "Keluarga Portal Surabaya (Default)",
        "description": "1 WNI dewasa + 1 WNI anak, anggaran Rp100.000, pukul 08.30–13.00, 2 destinasi.",
        "path": "data/permintaan-portal.json",
        "recommended_page": "planner",
    },
    {
        "id": "cq1_fasilitas",
        "code": "CQ1",
        "title": "CQ1 — Akses Kursi Roda & Tempat Ibadah",
        "description": "Penyaringan destinasi dengan fasilitas wajib akses kursi roda & tempat ibadah (mode schedule).",
        "path": "examples/manual-cq/cq1-fasilitas.json",
        "recommended_page": "explore",
        "filter_categories": ["budaya", "alam"],
        "filter_mode": "schedule",
    },
    {
        "id": "cq2_keluarga",
        "code": "CQ2",
        "title": "CQ2 — Wisata Keluarga Ramah Anak",
        "description": "1 dewasa + 1 anak, wajib ramah_anak, pukul 08.30–13.00, anggaran Rp100.000.",
        "path": "examples/manual-cq/cq2-keluarga.json",
        "recommended_page": "planner",
        "filter_categories": ["edukasi", "keluarga", "rekreasi"],
        "filter_mode": "visit",
    },
    {
        "id": "cq3_tiga_destinasi",
        "code": "CQ3",
        "title": "CQ3 — Kombinasi 3 Destinasi Berbeda Kategori",
        "description": "3 destinasi wajib mencakup budaya, alam, edukasi (distinct_category_assignment=true), batas Rp150.000/orang.",
        "path": "examples/manual-cq/cq3-tiga-destinasi.json",
        "recommended_page": "planner",
        "max_candidates": 200,
    },
    {
        "id": "cq4_hujan",
        "code": "CQ4-Hujan",
        "title": "CQ4 — Kondisi Hujan (Hindari Outdoor)",
        "description": "Cuaca hujan dengan avoid_outdoor_when_raining=true; destinasi outdoor ditolak (R08), mixed belum pasti.",
        "path": "examples/manual-cq/cq4-hujan.json",
        "recommended_page": "planner",
    },
    {
        "id": "cq4_malam",
        "code": "CQ4-Malam",
        "title": "CQ4 — Wisata Jam Malam (19.00–22.00)",
        "description": "Jadwal malam 19.00–22.00; destinasi tutup siang gugur (R04), kuliner & ruang malam lolos.",
        "path": "examples/manual-cq/cq4-malam.json",
        "recommended_page": "planner",
    },
    {
        "id": "cq8_anggaran",
        "code": "CQ8",
        "title": "CQ8 — Uji Konflik & Usulan Anggaran (R12)",
        "description": "Menguji deteksi konflik dan usulan perbaikan dari mesin Prolog (R12) tanpa perubahan otomatis.",
        "path": "examples/manual-cq/cq8-anggaran.json",
        "recommended_page": "planner",
    },
    {
        "id": "permintaan_nyata_user",
        "code": "CQ7",
        "title": "CQ7 — Input Awal Pengguna (Data Belum Lengkap)",
        "description": "Contoh input pengguna yang belum mengisi durasi seluruh destinasi (open-world / belum pasti).",
        "path": "data/permintaan-nyata.json",
        "recommended_page": "planner",
    },
]


class KnowledgeStore:
    """In-memory read-only index of data/kb-nyata.json loaded once at startup."""

    def __init__(self, kb_path: Path = KB_PATH) -> None:
        self.kb_path = kb_path
        self.kb = load_knowledge(kb_path)
        self.default_portal_request = load_request(DEFAULT_PORTAL_REQUEST_PATH, kb=self.kb)

        self.dest_location_ids: set[str] = {d["location_id"] for d in self.kb["destinations"]}
        self.locations_by_id: dict[str, dict[str, Any]] = {
            row["id"]: row for row in self.kb["locations"]
        }
        self.destinations_by_id: dict[str, dict[str, Any]] = {
            row["id"]: row for row in self.kb["destinations"]
        }
        self.sources_by_id: dict[str, dict[str, Any]] = {
            row["id"]: row for row in self.kb["sources"]
        }
        self.schedules_by_dest: dict[str, list[dict[str, Any]]] = {}
        for row in self.kb["schedules"]:
            self.schedules_by_dest.setdefault(row["destination_id"], []).append(row)

        self.tariffs_by_dest: dict[str, list[dict[str, Any]]] = {}
        for row in self.kb["tariffs"]:
            self.tariffs_by_dest.setdefault(row["destination_id"], []).append(row)

        self.default_durations_by_dest: dict[str, dict[str, Any]] = {
            item["destination_id"]: item
            for item in self.default_portal_request.get("visit_durations", [])
        }

        self.travel_lookup: dict[tuple[str, str, str], int] = {}
        for row in self.kb.get("travel_times", []):
            if row.get("status") == "estimated" and isinstance(row.get("duration_min"), int):
                self.travel_lookup[(row["origin_id"], row["destination_id"], row["mode"])] = row["duration_min"]

        self.metadata_payload = self._build_metadata_payload()

    def _is_permanently_closed(self, dest_id: str) -> bool:
        schs = self.schedules_by_dest.get(dest_id, [])
        if not schs:
            return False
        has_routine_closed = any(
            s.get("date") is None
            and s.get("day_of_week") is None
            and s.get("status") == "closed"
            and not s.get("windows")
            for s in schs
        )
        has_any_open = any(s.get("status") == "open" for s in schs)
        return has_routine_closed and not has_any_open

    def _normalize_location(self, loc: dict[str, Any]) -> dict[str, Any]:
        is_hub = loc["id"] not in self.dest_location_ids
        return {
            **loc,
            "is_hub": is_hub,
            "hub_category": loc.get("hub_category") or ("Jalan Utama" if is_hub else None),
            "area": loc.get("area") or ("Surabaya Pusat" if loc["id"] == "LOC001" else None),
            "source_ids": list(loc.get("source_ids") or []),
        }

    def _normalize_schedule(self, s: dict[str, Any]) -> dict[str, Any]:
        return {
            **s,
            "windows": list(s.get("windows") or []),
            "source_ids": list(s.get("source_ids") or []),
        }

    def _normalize_tariff(self, t: dict[str, Any]) -> dict[str, Any]:
        return {
            **t,
            "conditions": list(t.get("conditions") or []),
            "registration_notes": list(t.get("registration_notes") or []),
            "source_ids": list(t.get("source_ids") or []),
        }

    def _build_destination_summary(self, dest: dict[str, Any]) -> dict[str, Any]:
        did = dest["id"]
        tariffs = self.tariffs_by_dest.get(did, [])
        known_amounts = [t["amount_rp"] for t in tariffs if isinstance(t.get("amount_rp"), int)]
        has_null_tariff = any(t.get("amount_rp") is None for t in tariffs)
        tariff_cats = sorted({t["visitor_category"] for t in tariffs})

        seen_notes: list[str] = []
        for t in tariffs:
            for note in (t.get("registration_notes") or []):
                if note not in seen_notes:
                    seen_notes.append(note)

        dur_entry = self.default_durations_by_dest.get(did)
        schs = self.schedules_by_dest.get(did, [])

        return {
            "id": did,
            "name": dest["name"],
            "location_id": dest["location_id"],
            "address": dest.get("address"),
            "categories": list(dest.get("categories") or []),
            "setting": dest.get("setting"),
            "facilities": dict(dest.get("facilities") or {}),
            "payment_methods": list(dest.get("payment_methods") or []),
            "payment_methods_complete": dest.get("payment_methods_complete"),
            "description": dest.get("description"),
            "source_ids": list(dest.get("source_ids") or []),
            "field_sources": dict(dest.get("field_sources") or {}),
            "activity_type": dest.get("activity_type"),
            "returns_to_start": dest.get("returns_to_start"),
            "published_hours": dest.get("published_hours"),
            "visit_requirements": list(dest.get("visit_requirements") or []),
            "visit_notes": list(dest.get("visit_notes") or []),
            "permanently_closed": self._is_permanently_closed(did),
            "schedule_slot_count": len(schs),
            "default_duration_min": dur_entry.get("duration_min") if dur_entry else None,
            "default_duration_basis": dur_entry.get("basis") if dur_entry else None,
            "tariff_summary": {
                "min_rp": min(known_amounts) if known_amounts else None,
                "max_rp": max(known_amounts) if known_amounts else None,
                "has_null_tariff": has_null_tariff,
                "visitor_categories": tariff_cats,
                "registration_notes": seen_notes,
            },
        }

    def _build_metadata_payload(self) -> dict[str, Any]:
        all_categories = sorted(
            {c for d in self.kb["destinations"] for c in (d.get("categories") or [])}
        )
        all_payments = sorted(
            {p for d in self.kb["destinations"] for p in (d.get("payment_methods") or [])}
        )
        extra_facilities = sorted(
            {
                f
                for d in self.kb["destinations"]
                for f in (d.get("facilities") or {}).keys()
                if f not in PRIMARY_FACILITIES
            }
        )
        all_visitor_cats = sorted(
            {t["visitor_category"] for t in self.kb["tariffs"]}
            | {
                vc["visitor_category"]
                for vc in self.default_portal_request.get("visitor_counts", [])
            }
        )
        destinations = [self._build_destination_summary(d) for d in self.kb["destinations"]]
        permanently_closed_ids = [d["id"] for d in destinations if d["permanently_closed"]]

        normalized_locations = [self._normalize_location(l) for l in self.kb["locations"]]
        hub_locations = [l for l in normalized_locations if l["is_hub"]]

        completeness = summarize_knowledge_completeness(self.kb)
        return {
            "schema_version": self.kb.get("schema_version", "0.1"),
            "dataset_kind": self.kb.get("metadata", {}).get("dataset_kind"),
            "metadata": self.kb.get("metadata", {}),
            "counts": completeness["counts"],
            "completeness": completeness,
            "permanently_closed_ids": permanently_closed_ids,
            "data_warnings": knowledge_warnings(self.kb),
            "taxonomies": {
                "categories": all_categories,
                "settings": ["indoor", "outdoor", "mixed"],
                "payment_methods": all_payments,
                "primary_facilities": list(PRIMARY_FACILITIES),
                "facilities": PRIMARY_FACILITIES + extra_facilities,
                "visitor_categories": all_visitor_cats,
            },
            "locations": normalized_locations,
            "hub_locations": hub_locations,
            "destinations": destinations,
            "sources": self.sources_by_id,
            "default_request": self.default_portal_request,
        }

    def get_destination_detail(self, dest_id: str) -> dict[str, Any] | None:
        dest = self.destinations_by_id.get(dest_id)
        if not dest:
            return None
        summary = self._build_destination_summary(dest)
        loc_raw = self.locations_by_id.get(dest["location_id"])
        loc = self._normalize_location(loc_raw) if loc_raw else None
        schedules = [self._normalize_schedule(s) for s in self.schedules_by_dest.get(dest_id, [])]
        tariffs = [self._normalize_tariff(t) for t in self.tariffs_by_dest.get(dest_id, [])]

        referenced_source_ids: set[str] = set(summary["source_ids"])
        for src_list in summary["field_sources"].values():
            referenced_source_ids.update(src_list or [])
        if loc:
            referenced_source_ids.update(loc["source_ids"])
        for s in schedules:
            referenced_source_ids.update(s["source_ids"])
        for t in tariffs:
            referenced_source_ids.update(t["source_ids"])

        related_sources = {
            sid: self.sources_by_id[sid]
            for sid in sorted(referenced_source_ids)
            if sid in self.sources_by_id
        }
        return {
            "destination": summary,
            "location": loc,
            "schedules": schedules,
            "tariffs": tariffs,
            "sources": related_sources,
        }

    def get_presets(self) -> list[dict[str, Any]]:
        presets: list[dict[str, Any]] = []
        for item in PRESET_DEFINITIONS:
            full_path = ROOT / item["path"]
            if not full_path.is_file():
                continue
            payload = load_json_object(full_path)
            presets.append(
                {
                    "id": item["id"],
                    "code": item["code"],
                    "title": item["title"],
                    "description": item["description"],
                    "recommended_page": item["recommended_page"],
                    "filter_categories": item.get("filter_categories", []),
                    "filter_mode": item.get("filter_mode", "auto"),
                    "max_candidates": item.get("max_candidates"),
                    "request": payload,
                }
            )
        return presets


@lru_cache(maxsize=1)
def get_store() -> KnowledgeStore:
    return KnowledgeStore()


def _group_failure_summary(failure_summary: dict[str, list[dict[str, Any]]]) -> list[dict[str, Any]]:
    grouped_rows: list[dict[str, Any]] = []
    for rule_id, entries in sorted(failure_summary.items()):
        buckets: dict[tuple[Any, tuple[str, ...]], list[dict[str, Any]]] = {}
        for entry in entries:
            key = (entry.get("reason_code"), tuple(entry.get("references", [])))
            buckets.setdefault(key, []).append(entry)
        for (reason_code, refs), vals in buckets.items():
            routes_unique = sorted({tuple(v["route"]) for v in vals if v.get("route")})
            source_ids = sorted({sid for v in vals for sid in v.get("source_ids", [])})
            msg = {
                "destination_closed": "Destinasi tercatat tutup.",
                "no_fitting_session": "Kunjungan tidak muat dalam sesi operasional.",
            }.get(reason_code) or vals[0].get("message") or "Batasan tidak terpenuhi."
            grouped_rows.append(
                {
                    "rule_id": rule_id,
                    "reason_code": reason_code,
                    "message": msg,
                    "candidate_count": len(routes_unique),
                    "references": list(refs),
                    "source_ids": source_ids,
                    "sample_routes": [list(r) for r in routes_unique[:5]],
                }
            )
    grouped_rows.sort(key=lambda r: (-r["candidate_count"], r["rule_id"], str(r["references"])))
    return grouped_rows


def _group_missing_information(results: list[dict[str, Any]]) -> list[dict[str, Any]]:
    buckets: dict[tuple[str, str, str], set[tuple[str, ...]]] = {}
    for res in results:
        route_key = tuple(res.get("route", [res.get("destination_id", "?")]))
        for item in res.get("missing_information", []):
            key = (
                str(item.get("reference", "-")),
                str(item.get("field", "-")),
                str(item.get("reason", "-")),
            )
            buckets.setdefault(key, set()).add(route_key)
    rows = [
        {
            "reference": ref,
            "field": field,
            "reason": reason,
            "candidate_count": len(routes),
            "sample_routes": [list(r) for r in sorted(routes)[:5]],
        }
        for (ref, field, reason), routes in sorted(buckets.items())
    ]
    rows.sort(key=lambda r: (-r["candidate_count"], r["reference"], r["field"]))
    return rows


def _group_suggestions(suggestions: list[dict[str, Any]]) -> list[dict[str, Any]]:
    buckets: dict[tuple[Any, ...], list[dict[str, Any]]] = {}
    for prop in suggestions:
        key = (
            prop.get("action"),
            prop.get("rule_id"),
            prop.get("value"),
            prop.get("message"),
            prop.get("status"),
        )
        buckets.setdefault(key, []).append(prop)
    rows: list[dict[str, Any]] = []
    for (action, rule_id, value, message, status), entries in buckets.items():
        routes = sorted({tuple(e["route"]) for e in entries if e.get("route")})
        rows.append(
            {
                "action": action,
                "rule_id": rule_id,
                "value": value,
                "message": message,
                "status": status or "usulan_belum_dievaluasi",
                "scope": entries[0].get("scope"),
                "candidate_count": len(routes),
                "sample_routes": [list(r) for r in routes[:5]],
            }
        )
    rows.sort(key=lambda r: (-r["candidate_count"], str(r["rule_id"] or ""), str(r["action"] or "")))
    return rows


def _group_raw_violations(infeasible_results: list[dict[str, Any]]) -> dict[str, list[dict[str, Any]]]:
    groups: dict[str, list[dict[str, Any]]] = {}
    for result in infeasible_results:
        for check in result.get("violations", []):
            groups.setdefault(check["rule_id"], []).append(
                {
                    "route": result["route"],
                    "message": check.get("calculation"),
                    "references": check.get("references", []),
                    "source_ids": check.get("source_ids", []),
                    "reason_code": check.get("reason_code"),
                }
            )
    return groups


_WEEKDAY_ID = ("senin", "selasa", "rabu", "kamis", "jumat", "sabtu", "minggu")
_WEEKDAY_EN = ("monday", "tuesday", "wednesday", "thursday", "friday", "saturday", "sunday")


def _open_windows_on_date(store: KnowledgeStore, dest_id: str, iso_date: str) -> list[tuple[int, int]]:
    """Read verified open visit windows for candidate pruning (mirrors Prolog pilih_jadwal)."""
    schs = store.schedules_by_dest.get(dest_id, [])
    exact = [s for s in schs if s.get("date") == iso_date]
    if exact:
        selected = exact
    else:
        try:
            wd = dt_date.fromisoformat(iso_date).weekday()
            day_names = {_WEEKDAY_ID[wd], _WEEKDAY_EN[wd]}
        except ValueError:
            day_names = set()
        selected = []
        for s in schs:
            if s.get("date") is not None:
                continue
            dow = s.get("day_of_week")
            if dow is not None and str(dow).lower() not in day_names:
                continue
            vf = s.get("valid_from")
            vu = s.get("valid_until")
            if dow is None and vf is None and vu is None:
                continue
            if vf is not None and iso_date < vf:
                continue
            if vu is not None and iso_date > vu:
                continue
            selected.append(s)

    windows: list[tuple[int, int]] = []
    for s in selected:
        if s.get("status") != "open":
            continue
        for w in (s.get("windows") or []):
            o, c = w.get("open_min"), w.get("close_min")
            if isinstance(o, int) and isinstance(c, int):
                windows.append((o, c))
    windows.sort()
    return windows


def _smart_plan_extended(
    store: KnowledgeStore,
    req: dict[str, Any],
    must_include: list[str],
    effective_max: int,
) -> dict[str, Any]:
    """Memory-safe deterministic candidate generator for 3..12 destinations, must-include,
    maximize_schedule, and 6+ (maximize_destinations) modes.
    All feasibility proofs (R01-R09), ranking (R10), and proposals (R12) come 100% from SWI-Prolog."""
    validate_request(req, kb=store.kb)
    max_dest_mode = bool(req.get("maximize_destinations"))
    max_sched_mode = bool(req.get("maximize_schedule"))
    count = max(6, int(req["destination_count"])) if max_dest_mode else int(req["destination_count"])
    req["destination_count"] = count
    known_ids = [d["id"] for d in store.kb["destinations"]]
    known_set = set(known_ids)

    must_clean: list[str] = []
    for did in must_include:
        if did not in known_set:
            raise ValueError(f"Destinasi tambahan '{did}' tidak dikenal dalam basis pengetahuan.")
        if did not in must_clean:
            must_clean.append(did)
    if not max_dest_mode and len(must_clean) > count:
        raise ValueError(
            f"Jumlah destinasi pilihan wajib ({len(must_clean)}) melebihi jumlah destinasi paket ({count})."
        )
    if max_dest_mode and len(must_clean) > 12:
        raise ValueError("Jumlah destinasi pilihan wajib maksimal 12.")

    # Pre-check single destinations via Prolog to skip proven-infeasible places cleanly
    precheck = filter_destinations(store.kb, req, mode="visit")
    rejected_ids = {row["destination_id"] for row in precheck["infeasible"]}
    matched_ids = [row["destination_id"] for row in precheck["matched"]]
    conditional_ids = [row["destination_id"] for row in precheck["conditional"]]
    uncertain_ids = [row["destination_id"] for row in precheck["uncertain"]]

    dur_map = {
        item["destination_id"]: item["duration_min"]
        for item in req.get("visit_durations", [])
        if isinstance(item.get("duration_min"), int)
    }
    pref_cats = set(req.get("preferred_categories") or [])
    req_cats = set(req.get("required_categories") or [])

    def dest_sort_key(did: str) -> tuple[int, int, int, int, str]:
        d = store.destinations_by_id[did]
        cats = set(d.get("categories") or [])
        tier = 0 if did in matched_ids else (1 if did in conditional_ids else 2)
        req_hit = -len(cats & req_cats)
        pref_hit = -len(cats & pref_cats)
        dur = dur_map.get(did, 999)
        dur_key = -dur if (max_sched_mode and not max_dest_mode) else dur
        return (tier, req_hit, pref_hit, dur_key, did)

    must_set = set(must_clean)
    pool = [did for did in (matched_ids + conditional_ids + uncertain_ids) if did not in must_set]
    pool.sort(key=dest_sort_key)

    # If pool is too small (e.g., strict filter rejected almost everything), include rejected so Prolog explains why
    if len(must_clean) + len(pool) < count:
        extras = [did for did in known_ids if did not in must_set and did not in pool]
        pool.extend(extras)
        prefiltered: list[str] = []
    else:
        prefiltered = sorted(rejected_ids - must_set)

    need_extra = max(0, count - len(must_clean))
    total_space = (
        perm(len(known_ids) - len(must_clean), need_extra) * perm(count, len(must_clean))
        if len(known_ids) >= count
        else 0
    )

    routes: list[list[str]] = []
    seen_routes: set[tuple[str, ...]] = set()
    mode = req.get("mode", "mobil")
    start_loc = req["start_location_id"]
    end_loc = req["end_location_id"]
    dep_min = int(req["departure_min"])
    dead_min = int(req["deadline_min"])
    iso_date = str(req["date"])
    max_inter = req.get("max_interdestination_travel_min")
    avail_min = max(0, dead_min - dep_min)
    hop_cap = max_inter if isinstance(max_inter, int) else 22

    windows_cache: dict[str, list[tuple[int, int]]] = {
        did: _open_windows_on_date(store, did, iso_date)
        for did in known_ids
    }

    def loc_of(did: str) -> str:
        return store.destinations_by_id[did]["location_id"]

    def leg_min(loc_a: str, loc_b: str) -> int:
        if loc_a == loc_b:
            return 0
        return store.travel_lookup.get((loc_a, loc_b, mode), 999)

    def dest_hop(d1: str, d2: str) -> int:
        return leg_min(loc_of(d1), loc_of(d2))

    def earliest_fit(did: str, arrival: int) -> int | None:
        dur = dur_map.get(did)
        if dur is None:
            return None
        best_end: int | None = None
        for o, c in windows_cache.get(did, []):
            s = max(arrival, o)
            e = s + dur
            if e <= c:
                if best_end is None or e < best_end:
                    best_end = e
        return best_end

    def simulate_route_finish(chain: tuple[str, ...] | list[str]) -> int | None:
        curr_loc = start_loc
        curr_time = dep_min
        for idx, did in enumerate(chain):
            hop = leg_min(curr_loc, loc_of(did))
            if hop >= 999:
                return None
            if idx > 0 and isinstance(max_inter, int) and hop > max_inter:
                return None
            arr = curr_time + hop
            end_t = earliest_fit(did, arr)
            if end_t is None or end_t > dead_min:
                return None
            curr_time = end_t
            curr_loc = loc_of(did)
        back = leg_min(curr_loc, end_loc)
        if back >= 999:
            return None
        fin = curr_time + back
        return fin if fin <= dead_min else None

    def order_best_routes(combo: tuple[str, ...], limit_here: int = 2) -> list[tuple[str, ...]]:
        """Order a set of destinations cleanly by OSRM travel time & schedule fit."""
        items = list(combo)
        scored: list[tuple[int, int, int, tuple[str, ...]]] = []
        if len(items) <= 4:
            for p in permutations(items):
                inter_fail = 0
                total_t = leg_min(start_loc, loc_of(p[0]))
                for i in range(len(p) - 1):
                    hop = dest_hop(p[i], p[i + 1])
                    total_t += hop
                    if isinstance(max_inter, int) and hop > max_inter:
                        inter_fail += 1
                total_t += leg_min(loc_of(p[-1]), end_loc)
                sim_fin = simulate_route_finish(p)
                if max_sched_mode:
                    # Prefer feasible routes finishing closest to deadline_min
                    sched_key = -(sim_fin) if sim_fin is not None else 99999
                else:
                    sched_key = sim_fin if sim_fin is not None else 99999
                scored.append((inter_fail, sched_key, total_t, p))
        else:
            for first in items:
                rem = [x for x in items if x != first]
                chain = [first]
                inter_fail = 0
                total_t = leg_min(start_loc, loc_of(first))
                while rem:
                    curr = chain[-1]
                    nxt = min(rem, key=lambda x: (dest_hop(curr, x), dur_map.get(x, 60)))
                    hop = dest_hop(curr, nxt)
                    total_t += hop
                    if isinstance(max_inter, int) and hop > max_inter:
                        inter_fail += 1
                    chain.append(nxt)
                    rem.remove(nxt)
                total_t += leg_min(loc_of(chain[-1]), end_loc)
                p = tuple(chain)
                sim_fin = simulate_route_finish(p)
                sched_key = (-(sim_fin) if sim_fin is not None else 99999) if max_sched_mode else (sim_fin if sim_fin is not None else 99999)
                scored.append((inter_fail, sched_key, total_t, p))
        scored.sort(key=lambda x: (x[0], x[1], x[2], x[3]))
        out: list[tuple[str, ...]] = []
        seen_local: set[tuple[str, ...]] = set()
        for _, _, _, p in scored:
            if p not in seen_local:
                seen_local.add(p)
                out.append(p)
                if len(out) >= limit_here:
                    break
        return out

    req_list = list(req_cats)

    def combo_covers_req(combo: tuple[str, ...] | list[str]) -> bool:
        if not req_list:
            return True
        union_cats = {
            c
            for did in combo
            for c in (store.destinations_by_id[did].get("categories") or [])
        }
        return all(rc in union_cats for rc in req_list)

    # =========================================================================
    # MODE 6+ (maximize_destinations): Grow longest time-valid chains (6..12)
    # =========================================================================
    if max_dest_mode:
        # Build rich active pool favoring short-duration & preferred destinations so we maximize stop count!
        short_pool = sorted(
            pool,
            key=lambda x: (
                0 if x in matched_ids else (1 if x in conditional_ids else 2),
                dur_map.get(x, 999),
                -len(set(store.destinations_by_id[x].get("categories") or []) & pref_cats),
                x,
            ),
        )
        candidate_pool = short_pool[: min(len(short_pool), 48)]
        for rcat in req_list:
            cat_reps = [did for did in short_pool if rcat in (store.destinations_by_id[did].get("categories") or [])]
            for rep in cat_reps[:8]:
                if rep not in candidate_pool:
                    candidate_pool.append(rep)

        max_len_cap = 12
        grown_routes: list[tuple[int, int, int, tuple[str, ...]]] = []
        seen_grown: set[tuple[str, ...]] = set()
        seeds = candidate_pool[: min(len(candidate_pool), 32)]

        for seed in seeds:
            # Start chain with any user-selected must_clean destinations (ordered fast) + seed
            base = list(must_clean)
            if seed not in base:
                base.append(seed)
            for variant in range(5):
                # Order base cleanly first
                chain = list(order_best_routes(tuple(base), limit_here=1)[0]) if len(base) > 1 else list(base)
                # Compute current state along base
                curr_loc = start_loc
                curr_time = dep_min
                base_ok = True
                for idx, did in enumerate(chain):
                    hop = leg_min(curr_loc, loc_of(did))
                    if hop >= 999 or (idx > 0 and isinstance(max_inter, int) and hop > max_inter):
                        base_ok = False
                        break
                    end_t = earliest_fit(did, curr_time + hop)
                    if end_t is None or end_t > dead_min:
                        base_ok = False
                        break
                    curr_time = end_t
                    curr_loc = loc_of(did)
                if not base_ok:
                    continue

                used = set(chain)
                while len(chain) < max_len_cap:
                    covered_cats = {
                        c
                        for did in chain
                        for c in (store.destinations_by_id[did].get("categories") or [])
                    }
                    missing_req = [rc for rc in req_list if rc not in covered_cats]
                    opts: list[tuple[int, int, int, int, str, int]] = []
                    for cand in candidate_pool:
                        if cand in used:
                            continue
                        hop = leg_min(curr_loc, loc_of(cand))
                        if hop >= 999 or (isinstance(max_inter, int) and hop > max_inter):
                            continue
                        end_t = earliest_fit(cand, curr_time + hop)
                        if end_t is None:
                            continue
                        back = leg_min(loc_of(cand), end_loc)
                        if back >= 999 or end_t + back > dead_min:
                            continue
                        cand_cats = set(store.destinations_by_id[cand].get("categories") or [])
                        req_gain = -sum(1 for rc in missing_req if rc in cand_cats)
                        pref_gain = -len(cand_cats & pref_cats)
                        # Earliest finish leaves maximum room for MORE stops!
                        opts.append((req_gain, end_t, hop, pref_gain, cand, end_t))
                    if not opts:
                        break
                    opts.sort()
                    pick_idx = min(variant, len(opts) - 1) if len(chain) <= len(base) + 1 else 0
                    _, _, _, _, chosen, chosen_end = opts[pick_idx]
                    chain.append(chosen)
                    used.add(chosen)
                    curr_time = chosen_end
                    curr_loc = loc_of(chosen)

                    if len(chain) >= count and combo_covers_req(chain):
                        tup = tuple(chain)
                        if tup not in seen_grown:
                            seen_grown.add(tup)
                            fin = curr_time + leg_min(curr_loc, end_loc)
                            pref_hit = len({
                                c for d in chain for c in (store.destinations_by_id[d].get("categories") or [])
                            } & pref_cats)
                            grown_routes.append((-len(chain), -pref_hit, -fin if max_sched_mode else fin, tup))

        grown_routes.sort()
        for _, _, _, tup in grown_routes:
            if tup not in seen_routes:
                seen_routes.add(tup)
                routes.append(list(tup))
                if len(routes) >= effective_max:
                    break

        # Fallback if window is too tight for 6 stops: send compact 6-stop chains so Prolog emits R06/R12 advice!
        if not routes:
            for seed in candidate_pool[:16]:
                chain = list(must_clean)
                if seed not in chain:
                    chain.append(seed)
                used = set(chain)
                while len(chain) < count:
                    anchor = chain[-1]
                    rem = [c for c in candidate_pool if c not in used]
                    if not rem:
                        break
                    nxt = min(rem, key=lambda x: (dest_hop(anchor, x), dur_map.get(x, 60)))
                    chain.append(nxt)
                    used.add(nxt)
                if len(chain) == count:
                    tup = tuple(chain)
                    if tup not in seen_routes:
                        seen_routes.add(tup)
                        routes.append(list(tup))
                        if len(routes) >= min(40, effective_max):
                            break
        search_complete = False
    elif need_extra == 0:
        # User picked ALL destinations in the package; prioritize best travel orderings first
        for p in order_best_routes(tuple(must_clean), limit_here=effective_max):
            if p not in seen_routes:
                seen_routes.add(p)
                routes.append(list(p))
        for p in permutations(must_clean):
            if len(routes) >= effective_max:
                break
            if p not in seen_routes:
                seen_routes.add(p)
                routes.append(list(p))
        search_complete = len(routes) == perm(count, count) and not prefiltered
    else:
        # Standard 3..6 mode (with optional maximize_schedule awareness!)
        candidate_pool: list[str] = []
        for did in pool[: min(len(pool), 32)]:
            if did not in candidate_pool:
                candidate_pool.append(did)
        # Include shortest-duration destinations (for tight schedules) AND longest-duration (for maximize_schedule)
        for did in sorted(pool, key=lambda x: (0 if x in matched_ids else 1, dur_map.get(x, 999), x))[:20]:
            if did not in candidate_pool:
                candidate_pool.append(did)
        if max_sched_mode:
            for did in sorted(pool, key=lambda x: (0 if x in matched_ids else 1, -dur_map.get(x, 0), x))[:24]:
                if did not in candidate_pool:
                    candidate_pool.append(did)
        for rcat in req_list:
            cat_reps = [did for did in pool if rcat in (store.destinations_by_id[did].get("categories") or [])]
            for rep in cat_reps[:8]:
                if rep not in candidate_pool:
                    candidate_pool.append(rep)

        seen_sets: set[frozenset[str]] = set()
        coherent_combos: list[tuple[str, ...]] = []
        seeds = candidate_pool[: min(len(candidate_pool), 36)]

        for seed in seeds:
            if len(coherent_combos) >= effective_max:
                break
            base = list(must_clean)
            if seed not in base:
                base.append(seed)
            for variant in range(4):
                chain = list(base)
                used = set(chain)
                total_dur = sum(dur_map.get(x, 60) for x in chain)
                while len(chain) < count:
                    anchor = chain[-1]
                    covered_cats = {
                        c
                        for did in chain
                        for c in (store.destinations_by_id[did].get("categories") or [])
                    }
                    missing_req = [rc for rc in req_list if rc not in covered_cats]
                    rem_slots = count - len(chain)

                    opts = []
                    for cand in candidate_pool:
                        if cand in used:
                            continue
                        hop = dest_hop(anchor, cand)
                        cdur = dur_map.get(cand, 60)
                        cand_cats = set(store.destinations_by_id[cand].get("categories") or [])
                        req_gain = -sum(1 for rc in missing_req if rc in cand_cats)
                        hop_pen = 0 if hop <= hop_cap else 1
                        est_total = total_dur + cdur + (rem_slots - 1) * 30 + count * 8
                        dur_pen = 0 if est_total <= avail_min else 1
                        pref_gain = -len(cand_cats & pref_cats)
                        if max_sched_mode:
                            # Prefer longer durations that still fit within avail_min!
                            fit_score = -cdur if est_total <= avail_min else (est_total - avail_min)
                        else:
                            fit_score = hop + cdur // 3
                        opts.append((req_gain if len(missing_req) >= rem_slots else 0, hop_pen, dur_pen, req_gain, pref_gain, fit_score, cand))
                    if not opts:
                        break
                    opts.sort()
                    pick_idx = min(variant, len(opts) - 1) if len(chain) == len(base) else 0
                    chosen = opts[pick_idx][-1]
                    chain.append(chosen)
                    used.add(chosen)
                    total_dur += dur_map.get(chosen, 60)

                if len(chain) == count:
                    fset = frozenset(chain)
                    tup = tuple(chain)
                    if fset not in seen_sets and combo_covers_req(tup):
                        seen_sets.add(fset)
                        coherent_combos.append(tup)

        fallback_combos: list[tuple[str, ...]] = []
        if len(coherent_combos) < effective_max:
            for extra_combo in combinations(candidate_pool[:24], need_extra):
                full_set = tuple(must_clean) + extra_combo
                fset = frozenset(full_set)
                if fset in seen_sets:
                    continue
                if combo_covers_req(full_set):
                    seen_sets.add(fset)
                    coherent_combos.append(full_set)
                elif len(fallback_combos) < 60:
                    fallback_combos.append(full_set)
                if len(coherent_combos) >= max(effective_max, 240):
                    break

        chosen_combos = coherent_combos if coherent_combos else fallback_combos
        # When maximize_schedule is active, prioritize combos whose simulated finish is closest to deadline_min
        if max_sched_mode and chosen_combos:
            scored_combos = []
            for combo in chosen_combos:
                best_orders = order_best_routes(combo, limit_here=1)
                fin = simulate_route_finish(best_orders[0]) if best_orders else None
                scored_combos.append((0 if fin is not None else 1, -(fin or 0), combo))
            scored_combos.sort(key=lambda x: (x[0], x[1], x[2]))
            chosen_combos = [c for _, _, c in scored_combos]

        per_combo = max(1, min(3, effective_max // max(1, len(chosen_combos))))
        for combo in chosen_combos:
            for p in order_best_routes(combo, limit_here=per_combo):
                if p not in seen_routes:
                    seen_routes.add(p)
                    routes.append(list(p))
                    if len(routes) >= effective_max:
                        break
            if len(routes) >= effective_max:
                break
        if len(routes) < effective_max:
            for combo in chosen_combos:
                for p in order_best_routes(combo, limit_here=6):
                    if p not in seen_routes:
                        seen_routes.add(p)
                        routes.append(list(p))
                        if len(routes) >= effective_max:
                            break
                if len(routes) >= effective_max:
                    break
        search_complete = (len(routes) >= total_space) and not prefiltered

    result = evaluate_candidates(store.kb, req, routes, search_complete=search_complete)
    status = result["status"]
    if status == "ditemukan_paket_layak":
        status = "layak_ditemukan" if search_complete else "layak_ditemukan_pencarian_belum_lengkap"
    elif status == "layak_bersyarat":
        status = "layak_bersyarat" if search_complete else "layak_bersyarat_pencarian_belum_lengkap"

    conditional = result.get("conditional_feasible", [])
    infeasible = result.get("infeasible", [])
    failure_raw = _group_raw_violations(infeasible)
    conflict = None
    if not (result["ranked_feasible"] or result["unranked_feasible"] or conditional):
        conflict = {"violated_rules": failure_raw, "proposals": result["suggestions"]}

    strategy = (
        "maximize_destinations+prefilter"
        if max_dest_mode
        else ("must_include+prefilter" if must_clean else "prefilter+smart_spread")
    )

    return {
        "schema_version": "0.1",
        "request_id": req["request_id"],
        "request": req,
        "dataset_kind": store.kb.get("metadata", {}).get("dataset_kind"),
        "total_candidates": total_space,
        "evaluated_count": result["evaluated_count"],
        "search_complete": search_complete,
        "search_status": status,
        "selection_strategy": strategy,
        "prefiltered_destinations": prefiltered,
        "ranking_complete": result["ranking_complete"],
        "ranked_feasible": result["ranked_feasible"],
        "unranked_feasible": result["unranked_feasible"],
        "conditional_feasible": conditional,
        "conditional_ranking_complete": result.get("conditional_ranking_complete"),
        "conditional_ranking_explanations": result.get("conditional_ranking_explanations", []),
        "uncertain": result["uncertain"],
        "infeasible": infeasible,
        "conflict_summary": conflict,
        "failure_summary": failure_raw,
        "ranking_explanations": result["ranking_explanations"],
        "suggestions": result["suggestions"],
        "data_warnings": knowledge_warnings(store.kb),
        "request_warnings": request_warnings(req, store.kb),
    }


def run_plan(
    request_payload: dict[str, Any],
    *,
    must_include_destinations: list[str] | None = None,
    max_candidates: int | None = None,
    limits: dict[str, int] | None = None,
) -> dict[str, Any]:
    store = get_store()
    req = deepcopy(request_payload)
    must_inc = list(must_include_destinations or [])
    dest_count = req.get("destination_count", 2)
    max_dest_mode = bool(req.get("maximize_destinations"))

    if dest_count == 2 and not must_inc and not max_dest_mode:
        report = plan_packages(store.kb, req, max_candidates=max_candidates)
    else:
        effective_max = max_candidates if max_candidates is not None else 200
        report = _smart_plan_extended(store, req, must_inc, effective_max)

    lim = limits or {
        "ranked_feasible": 60,
        "unranked_feasible": 60,
        "conditional_feasible": 60,
        "uncertain": 60,
        "infeasible": 60,
    }

    ranked = report.get("ranked_feasible", [])
    unranked = report.get("unranked_feasible", [])
    conditional = report.get("conditional_feasible", [])
    uncertain = report.get("uncertain", [])
    infeasible = report.get("infeasible", [])

    failure_grouped = _group_failure_summary(report.get("failure_summary") or {})
    missing_uncertain = _group_missing_information(uncertain)
    missing_conditional = _group_missing_information(conditional)
    missing_infeasible = _group_missing_information(infeasible)

    raw_proposals = (report.get("conflict_summary") or {}).get("proposals") or report.get("suggestions") or []
    suggestions_grouped = _group_suggestions(raw_proposals)

    compact_conflict = None
    if report.get("conflict_summary") is not None:
        compact_conflict = {
            "violated_rules_grouped": _group_failure_summary(
                report["conflict_summary"].get("violated_rules") or {}
            ),
            "proposals_grouped": suggestions_grouped,
            "proposals": raw_proposals[:50],
        }

    return {
        "schema_version": report["schema_version"],
        "request_id": report["request_id"],
        "dataset_kind": report["dataset_kind"],
        "request": report["request"],
        "must_include_destinations": must_inc,
        "total_candidates": report["total_candidates"],
        "evaluated_count": report["evaluated_count"],
        "search_complete": report["search_complete"],
        "search_status": report["search_status"],
        "selection_strategy": report["selection_strategy"],
        "prefiltered_destinations": report["prefiltered_destinations"],
        "ranking_complete": report["ranking_complete"],
        "conditional_ranking_complete": report.get("conditional_ranking_complete"),
        "counts": {
            "ranked_feasible": len(ranked),
            "unranked_feasible": len(unranked),
            "conditional_feasible": len(conditional),
            "uncertain": len(uncertain),
            "infeasible": len(infeasible),
        },
        "ranked_feasible": ranked[: lim["ranked_feasible"]],
        "unranked_feasible": unranked[: lim["unranked_feasible"]],
        "conditional_feasible": conditional[: lim["conditional_feasible"]],
        "uncertain": uncertain[: lim["uncertain"]],
        "infeasible": infeasible[: lim["infeasible"]],
        "ranking_explanations": report.get("ranking_explanations", [])[: lim["ranked_feasible"]],
        "conditional_ranking_explanations": report.get("conditional_ranking_explanations", [])[
            : lim["conditional_feasible"]
        ],
        "failure_summary_grouped": failure_grouped,
        "missing_information_summary": {
            "uncertain": missing_uncertain,
            "conditional": missing_conditional,
            "infeasible": missing_infeasible,
        },
        "conflict_summary": compact_conflict,
        "suggestions_grouped": suggestions_grouped,
        "suggestions": raw_proposals[:50],
        "data_warnings": report.get("data_warnings", []),
        "request_warnings": report.get("request_warnings", []),
    }


def run_filter_destinations(
    request_payload: dict[str, Any],
    *,
    categories: list[str] | None = None,
    mode: str = "auto",
) -> dict[str, Any]:
    store = get_store()
    req = deepcopy(request_payload)
    report = filter_destinations(store.kb, req, categories=categories or [], mode=mode)
    report["counts"] = {
        "matched": len(report.get("matched", [])),
        "conditional": len(report.get("conditional", [])),
        "uncertain": len(report.get("uncertain", [])),
        "infeasible": len(report.get("infeasible", [])),
    }
    return report


def run_evaluate_route(request_payload: dict[str, Any], route: list[str]) -> dict[str, Any]:
    store = get_store()
    req = deepcopy(request_payload)
    result = evaluate_candidate(store.kb, req, route)
    return {
        "schema_version": "0.1",
        "dataset_kind": store.kb.get("metadata", {}).get("dataset_kind"),
        "request": req,
        "result": result,
        "data_warnings": knowledge_warnings(store.kb),
        "request_warnings": request_warnings(req, store.kb),
    }


def run_admin_cq_suite() -> dict[str, Any]:
    """Run all real-data CQ presets for the Admin System Testing Console."""
    store = get_store()
    presets = store.get_presets()
    rows: list[dict[str, Any]] = []
    for preset in presets:
        t0 = time.perf_counter()
        if preset["recommended_page"] == "explore":
            res = run_filter_destinations(
                preset["request"],
                categories=preset.get("filter_categories", []),
                mode=preset.get("filter_mode", "schedule"),
            )
            elapsed_ms = int((time.perf_counter() - t0) * 1000)
            rows.append(
                {
                    "id": preset["id"],
                    "code": preset["code"],
                    "title": preset["title"],
                    "kind": "filter_destinations",
                    "mode": preset.get("filter_mode", "schedule"),
                    "status": "ok",
                    "counts": res["counts"],
                    "evaluated_count": sum(res["counts"].values()),
                    "total_candidates": sum(res["counts"].values()),
                    "search_complete": True,
                    "top_sample": [r["destination_id"] for r in res["matched"][:3]],
                    "warnings_count": len(res.get("request_warnings", [])),
                    "duration_ms": elapsed_ms,
                }
            )
        else:
            res = run_plan(
                preset["request"],
                max_candidates=preset.get("max_candidates"),
                limits={
                    "ranked_feasible": 5,
                    "unranked_feasible": 5,
                    "conditional_feasible": 5,
                    "uncertain": 5,
                    "infeasible": 5,
                },
            )
            elapsed_ms = int((time.perf_counter() - t0) * 1000)
            top_route = res["ranked_feasible"][0]["route"] if res["ranked_feasible"] else []
            rows.append(
                {
                    "id": preset["id"],
                    "code": preset["code"],
                    "title": preset["title"],
                    "kind": "plan_packages",
                    "mode": f"{preset['request']['destination_count']}_destinasi",
                    "status": res["search_status"],
                    "counts": res["counts"],
                    "evaluated_count": res["evaluated_count"],
                    "total_candidates": res["total_candidates"],
                    "search_complete": res["search_complete"],
                    "top_sample": top_route,
                    "warnings_count": len(res.get("request_warnings", [])),
                    "duration_ms": elapsed_ms,
                }
            )
    return {"results": rows}


def get_health_status() -> dict[str, Any]:
    store = get_store()
    swipl = find_swipl_executable()
    return {
        "status": "ok" if swipl else "degraded",
        "swipl_available": bool(swipl),
        "dataset_kind": store.kb.get("metadata", {}).get("dataset_kind"),
        "counts": store.metadata_payload["counts"],
    }
