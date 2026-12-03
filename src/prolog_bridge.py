"""Kontrak penghubung Python ke SWI-Prolog; pemilik: Azhar.

Menghubungkan Python ke evaluate_candidate/3, rank_feasible/2, dan summarize_search/4
pada kb/rules.pl (milik Hazza), menormalkan struktur JSON <-> dict Prolog tanpa mengubah
arti null (unknown), false, dan 0, serta memvalidasi keluaran sesuai kontrak-modul.md.
"""

import json
from pathlib import Path
import shutil
import subprocess
import tempfile

from scripts.convert_facts import convert, term
from .data_loader import knowledge_warnings, request_warnings, validate_knowledge, validate_request


ROOT = Path(__file__).resolve().parents[1]
DEFAULT_RULES_PATH = ROOT / "kb/rules.pl"

REQUIRED_RESULT_FIELDS = (
    "request_id",
    "route",
    "status",
    "ticket_total_rp",
    "finish_min",
    "visits",
    "legs",
    "violations",
    "missing_information",
    "checks",
    "preference_score",
    "preferred_facility_score",
)

VALID_CANDIDATE_STATUSES = {"layak", "layak_bersyarat", "tidak_layak", "belum_dapat_dipastikan"}


def route_to_prolog_term(route):
    """Ubah urutan ID destinasi menjadi daftar atom Prolog ['ID1', 'ID2', ...]."""
    return term([str(dest_id) for dest_id in route])


def validate_evaluation_result(result, request=None, route=None):
    """Pastikan hasil evaluate_candidate mematuhi bentuk hasil pada kontrak-modul.md."""
    if not isinstance(result, dict):
        raise ValueError("Hasil evaluate_candidate harus berupa objek dict.")
    normalized = result
    for field in REQUIRED_RESULT_FIELDS:
        if field not in normalized:
            raise ValueError(f"Hasil evaluate_candidate kehilangan atribut wajib: {field!r}.")
    if normalized["status"] not in VALID_CANDIDATE_STATUSES:
        raise ValueError(f"Status hasil kandidat tidak sah: {normalized['status']!r}.")
    if request is not None and normalized["request_id"] != request.get("request_id"):
        raise ValueError(
            f"request_id hasil ({normalized['request_id']!r}) tidak cocok dengan permintaan ({request.get('request_id')!r})."
        )
    if route is not None and list(normalized["route"]) != list(route):
        raise ValueError(
            f"route hasil ({normalized['route']!r}) tidak cocok dengan rute yang dinilai ({list(route)!r})."
        )
    for list_field in ("route", "visits", "legs", "violations", "missing_information", "checks"):
        if not isinstance(normalized[list_field], list):
            raise ValueError(f"Atribut {list_field!r} pada hasil kandidat harus berupa daftar.")
    return normalized


def find_swipl_executable(swipl_executable="swipl"):
    """Temukan binary SWI-Prolog di PATH atau lokasi instalasi umum Windows/Linux/macOS."""
    resolved = shutil.which(swipl_executable)
    if resolved:
        return resolved
    common_paths = (
        Path.home() / "AppData/Local/Programs/swipl/bin/swipl.exe",
        Path("C:/Program Files/swipl/bin/swipl.exe"),
        Path("C:/Program Files (x86)/swipl/bin/swipl.exe"),
        Path("/usr/bin/swipl"),
        Path("/usr/local/bin/swipl"),
        Path("/opt/homebrew/bin/swipl"),
    )
    for candidate in common_paths:
        if candidate.is_file():
            return str(candidate)
    return None


def _run_operation(knowledge, payload, *, rules_path=None, swipl_executable="swipl", timeout_sec=60):
    """Kirim satu operasi JSON; error runtime tetap terpisah dari keputusan domain."""
    validate_knowledge(knowledge)
    rules = Path(rules_path) if rules_path is not None else DEFAULT_RULES_PATH
    if not rules.is_file():
        raise FileNotFoundError(f"Berkas aturan Prolog tidak ditemukan: {rules}")
    binary = find_swipl_executable(swipl_executable)
    if not binary:
        raise RuntimeError("SWI-Prolog tidak ditemukan. Pasang swipl dan periksa PATH.")
    with tempfile.TemporaryDirectory() as directory:
        facts = Path(directory) / "facts_runtime.pl"
        facts.write_text(convert(knowledge), encoding="utf-8")
        try:
            completed = subprocess.run(
                [binary, "-q", "-s", str(ROOT / "kb/bridge_cli.pl"),
                 "-g", "bridge_main", "-t", "halt", "--", str(rules.resolve()), str(facts)],
                input=json.dumps(payload, ensure_ascii=False, allow_nan=False),
                capture_output=True, text=True, encoding="utf-8", timeout=timeout_sec, check=False)
        except subprocess.TimeoutExpired as error:
            raise RuntimeError(f"Penalaran melewati batas {timeout_sec} detik.") from error
    try:
        result = json.loads(completed.stdout)
    except json.JSONDecodeError as error:
        raise RuntimeError(f"Keluaran Prolog bukan JSON: {completed.stderr.strip()}") from error
    if completed.returncode or (isinstance(result, dict) and "error" in result):
        detail = result.get("error", completed.stderr.strip()) if isinstance(result, dict) else result
        raise RuntimeError(f"Penalaran Prolog gagal: {detail}")
    return result


