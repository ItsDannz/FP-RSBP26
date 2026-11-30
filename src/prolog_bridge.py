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
from .data_loader import validate_knowledge, validate_request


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
)

VALID_CANDIDATE_STATUSES = {"layak", "tidak_layak", "belum_dapat_dipastikan"}


def request_to_prolog_term(request):
    """Ubah dict permintaan JSON menjadi term Prolog json([kv(...), ...]).

    Nilai null dipetakan ke atom unknown, boolean ke true/false, angka ke literal
    numerik, dan string ke atom bertanda kutip tunggal.
    Catatan: Saat memanggil mesin Prolog Hazza (evaluate_candidate/3), bridge juga
    menyediakan pemuatan JSON dict asli via json_read_dict/2 agar must_be(dict, R)
    pada kb/perhitungan.pl terpenuhi.
    """
    return term(request)


def route_to_prolog_term(route):
    """Ubah urutan ID destinasi menjadi daftar atom Prolog ['ID1', 'ID2', ...]."""
    return term([str(dest_id) for dest_id in route])


def normalize_prolog_value(value):
    """Normalkan nilai keluaran JSON dari Prolog kembali ke konvensi kontrak Python.

    Di Prolog, nilai belum diketahui direpresentasikan sebagai atom 'unknown' atau null.
    Ketika diserialisasi ke JSON oleh Prolog, atom 'unknown' menjadi string "unknown",
    dan dikonversi kembali menjadi None (null) kecuali untuk atribut status domain
    yang memang memakai string 'unknown' (seperti outcome check atau status travel_time).
    """
    if value == "unknown":
        return None
    if isinstance(value, list):
        return [normalize_prolog_value(item) for item in value]
    if isinstance(value, dict):
        if set(value.keys()) == {"args", "functor"} and value.get("functor") == "json":
            args = value.get("args", [])
            if len(args) == 1 and isinstance(args[0], list):
                converted = {}
                for pair in args[0]:
                    if isinstance(pair, dict) and pair.get("functor") == "kv":
                        pair_args = pair.get("args", [])
                        if len(pair_args) == 2:
                            converted[str(pair_args[0])] = normalize_prolog_value(pair_args[1])
                return converted
        normalized = {}
        for k, v in value.items():
            if k in ("outcome", "status") and v == "unknown":
                normalized[k] = "unknown"
            else:
                normalized[k] = normalize_prolog_value(v)
        return normalized
    return value


def validate_evaluation_result(result, request=None, route=None):
    """Pastikan hasil evaluate_candidate mematuhi bentuk hasil pada kontrak-modul.md."""
    if not isinstance(result, dict):
        raise ValueError("Hasil evaluate_candidate harus berupa objek dict.")
    normalized = normalize_prolog_value(result)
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


