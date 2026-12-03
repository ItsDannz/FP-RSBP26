"""Membaca dan memvalidasi format pertukaran JSON KB, permintaan, dan matriks perjalanan.

Pemilik fakta dan model: Faqih; diintegrasikan oleh Azhar sesuai kontrak-modul.md.
Membedakan struktur data tidak sah (ValueError) dari ketidaklengkapan pengetahuan domain (null/unknown).
"""

from datetime import date as dt_date
import json
import math
from pathlib import Path


COLLECTIONS = (
    "sources",
    "locations",
    "destinations",
    "schedules",
    "tariffs",
    "travel_times",
)

VALID_SOURCE_KINDS = {"resmi", "komunitas", "estimasi", "asumsi", "simulasi"}
VALID_SETTINGS = {"indoor", "outdoor", "mixed", None}
VALID_SCHEDULE_STATUSES = {"open", "closed", None}
VALID_TRAVEL_STATUSES = {"estimated", "unreachable", "unknown"}
VALID_DAYS_OF_WEEK = {
    "monday",
    "tuesday",
    "wednesday",
    "thursday",
    "friday",
    "saturday",
    "sunday",
    "senin",
    "selasa",
    "rabu",
    "kamis",
    "jumat",
    "sabtu",
    "minggu",
    None,
}


def _is_int(value):
    """Periksa apakah value adalah integer murni (bukan boolean)."""
    return isinstance(value, int) and not isinstance(value, bool)


def _is_number(value):
    """Periksa apakah value adalah int atau float (bukan boolean)."""
    return isinstance(value, (int, float)) and not isinstance(value, bool) and math.isfinite(value)


def _validate_iso_date(value, field_name):
    if not isinstance(value, str):
        raise ValueError(f"{field_name} harus berupa string tanggal YYYY-MM-DD.")
    try:
        dt_date.fromisoformat(value)
    except ValueError as exc:
        raise ValueError(f"{field_name} bukan tanggal YYYY-MM-DD yang sah: {value!r}.") from exc
    if dt_date.fromisoformat(value).isoformat() != value:
        raise ValueError(f"{field_name} harus memakai bentuk YYYY-MM-DD.")


def _validate_period(row, collection):
    for key in ("date", "valid_from", "valid_until"):
        if row.get(key) is not None:
            _validate_iso_date(row[key], f"{collection}[{row['id']}].{key}")
    start, end = row.get("valid_from"), row.get("valid_until")
    if start and end and start > end:
        raise ValueError(f"Masa berlaku {row['id']} terbalik.")
    day = row.get("day_of_week")
    if day is not None and not ((_is_int(day) and 1 <= day <= 7) or
            (isinstance(day, str) and day.lower() in VALID_DAYS_OF_WEEK)):
        raise ValueError(f"Hari pada {row['id']} tidak sah.")


def _validate_minute_of_day(value, field_name):
    if not _is_int(value) or not (0 <= value <= 1439):
        raise ValueError(f"{field_name} harus berupa integer menit antara 0 dan 1439.")


def load_json_object(path):
    """Muat berkas JSON UTF-8 dan pastikan akarnya berupa objek (dict)."""
    with Path(path).open(encoding="utf-8") as stream:
        value = json.load(stream)
    if not isinstance(value, dict):
        raise ValueError("Akar JSON harus berupa objek.")
    return value


def _validate_source_references(row, collection_name, known_source_ids):
    source_ids = row.get("source_ids")
    if source_ids is not None:
        if not isinstance(source_ids, list) or not all(isinstance(s, str) for s in source_ids):
            raise ValueError(f"source_ids pada {collection_name} ({row['id']}) harus berupa daftar ID string.")
        for source_id in source_ids:
            if source_id not in known_source_ids:
                raise ValueError(
                    f"Referensi source_id {source_id!r} pada {collection_name} ({row['id']}) tidak ditemukan di sources."
                )
    field_sources = row.get("field_sources")
    if field_sources is not None:
        if not isinstance(field_sources, dict):
            raise ValueError(f"field_sources pada {collection_name} ({row['id']}) harus berupa objek.")
        for attr, src_list in field_sources.items():
            if not isinstance(attr, str) or not isinstance(src_list, list):
                raise ValueError(
                    f"Entri field_sources pada {collection_name} ({row['id']}) harus memetakan nama atribut ke daftar ID sumber."
                )
            for source_id in src_list:
                if not isinstance(source_id, str) or source_id not in known_source_ids:
                    raise ValueError(
                        f"Referensi field_sources {source_id!r} pada {collection_name} ({row['id']}.{attr}) tidak ditemukan di sources."
                    )