def _validate_route(knowledge, request, route):
    if not isinstance(route, (list, tuple)) or not all(isinstance(r, str) and r.strip() for r in route):
        raise ValueError("route harus berisi ID destinasi string.")
    if len(route) != request["destination_count"] or len(route) != len(set(route)):
        raise ValueError("Jumlah destinasi harus sesuai permintaan dan tanpa pengulangan.")
    known = {d["id"] for d in knowledge["destinations"]}
    if any(dest not in known for dest in route):
        raise ValueError("Rute memuat destinasi yang tidak dikenal.")


def evaluate_candidate(knowledge, request, route, **options):
    """Nilai satu kandidat dengan KB sementara; data aplikasi tidak ditimpa."""
    validate_knowledge(knowledge)
    validate_request(request, kb=knowledge)
    _validate_route(knowledge, request, route)
    result = _run_operation(knowledge, {"operation": "evaluate", "request": request, "route": list(route)}, **options)
    return validate_evaluation_result(result, request, route)


def evaluate_candidates(knowledge, request, routes, *, search_complete=True, **options):
    """Nilai seluruh kandidat, peringkat R10, dan saran R12 dalam satu proses Prolog."""
    validate_knowledge(knowledge)
    validate_request(request, kb=knowledge)
    if not isinstance(search_complete, bool):
        raise ValueError("search_complete harus boolean.")
    routes = [list(route) for route in routes]
    for route in routes:
        _validate_route(knowledge, request, route)
    return _run_operation(knowledge, {"operation": "search", "request": request,
        "routes": routes, "search_complete": search_complete}, **options)


def rank_candidate_results(results, **options):
    """Peringkat hanya untuk paket layak dengan skor yang diketahui."""
    empty = {"schema_version": "0.1", **{name: [] for name in
        ("sources", "locations", "destinations", "schedules", "tariffs", "travel_times")}}
    return _run_operation(empty, {"operation": "rank", "results": results}, **options)["ranked"]


def summarize_candidate_results(request, results, search_complete, **options):
    empty = {"schema_version": "0.1", **{name: [] for name in
        ("sources", "locations", "destinations", "schedules", "tariffs", "travel_times")}}
    return _run_operation(empty, {"operation": "summarize", "request": request,
        "results": results, "search_complete": search_complete}, **options)


def filter_destinations(knowledge, request, *, categories=None, mode="auto", **options):
    """CQ1/CQ2: periksa kunjungan tunggal.

    mode='schedule' hanya memeriksa status jadwal buka pada tanggal (CQ1);
    mode='visit' memeriksa kunjungan dengan durasi dari request (CQ2);
    mode='auto' memakai visit bila durasi diketahui atau max_visit_duration_min
    diminta, selain itu schedule.
    """
    validate_knowledge(knowledge)
    validate_request(request, kb=knowledge)
    categories = [] if categories is None else categories
    if not isinstance(categories, list) or any(not isinstance(c, str) or not c.strip() for c in categories):
        raise ValueError("categories harus berupa daftar kategori string tidak kosong.")
    if mode not in ("auto", "schedule", "visit"):
        raise ValueError("mode filter harus 'auto', 'schedule', atau 'visit'.")
    result = _run_operation(knowledge, {"operation": "filter_destinations", "request": request,
        "categories": categories, "mode": mode}, **options)
    results = result["results"]
    return {"schema_version": "0.1", "request_id": request["request_id"],
        "dataset_kind": knowledge.get("metadata", {}).get("dataset_kind"),
        "scope": result["scope"], "mode": mode, "categories": categories, "request": request,
        "matched": [r for r in results if r["status"] == "layak"],
        "conditional": [r for r in results if r["status"] == "layak_bersyarat"],
        "uncertain": [r for r in results if r["status"] == "belum_dapat_dipastikan"],
        "infeasible": [r for r in results if r["status"] == "tidak_layak"],
        "data_warnings": knowledge_warnings(knowledge),
        "request_warnings": request_warnings(request, knowledge)}