def _build_bridge_runner_prolog(rules_path, facts_path, request_json_path, route_term):
    """Bangun skrip runner Prolog sementara yang memuat fakta in-memory, membaca request JSON
    sebagai SWI-Prolog dict via json_read_dict/2, dan memanggil evaluate_candidate/3.
    """
    rules_posix = Path(rules_path).resolve().as_posix().replace("'", "''")
    facts_posix = Path(facts_path).resolve().as_posix().replace("'", "''")
    request_posix = Path(request_json_path).resolve().as_posix().replace("'", "''")
    return f""":- encoding(utf8).
:- use_module(library(http/json)).

:- initialization(agy_run, main).

agy_term_to_json(null, @(null)) :- !.
agy_term_to_json(unknown, @(null)) :- !.
agy_term_to_json(true, @(true)) :- !.
agy_term_to_json(false, @(false)) :- !.
agy_term_to_json(@(Val), @(Val)) :- !.
agy_term_to_json(json(Pairs), json(ConvertedPairs)) :- !,
    agy_pairs_to_json(Pairs, ConvertedPairs).
agy_term_to_json(Dict, json(ConvertedPairs)) :-
    is_dict(Dict), !,
    dict_pairs(Dict, _, Pairs),
    agy_dict_pairs_to_json(Pairs, ConvertedPairs).
agy_term_to_json(List, ConvertedList) :-
    is_list(List), !,
    maplist(agy_term_to_json, List, ConvertedList).
agy_term_to_json(Value, Value) :-
    (number(Value) ; atom(Value) ; string(Value)), !.
agy_term_to_json(Compound, json([functor=Functor, args=ConvertedArgs])) :-
    Compound =.. [Functor|Args],
    maplist(agy_term_to_json, Args, ConvertedArgs).

agy_pairs_to_json([], []).
agy_pairs_to_json([kv(K, V)|Rest], [KeyAtom=ConvertedV|ConvertedRest]) :- !,
    (atom(K) -> KeyAtom = K ; term_string(K, KeyStr), atom_string(KeyAtom, KeyStr)),
    agy_term_to_json_field(KeyAtom, V, ConvertedV),
    agy_pairs_to_json(Rest, ConvertedRest).
agy_pairs_to_json([K=V|Rest], [KeyAtom=ConvertedV|ConvertedRest]) :- !,
    (atom(K) -> KeyAtom = K ; term_string(K, KeyStr), atom_string(KeyAtom, KeyStr)),
    agy_term_to_json_field(KeyAtom, V, ConvertedV),
    agy_pairs_to_json(Rest, ConvertedRest).
agy_pairs_to_json([K-V|Rest], [KeyAtom=ConvertedV|ConvertedRest]) :- !,
    (atom(K) -> KeyAtom = K ; term_string(K, KeyStr), atom_string(KeyAtom, KeyStr)),
    agy_term_to_json_field(KeyAtom, V, ConvertedV),
    agy_pairs_to_json(Rest, ConvertedRest).

agy_dict_pairs_to_json([], []).
agy_dict_pairs_to_json([K-V|Rest], [K=ConvertedV|ConvertedRest]) :-
    agy_term_to_json_field(K, V, ConvertedV),
    agy_dict_pairs_to_json(Rest, ConvertedRest).

% Pertahankan atom 'unknown' sebagai string "unknown" pada atribut status/outcome,
% sedangkan untuk nilai lain ubah menjadi @(null).
agy_term_to_json_field(Key, unknown, unknown) :-
    (Key == outcome ; Key == status), !.
agy_term_to_json_field(_, V, ConvertedV) :-
    agy_term_to_json(V, ConvertedV).

agy_load_request(Path, RequestDict) :-
    setup_call_cleanup(
        open(Path, read, Stream, [encoding(utf8)]),
        json_read_dict(Stream, RequestDict),
        close(Stream)
    ).

agy_run :-
    catch(
        (
            load_files('{rules_posix}', [silent(true)]),
            load_files('{facts_posix}', [silent(true)]),
            agy_load_request('{request_posix}', Request),
            Route = {route_term},
            (   evaluate_candidate(Request, Route, Result)
            ->  agy_term_to_json(Result, JsonTerm),
                write('AGY_RESULT_JSON:'),
                json_write(current_output, JsonTerm, [width(0)]),
                nl,
                halt(0)
            ;   write('AGY_ERROR:FAILURE:evaluate_candidate/3 gagal tanpa hasil.'),
                nl,
                halt(4)
            )
        ),
        Error,
        (
            (   Error = error(not_implemented(_), _)
            ->  write('AGY_ERROR:NOT_IMPLEMENTED:'),
                write_canonical(Error),
                nl,
                halt(3)
            ;   write('AGY_ERROR:EXCEPTION:'),
                print_message(error, Error),
                write_canonical(Error),
                nl,
                halt(5)
            )
        )
    ).
"""