def validate_knowledge(kb):
    """Validasi skema, konsistensi referensi ID, tipe data, dan rentang waktu KB."""
    if not isinstance(kb, dict):
        raise ValueError("KB harus berupa objek.")
    if kb.get("schema_version") != "0.1":
        raise ValueError("schema_version yang didukung starter adalah 0.1.")

    id_sets = {}
    for name in COLLECTIONS:
        rows = kb.get(name)
        if not isinstance(rows, list):
            raise ValueError(f"{name} harus berupa daftar.")
        ids = []
        for row in rows:
            if not isinstance(row, dict) or not isinstance(row.get("id"), str) or not row["id"].strip():
                raise ValueError(f"Setiap rekaman {name} harus memiliki ID string yang tidak kosong.")
            ids.append(row["id"])
        if len(ids) != len(set(ids)):
            raise ValueError(f"ID ganda ditemukan pada {name}.")
        id_sets[name] = set(ids)
    all_ids = [row["id"] for name in COLLECTIONS for row in kb[name]]
    if len(all_ids) != len(set(all_ids)):
        raise ValueError("ID harus unik antarkoleksi agar sumber dapat ditelusuri.")

    known_sources = id_sets["sources"]
    known_locations = id_sets["locations"]
    known_destinations = id_sets["destinations"]

    for src in kb["sources"]:
        kind = src.get("kind")
        if kind is not None and kind not in VALID_SOURCE_KINDS:
            raise ValueError(f"Sumber {src['id']} memiliki kind tidak sah: {kind!r}.")

    for loc in kb["locations"]:
        if not isinstance(loc.get("name"), str) or not loc["name"].strip():
            raise ValueError(f"Lokasi {loc['id']} harus memiliki name berupa string.")
        lat = loc.get("latitude")
        lon = loc.get("longitude")
        if lat is not None and (not _is_number(lat) or not (-90.0 <= float(lat) <= 90.0)):
            raise ValueError(f"Lokasi {loc['id']} memiliki latitude tidak sah: {lat!r}.")
        if lon is not None and (not _is_number(lon) or not (-180.0 <= float(lon) <= 180.0)):
            raise ValueError(f"Lokasi {loc['id']} memiliki longitude tidak sah: {lon!r}.")
        _validate_source_references(loc, "locations", known_sources)

    for dest in kb["destinations"]:
        if not isinstance(dest.get("name"), str) or not dest["name"].strip():
            raise ValueError(f"Destinasi {dest['id']} harus memiliki name berupa string.")
        loc_id = dest.get("location_id")
        if not isinstance(loc_id, str) or loc_id not in known_locations:
            raise ValueError(
                f"Destinasi {dest['id']} merujuk location_id yang tidak dikenal: {loc_id!r}."
            )
        categories = dest.get("categories", [])
        if not isinstance(categories, list) or not all(isinstance(c, str) for c in categories):
            raise ValueError(f"categories pada destinasi {dest['id']} harus berupa daftar string.")
        setting = dest.get("setting")
        if setting not in VALID_SETTINGS:
            raise ValueError(f"setting pada destinasi {dest['id']} tidak sah: {setting!r}.")
        facilities = dest.get("facilities", {})
        if not isinstance(facilities, dict):
            raise ValueError(f"facilities pada destinasi {dest['id']} harus berupa objek.")
        for fac_name, fac_state in facilities.items():
            if not isinstance(fac_name, str) or (fac_state is not None and not isinstance(fac_state, bool)):
                raise ValueError(
                    f"Fasilitas {fac_name!r} pada destinasi {dest['id']} harus bernilai true, false, atau null."
                )
        payment_methods = dest.get("payment_methods", [])
        if not isinstance(payment_methods, list) or not all(isinstance(m, str) for m in payment_methods):
            raise ValueError(f"payment_methods pada destinasi {dest['id']} harus berupa daftar string.")
        pm_complete = dest.get("payment_methods_complete")
        if pm_complete is not None and not isinstance(pm_complete, bool):
            raise ValueError(
                f"payment_methods_complete pada destinasi {dest['id']} harus berupa boolean atau null."
            )
        _validate_source_references(dest, "destinations", known_sources)

    for sch in kb["schedules"]:
        _validate_period(sch, "schedules")
        dest_id = sch.get("destination_id")
        if not isinstance(dest_id, str) or dest_id not in known_destinations:
            raise ValueError(
                f"Jadwal {sch['id']} merujuk destination_id yang tidak dikenal: {dest_id!r}."
            )
        for date_field in ("date", "valid_from", "valid_until"):
            val = sch.get(date_field)
            if val is not None:
                _validate_iso_date(val, f"schedules[{sch['id']}].{date_field}")
        if sch.get("valid_from") and sch.get("valid_until"):
            if sch["valid_from"] > sch["valid_until"]:
                raise ValueError(f"Jadwal {sch['id']} memiliki valid_from setelah valid_until.")
        status = sch.get("status")
        if status not in VALID_SCHEDULE_STATUSES:
            raise ValueError(f"Jadwal {sch['id']} memiliki status tidak sah: {status!r}.")
        complete = sch.get("complete")
        if complete is not None and not isinstance(complete, bool):
            raise ValueError(f"complete pada jadwal {sch['id']} harus berupa boolean atau null.")
        windows = sch.get("windows", [])
        if not isinstance(windows, list):
            raise ValueError(f"windows pada jadwal {sch['id']} harus berupa daftar.")
        if status == "closed" and windows:
            raise ValueError(f"Jadwal tutup {sch['id']} tidak boleh memiliki sesi buka.")
        for idx, win in enumerate(windows):
            if not isinstance(win, dict):
                raise ValueError(f"Sesi ke-{idx} pada jadwal {sch['id']} harus berupa objek.")
            open_min = win.get("open_min")
            close_min = win.get("close_min")
            _validate_minute_of_day(open_min, f"schedules[{sch['id']}].windows[{idx}].open_min")
            _validate_minute_of_day(close_min, f"schedules[{sch['id']}].windows[{idx}].close_min")
            if close_min <= open_min:
                raise ValueError(
                    f"Sesi ke-{idx} pada jadwal {sch['id']} memiliki close_min ({close_min}) < open_min ({open_min})."
                )
        _validate_source_references(sch, "schedules", known_sources)

    for tar in kb["tariffs"]:
        _validate_period(tar, "tariffs")
        dest_id = tar.get("destination_id")
        if not isinstance(dest_id, str) or dest_id not in known_destinations:
            raise ValueError(
                f"Tarif {tar['id']} merujuk destination_id yang tidak dikenal: {dest_id!r}."
            )
        if not isinstance(tar.get("visitor_category"), str) or not tar["visitor_category"].strip():
            raise ValueError(f"Tarif {tar['id']} harus memiliki visitor_category berupa string.")
        for date_field in ("date", "valid_from", "valid_until"):
            val = tar.get(date_field)
            if val is not None:
                _validate_iso_date(val, f"tariffs[{tar['id']}].{date_field}")
        amount = tar.get("amount_rp")
        if amount is not None and (not _is_int(amount) or amount < 0):
            raise ValueError(
                f"Tarif {tar['id']} memiliki amount_rp tidak sah: {amount!r} (harus integer >= 0 atau null)."
            )
        conditions = tar.get("conditions", [])
        if not isinstance(conditions, list) or not all(isinstance(c, str) and c.strip() for c in conditions):
            raise ValueError(f"conditions pada tarif {tar['id']} harus berupa daftar string tidak kosong.")
        notes = tar.get("registration_notes", [])
        if not isinstance(notes, list) or not all(isinstance(n, str) and n.strip() for n in notes):
            raise ValueError(f"registration_notes pada tarif {tar['id']} harus berupa daftar teks tidak kosong.")
        _validate_source_references(tar, "tariffs", known_sources)

    for tt in kb["travel_times"]:
        orig_id = tt.get("origin_id")
        dest_id = tt.get("destination_id")
        if not isinstance(orig_id, str) or orig_id not in known_locations:
            raise ValueError(
                f"travel_time {tt['id']} merujuk origin_id yang tidak dikenal: {orig_id!r}."
            )
        if not isinstance(dest_id, str) or dest_id not in known_locations:
            raise ValueError(
                f"travel_time {tt['id']} merujuk destination_id yang tidak dikenal: {dest_id!r}."
            )
        if not isinstance(tt.get("mode"), str) or not tt["mode"].strip():
            raise ValueError(f"travel_time {tt['id']} harus memiliki mode berupa string.")
        status = tt.get("status")
        if status not in VALID_TRAVEL_STATUSES:
            raise ValueError(f"travel_time {tt['id']} memiliki status tidak sah: {status!r}.")
        duration = tt.get("duration_min")
        if duration is not None and (not _is_int(duration) or duration < 0):
            raise ValueError(
                f"travel_time {tt['id']} memiliki duration_min tidak sah: {duration!r} (harus integer >= 0 atau null)."
            )
        if status == "estimated" and duration is None:
            raise ValueError(
                f"travel_time {tt['id']} berstatus estimated tetapi duration_min bernilai null."
            )
        if status != "estimated" and duration is not None:
            raise ValueError(f"Perjalanan {tt['id']} berstatus {status} harus memakai durasi null.")
        _validate_source_references(tt, "travel_times", known_sources)

    return kb


