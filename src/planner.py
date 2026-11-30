"""Pembentukan kandidat urutan, orkestrasi penilaian, dan perankingan paket; pemilik: Azhar.

Mengikuti kontrak-modul.md dan aturan-dan-cq.md:
- generate_candidates membentuk urutan destinasi tanpa pengulangan (2 atau 3 destinasi).
- rank_feasible mengurutkan paket layak menurut R10 (skor preferensi menurun, biaya meningkat,
  waktu tiba akhir meningkat, lalu urutan ID secara leksikografis).
- plan_packages mengorkestrasi evaluasi seluruh kandidat melalui satu mesin penalaran
  (evaluate_candidate), mengelompokkan hasil (layak, belum_dapat_dipastikan, tidak_layak),
  melaporkan status kelengkapan pencarian secara eksplisit, dan menyusun ringkasan konflik/usulan
  ketika tidak ada paket layak.
"""

from itertools import islice, permutations
from math import perm

from .data_loader import knowledge_warnings, validate_knowledge, validate_request
from .prolog_bridge import (evaluate_candidate, evaluate_candidates, rank_candidate_results,
                            summarize_candidate_results)


def generate_candidates(destination_ids, destination_count):
    """Hasil masih berupa kandidat urutan ID tanpa pengulangan, belum rekomendasi yang terbukti layak."""
    ids = list(destination_ids)
    if isinstance(destination_count, bool) or destination_count not in (2, 3):
        raise ValueError("Versi awal mendukung 2 atau 3 destinasi.")
    if any(not isinstance(item, str) or not item.strip() for item in ids):
        raise ValueError("Setiap ID destinasi harus berupa string yang tidak kosong.")
    if len(ids) != len(set(ids)):
        raise ValueError("ID destinasi harus unik.")
    return permutations(ids, destination_count)


def rank_feasible(results, kb=None, request=None):
    """Panggil aturan R10 Prolog. Skor null tetap null dan tidak diberi peringkat."""
    return rank_candidate_results(results)


def _group_violations(results):
    groups = {}
    for result in results:
        for check in result.get("violations", []):
            groups.setdefault(check["rule_id"], []).append({
                "route": result["route"], "message": check.get("calculation"),
                "references": check.get("references", []),
                "source_ids": check.get("source_ids", []), "reason_code": check.get("reason_code")})
    return groups


def summarize_conflicts_and_proposals(infeasible_results, uncertain_results, request):
    report = summarize_candidate_results(request, infeasible_results + uncertain_results, True)
    return {"violated_rules": _group_violations(infeasible_results), "proposals": report["suggestions"]}


def plan_packages(kb, request, *, evaluator=None, max_candidates=None):
    """Orkestrasi pembentukan kandidat, evaluasi via mesin penalaran, dan pengelompokan hasil.

    Masukan:
        kb: dict Knowledge Base yang sudah divalidasi.
        request: dict Permintaan wisatawan yang sudah divalidasi.
        evaluator: fungsi evaluasi kandidat (default: src.prolog_bridge.evaluate_candidate).
        max_candidates: batas opsional jumlah kandidat yang dievaluasi. Jika membatasi ruang
            pencarian, search_complete=False dan search_status='pencarian_belum_lengkap'.

    Keluaran:
        dict laporan pencarian lengkap dengan ranked_feasible, uncertain, infeasible,
        search_complete, search_status, dan conflict_summary.
    """
    validate_knowledge(kb)
    validate_request(request, kb=kb)

    if max_candidates is not None and (isinstance(max_candidates, bool) or not isinstance(max_candidates, int) or max_candidates < 1):
        raise ValueError("max_candidates harus berupa bilangan bulat >= 1 atau None.")

    ids = [row["id"] for row in kb["destinations"]]
    total = perm(len(ids), request["destination_count"]) if len(ids) >= request["destination_count"] else 0
    routes = generate_candidates(ids, request["destination_count"])
    routes = [list(route) for route in (routes if max_candidates is None else islice(routes, max_candidates))]
    complete = len(routes) == total
    if evaluator is None:
        result = evaluate_candidates(kb, request, routes, search_complete=complete)
    else:
        evaluated = [evaluator(kb, request, route) for route in routes]
        result = summarize_candidate_results(request, evaluated, complete)
    status = result["status"]
    if status == "ditemukan_paket_layak":
        status = "layak_ditemukan" if complete else "layak_ditemukan_pencarian_belum_lengkap"
    conflict = None
    if not (result["ranked_feasible"] or result["unranked_feasible"]):
        conflict = {"violated_rules": _group_violations(result["infeasible"]),
                    "proposals": result["suggestions"]}
    return {"schema_version": "0.1", "request_id": request["request_id"],
        "request": request,
        "dataset_kind": kb.get("metadata", {}).get("dataset_kind"),
        "total_candidates": total, "evaluated_count": result["evaluated_count"],
        "search_complete": complete, "search_status": status,
        "ranking_complete": result["ranking_complete"],
        "ranked_feasible": result["ranked_feasible"], "unranked_feasible": result["unranked_feasible"],
        "uncertain": result["uncertain"], "infeasible": result["infeasible"], "conflict_summary": conflict,
        "failure_summary": _group_violations(result["infeasible"]),
        "ranking_explanations": result["ranking_explanations"], "data_warnings": knowledge_warnings(kb)}


def apply_test_case_overrides(base_kb, base_request, case):
    """Terapkan request_overrides dan kb_overrides dari kasus-uji.json pada salinan data baru."""
    import copy

    kb = copy.deepcopy(base_kb)
    request = copy.deepcopy(base_request)

    for key, val in case.get("request_overrides", {}).items():
        request[key] = copy.deepcopy(val)

    for override in case.get("kb_overrides", []):
        collection = override["collection"]
        target_id = override["id"]
        changes = override.get("set", {})
        found = False
        for record in kb.get(collection, []):
            if record.get("id") == target_id:
                for attr, attr_val in changes.items():
                    record[attr] = copy.deepcopy(attr_val)
                found = True
                break
        if not found:
            raise ValueError(f"kb_override gagal menemukan {collection}/{target_id} pada kasus {case.get('id')}.")

    return kb, request