def evaluate_candidate(
    knowledge,
    request,
    route,
    *,
    rules_path=None,
    swipl_executable="swipl",
    timeout_sec=30,
):
    """Panggil evaluate_candidate/3 pada kb/rules.pl dan kembalikan hasil sesuai kontrak-modul.md.

    - Validasi struktur KB, permintaan, dan rute dilakukan sebelum memanggil Prolog.
    - Fakta KB yang diberikan pada parameter `knowledge` dikonversi ke berkas fakta Prolog
      sementara agar override kasus uji (kb_overrides) tetap berlaku tanpa merusak kb/facts.pl.
    - Permintaan disimpan ke berkas JSON sementara dan dibaca oleh SWI-Prolog dengan
      json_read_dict/2 agar kompatibel dengan tipe dict pada kb/perhitungan.pl milik Hazza.
    - Jika SWI-Prolog belum terpasang atau evaluate_candidate/3 di kb/rules.pl masih melempar
      not_implemented, fungsi ini melempar NotImplementedError (tidak dipalsukan menjadi status
      domain unknown).
    """
    validate_knowledge(knowledge)
    validate_request(request, kb=knowledge)

    if not isinstance(route, (list, tuple)) or not all(isinstance(r, str) and r.strip() for r in route):
        raise ValueError("route harus berupa daftar atau tuple berisi ID destinasi string.")
    route_list = list(route)
    if len(route_list) != request["destination_count"]:
        raise ValueError(
            f"Panjang route ({len(route_list)}) harus sesuai dengan destination_count permintaan ({request['destination_count']})."
        )
    if len(route_list) != len(set(route_list)):
        raise ValueError("route tidak boleh memuat destinasi yang berulang.")

    known_destinations = {d["id"] for d in knowledge.get("destinations", [])}
    duration_map = {item["destination_id"]: item["duration_min"] for item in request.get("visit_durations", [])}
    for dest_id in route_list:
        if dest_id not in known_destinations:
            raise ValueError(f"Destinasi {dest_id!r} pada route tidak dikenal dalam KB.")
        if dest_id not in duration_map:
            raise ValueError(f"Durasi kunjungan untuk destinasi {dest_id!r} belum tersedia pada visit_durations.")

    resolved_rules_path = Path(rules_path) if rules_path is not None else DEFAULT_RULES_PATH
    if not resolved_rules_path.is_file():
        raise FileNotFoundError(f"Berkas aturan Prolog tidak ditemukan: {resolved_rules_path}")

    swipl_bin = find_swipl_executable(swipl_executable)
    if not swipl_bin:
        raise NotImplementedError(
            "Runtime SWI-Prolog (swipl) tidak ditemukan di sistem. "
            "Pasang SWI-Prolog dan pastikan evaluate_candidate/3 di kb/rules.pl telah diimplementasikan."
        )

    facts_text = convert(knowledge)
    rt_term = route_to_prolog_term(route_list)

    with tempfile.TemporaryDirectory() as tmp_dir:
        tmp_path = Path(tmp_dir)
        facts_file = tmp_path / "facts_runtime.pl"
        request_file = tmp_path / "request_runtime.json"
        runner_file = tmp_path / "runner.pl"
        facts_file.write_text(facts_text, encoding="utf-8")
        request_file.write_text(json.dumps(request, ensure_ascii=False), encoding="utf-8")
        runner_code = _build_bridge_runner_prolog(resolved_rules_path, facts_file, request_file, rt_term)
        runner_file.write_text(runner_code, encoding="utf-8")

        completed = subprocess.run(
            [swipl_bin, "-q", "-s", str(runner_file)],
            capture_output=True,
            text=True,
            encoding="utf-8",
            timeout=timeout_sec,
            check=False,
        )

    stdout_lines = [line.strip() for line in (completed.stdout or "").splitlines() if line.strip()]
    for line in stdout_lines:
        if line.startswith("AGY_RESULT_JSON:"):
            payload = line[len("AGY_RESULT_JSON:") :].strip()
            parsed = json.loads(payload)
            return validate_evaluation_result(parsed, request=request, route=route_list)
        if line.startswith("AGY_ERROR:NOT_IMPLEMENTED:"):
            raise NotImplementedError(
                "Mesin penalaran evaluate_candidate/3 pada kb/rules.pl belum diimplementasikan oleh Hazza."
            )
        if line.startswith("AGY_ERROR:FAILURE:"):
            detail = line[len("AGY_ERROR:FAILURE:") :].strip()
            raise RuntimeError(f"Penalaran Prolog gagal menghasilkan jawaban: {detail}")
        if line.startswith("AGY_ERROR:EXCEPTION:"):
            detail = line[len("AGY_ERROR:EXCEPTION:") :].strip()
            raise RuntimeError(f"Kesalahan saat menjalankan aturan Prolog: {detail}")

    if completed.returncode == 3:
        raise NotImplementedError(
            "Mesin penalaran evaluate_candidate/3 pada kb/rules.pl belum diimplementasikan oleh Hazza."
        )

    stderr_text = (completed.stderr or "").strip()
    raise RuntimeError(
        f"Eksekusi SWI-Prolog berhenti dengan kode {completed.returncode}. "
        f"Stdout: {completed.stdout!r} Stderr: {stderr_text!r}"
    )