def summarize_knowledge_completeness(kb):
    """Hasilkan laporan ringkas kelengkapan KB tanpa mengubah fakta domain."""
    unknown_tariffs = [t["id"] for t in kb.get("tariffs", []) if t.get("amount_rp") is None]
    unknown_travel = [
        t["id"]
        for t in kb.get("travel_times", [])
        if t.get("status") == "unknown" or t.get("duration_min") is None
    ]
    unknown_facilities = []
    for dest in kb.get("destinations", []):
        for fac, state in dest.get("facilities", {}).items():
            if state is None:
                unknown_facilities.append(f"{dest['id']}.facilities.{fac}")
    missing_coordinates = [
        loc["id"]
        for loc in kb.get("locations", [])
        if loc.get("latitude") is None or loc.get("longitude") is None
    ]
    return {
        "dataset_kind": kb.get("metadata", {}).get("dataset_kind"),
        "counts": {name: len(kb.get(name, [])) for name in COLLECTIONS},
        "unknown_tariff_ids": unknown_tariffs,
        "unknown_travel_time_ids": unknown_travel,
        "unknown_facilities": unknown_facilities,
        "unverified_coordinate_location_ids": missing_coordinates,
        "unverified_access_point_location_ids": [loc['id'] for loc in kb.get('locations', [])
                                                 if loc.get('access_point_verified') is False],
        "coordinate_collisions": coordinate_collisions(kb),
    }


def coordinate_collisions(kb):
    """Tandai koordinat sama tanpa mengubah estimasi atau mengarang titik akses."""
    collisions = []
    locations = kb.get("locations", [])
    for index, origin in enumerate(locations):
        coords = (origin.get("latitude"), origin.get("longitude"))
        if None in coords:
            continue
        for dest in locations[index + 1:]:
            if coords == (dest.get("latitude"), dest.get("longitude")):
                collisions.append([origin["id"], dest["id"]])
    return collisions


def knowledge_warnings(kb):
    warnings = []
    for pair in coordinate_collisions(kb):
        warnings.append({"code": "identical_coordinates", "references": pair,
            "message": f"Koordinat {' dan '.join(pair)} identik. Periksa titik akses; estimasi nol belum membuktikan perpindahan antartempat tanpa waktu."})
    pending_access = [row['id'] for row in kb.get('locations', [])
                      if row.get('access_point_verified') is False]
    if pending_access:
        warnings.append({"code": "unverified_access_points", "references": pending_access,
            "message": f"Titik akses {', '.join(pending_access)} belum diverifikasi. Estimasi perjalanan mengikuti koordinat POI yang tersimpan, bukan bukti lokasi pintu masuk."})
    facility_total = 0
    facility_unknown = []
    for dest in kb.get('destinations', []):
        for name, state in (dest.get('facilities') or {}).items():
            facility_total += 1
            if state is None:
                facility_unknown.append(f"{dest['id']}.facilities.{name}")
    if facility_total and facility_unknown and kb.get('metadata', {}).get('dataset_kind') == 'nyata':
        references = sorted({item.split('.')[0] for item in facility_unknown})
        warnings.append({"code": "unknown_facilities", "references": references,
            "message": (f"Fasilitas: {len(facility_unknown)}/{facility_total} atribut belum diketahui. "
                        "CQ1/CQ2 dengan fasilitas wajib dapat menghasilkan layak_bersyarat; "
                        "verifikasi fasilitas sebelum memesan.")})
    return warnings


def request_warnings(request, kb=None):
    """Tandai permintaan yang belum mencakup durasi/pemetaan tarif seluruh destinasi.

    Peringatan ini bukan kesalahan input: nilai yang tidak diberikan tetap unknown.
    Tujuannya agar pengguna melihat bahwa hasil "belum pasti" berasal dari input
    yang belum lengkap, bukan dari semua destinasi yang benar-benar tidak diketahui.
    """
    if not isinstance(request, dict) or not isinstance(kb, dict):
        return []
    destinations = [row.get("id") for row in kb.get("destinations", []) if isinstance(row, dict)]
    if not destinations:
        return []
    warnings = []
    period = (kb.get("metadata") or {}).get("verified_period") or {}
    start, end = period.get("from"), period.get("until")
    request_date = request.get("date")
    if start and end and isinstance(request_date, str):
        try:
            day = dt_date.fromisoformat(request_date)
            lower = dt_date.fromisoformat(start)
            upper = dt_date.fromisoformat(end)
        except ValueError:
            pass
        else:
            if not (lower <= day <= upper):
                warnings.append({
                    "code": "outside_verified_period",
                    "references": ["request.date"],
                    "message": (f"Tanggal {request_date} di luar periode snapshot terverifikasi "
                                f"{start} sampai {end}. Jadwal dan tarif di luar periode itu tetap "
                                "unknown; jangan menyimpulkan destinasi tutup dari ketiadaan data.")})
    durations = {item.get("destination_id") for item in request.get("visit_durations", [])
                 if isinstance(item, dict)}
    missing_durations = [dest for dest in destinations if dest not in durations]
    if missing_durations:
        shown = ', '.join(missing_durations[:5]) + ('...' if len(missing_durations) > 5 else '')
        warnings.append({
            "code": "missing_visit_durations",
            "references": missing_durations,
            "message": (f"Durasi kunjungan belum diberikan untuk {len(missing_durations)} destinasi "
                        f"({shown}). Query jadwal tetap dapat dijalankan, tetapi kelayakan kunjungan "
                        "pada destinasi itu belum pasti.")})

    tariff_categories = {}
    for row in kb.get("tariffs", []):
        if isinstance(row, dict):
            tariff_categories.setdefault(row.get("destination_id"), set()).add(row.get("visitor_category"))
    missing_mapping = set()
    for entry in request.get("visitor_counts", []):
        if not isinstance(entry, dict) or entry.get("count", 0) == 0:
            continue
        category = entry.get("visitor_category")
        mapping = entry.get("tariff_categories", {})
        for dest in destinations:
            chosen = mapping.get(dest, category)
            known = tariff_categories.get(dest)
            if known and chosen not in known:
                missing_mapping.add(dest)
    if missing_mapping:
        ordered = sorted(missing_mapping)
        shown = ', '.join(ordered[:5]) + ('...' if len(ordered) > 5 else '')
        warnings.append({
            "code": "missing_tariff_categories",
            "references": ordered,
            "message": (f"Pemetaan kategori tarif belum cocok untuk {len(ordered)} destinasi "
                        f"({shown}); mesin memakai visitor_category langsung dan dapat menghasilkan "
                        "tarif belum diketahui.")})
    return warnings


def load_knowledge(path):
    """Validasi struktur dasar dan referensi ID; bukan evaluasi aturan kelayakan R01–R12."""
    kb = load_json_object(path)
    return validate_knowledge(kb)


def validate_request(request, kb=None):
    """Validasi struktur dan batasan input permintaan wisatawan sesuai kontrak-modul.md.

    Masukan tidak valid dilaporkan sebagai kesalahan input (ValueError), terpisah dari
    status kelayakan paket.
    """
    if not isinstance(request, dict):
        raise ValueError("Permintaan harus berupa objek JSON.")
    if request.get("schema_version") != "0.1":
        raise ValueError("schema_version permintaan yang didukung adalah 0.1.")
    if not isinstance(request.get("request_id"), str) or not request["request_id"].strip():
        raise ValueError("request_id harus berupa string yang tidak kosong.")

    _validate_iso_date(request.get("date"), "request.date")

    start_loc = request.get("start_location_id")
    end_loc = request.get("end_location_id")
    if not isinstance(start_loc, str) or not start_loc.strip():
        raise ValueError("start_location_id harus berupa string yang tidak kosong.")
    if not isinstance(end_loc, str) or not end_loc.strip():
        raise ValueError("end_location_id harus berupa string yang tidak kosong.")

    departure_min = request.get("departure_min")
    deadline_min = request.get("deadline_min")
    _validate_minute_of_day(departure_min, "request.departure_min")
    _validate_minute_of_day(deadline_min, "request.deadline_min")
    if deadline_min < departure_min:
        raise ValueError(
            f"deadline_min ({deadline_min}) tidak boleh sebelum departure_min ({departure_min})."
        )

    destination_count = request.get("destination_count")
    if not _is_int(destination_count) or destination_count not in (2, 3):
        raise ValueError("destination_count harus bernilai 2 atau 3.")

    mode = request.get("mode")
    if not isinstance(mode, str) or not mode.strip():
        raise ValueError("mode harus berupa string yang tidak kosong.")

    visitor_counts = request.get("visitor_counts")
    if not isinstance(visitor_counts, list) or not visitor_counts:
        raise ValueError("visitor_counts harus berupa daftar yang tidak kosong.")
    total_visitors = 0
    seen_categories = set()
    for idx, entry in enumerate(visitor_counts):
        if not isinstance(entry, dict):
            raise ValueError(f"visitor_counts[{idx}] harus berupa objek.")
        cat = entry.get("visitor_category")
        cnt = entry.get("count")
        if not isinstance(cat, str) or not cat.strip():
            raise ValueError(f"visitor_counts[{idx}].visitor_category harus berupa string.")
        if cat in seen_categories:
            raise ValueError(f"Kategori wisatawan ganda pada visitor_counts: {cat!r}.")
        seen_categories.add(cat)
        if not _is_int(cnt) or cnt < 0:
            raise ValueError(f"visitor_counts[{idx}].count harus berupa bilangan bulat >= 0.")
        total_visitors += cnt
        mapping = entry.get("tariff_categories", {})
        if not isinstance(mapping, dict) or not all(isinstance(d, str) and isinstance(c, str) and c.strip()
                for d, c in mapping.items()):
            raise ValueError("tariff_categories harus memetakan ID destinasi ke kategori tarif.")
        if kb is not None and any(d not in {row['id'] for row in kb['destinations']} for d in mapping):
            raise ValueError("tariff_categories memuat destinasi yang tidak dikenal.")
        evidence = entry.get("condition_evidence", {})
        if not isinstance(evidence, dict) or not all(isinstance(c, str) and c.strip()
                and (value is None or isinstance(value, bool)) for c, value in evidence.items()):
            raise ValueError("condition_evidence harus memetakan nama syarat ke true, false, atau null.")
    if total_visitors < 1:
        raise ValueError("Total jumlah wisatawan pada visitor_counts minimal 1.")

    budget = request.get("budget_total_tickets_rp")
    if not _is_int(budget) or budget < 0:
        raise ValueError("budget_total_tickets_rp harus berupa bilangan bulat >= 0.")

    for list_field in (
        "available_payment_methods",
        "preferred_categories",
        "required_categories",
        "required_facilities",
    ):
        val = request.get(list_field)
        if not isinstance(val, list) or not all(isinstance(item, str) for item in val):
            raise ValueError(f"{list_field} harus berupa daftar string.")
    preferred_facilities = request.get("preferred_facilities", [])
    if not isinstance(preferred_facilities, list) or not all(
            isinstance(item, str) and item.strip() for item in preferred_facilities):
        raise ValueError("preferred_facilities harus berupa daftar nama fasilitas string.")

    if not isinstance(request.get("distinct_category_assignment"), bool):
        raise ValueError("distinct_category_assignment harus berupa boolean.")

    for opt_int_field in (
        "max_ticket_per_person_rp",
        "max_total_per_person_rp",
        "max_interdestination_travel_min",
        "max_visit_duration_min",
    ):
        val = request.get(opt_int_field)
        if val is not None and (not _is_int(val) or val < 0):
            raise ValueError(f"{opt_int_field} harus berupa bilangan bulat >= 0 atau null.")

    weather = request.get("weather")
    if weather is not None and weather not in ("cerah", "hujan", "unknown"):
        raise ValueError(f"weather tidak sah: {weather!r} (gunakan 'cerah', 'hujan', atau null).")

    if not isinstance(request.get("avoid_outdoor_when_raining"), bool):
        raise ValueError("avoid_outdoor_when_raining harus berupa boolean.")

    visit_durations = request.get("visit_durations")
    if not isinstance(visit_durations, list):
        raise ValueError("visit_durations harus berupa daftar.")
    seen_dest_durations = set()
    for idx, item in enumerate(visit_durations):
        if not isinstance(item, dict):
            raise ValueError(f"visit_durations[{idx}] harus berupa objek.")
        dest_id = item.get("destination_id")
        dur = item.get("duration_min")
        if not isinstance(dest_id, str) or not dest_id.strip():
            raise ValueError(f"visit_durations[{idx}].destination_id harus berupa string.")
        if dest_id in seen_dest_durations:
            raise ValueError(f"destination_id ganda pada visit_durations: {dest_id!r}.")
        seen_dest_durations.add(dest_id)
        if dur is not None and (not _is_int(dur) or dur < 0):
            raise ValueError(f"visit_durations[{idx}].duration_min harus berupa bilangan bulat >= 0 atau null.")

    if kb is not None:
        known_locations = {loc["id"] for loc in kb.get("locations", [])}
        known_destinations = {dest["id"] for dest in kb.get("destinations", [])}
        if start_loc not in known_locations:
            raise ValueError(f"start_location_id {start_loc!r} tidak dikenal pada KB.")
        if end_loc not in known_locations:
            raise ValueError(f"end_location_id {end_loc!r} tidak dikenal pada KB.")
        for item in visit_durations:
            if item["destination_id"] not in known_destinations:
                raise ValueError(
                    f"visit_durations merujuk destination_id yang tidak dikenal pada KB: {item['destination_id']!r}."
                )

    return request


def load_request(path, kb=None):
    """Muat dan validasi berkas JSON permintaan wisatawan."""
    request = load_json_object(path)
    return validate_request(request, kb=kb)
