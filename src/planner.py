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

from itertools import permutations

from .data_loader import validate_knowledge, validate_request
from .prolog_bridge import evaluate_candidate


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


def _compute_fallback_preference_score(result, kb_by_dest_id, preferred_categories):
    """Hitung skor preferensi R10 jika mesin penalaran mengembalikan null pada paket layak."""
    if not preferred_categories or not kb_by_dest_id:
        return 0
    covered = set()
    preferred_set = set(preferred_categories)
    for dest_id in result.get("route", []):
        dest = kb_by_dest_id.get(dest_id, {})
        for cat in dest.get("categories", []):
            if cat in preferred_set:
                covered.add(cat)
    return len(covered)


def rank_feasible(results, kb=None, request=None):
    """Urutkan paket berstatus 'layak' menurut kebijakan R10 pada aturan-dan-cq.md.

    Urutan pembandingan:
    1. preference_score lebih tinggi
    2. ticket_total_rp lebih rendah
    3. finish_min lebih awal
    4. route (urutan ID) secara leksikografis
    """
    kb_by_dest_id = {d["id"]: d for d in kb.get("destinations", [])} if isinstance(kb, dict) else {}
    preferred_categories = request.get("preferred_categories", []) if isinstance(request, dict) else []

    feasible = [dict(item) for item in results if isinstance(item, dict) and item.get("status") == "layak"]
    for item in feasible:
        if item.get("preference_score") is None:
            item["preference_score"] = _compute_fallback_preference_score(
                item, kb_by_dest_id, preferred_categories
            )

    def sort_key(item):
        score = item.get("preference_score")
        score_val = score if isinstance(score, (int, float)) else 0
        cost = item.get("ticket_total_rp")
        cost_val = cost if isinstance(cost, (int, float)) else float("inf")
        finish = item.get("finish_min")
        finish_val = finish if isinstance(finish, (int, float)) else float("inf")
        route_key = tuple(str(r) for r in item.get("route", []))
        return (-score_val, cost_val, finish_val, route_key)

    return sorted(feasible, key=sort_key)


def summarize_conflicts_and_proposals(infeasible_results, uncertain_results, request):
    """Susun ringkasan penyebab kegagalan terbukti dan usulan perubahan tanpa mengubah batasan otomatis (R12)."""
    violated_rules = {}
    for res in infeasible_results:
        for viol in res.get("violations", []):
            rule_id = viol.get("rule_id", "UNKNOWN")
            violated_rules.setdefault(rule_id, []).append(
                {
                    "route": list(res.get("route", [])),
                    "message": (
                        viol.get("message")
                        or viol.get("reason")
                        or viol.get("calculation")
                        or "Pelanggaran batasan terbukti."
                    ),
                    "references": list(viol.get("references", [])),
                }
            )
        if not res.get("violations"):
            for chk in res.get("checks", []):
                if chk.get("outcome") == "fail":
                    rule_id = chk.get("rule_id", "UNKNOWN")
                    violated_rules.setdefault(rule_id, []).append(
                        {
                            "route": list(res.get("route", [])),
                            "message": chk.get("calculation") or "Gagal pemeriksaan aturan.",
                            "references": list(chk.get("references", [])),
                        }
                    )

    proposals = []
    if "R03" in violated_rules:
        proposals.append(
            {
                "status": "usulan",
                "related_rule": "R03",
                "attribute": "budget_total_tickets_rp",
                "suggestion": (
                    f"Pertimbangkan menaikkan budget_total_tickets_rp (saat ini Rp{request.get('budget_total_tickets_rp')}) "
                    "atau memilih kombinasi destinasi dengan tarif lebih rendah."
                ),
            }
        )
    if "R04" in violated_rules or "R06" in violated_rules:
        proposals.append(
            {
                "status": "usulan",
                "related_rule": "R04/R06",
                "attribute": "departure_min / deadline_min / visit_durations",
                "suggestion": (
                    "Pertimbangkan menyesuaikan jam berangkat/deadline, mengurangi durasi kunjungan, "
                    "atau melonggarkan max_interdestination_travel_min."
                ),
            }
        )
    if "R07" in violated_rules:
        proposals.append(
            {
                "status": "usulan",
                "related_rule": "R07",
                "attribute": "required_facilities / available_payment_methods",
                "suggestion": (
                    "Pertimbangkan menambah metode pembayaran yang tersedia (mis. tunai/qris) "
                    "atau meninjau ulang daftar required_facilities."
                ),
            }
        )
    if "R08" in violated_rules:
        proposals.append(
            {
                "status": "usulan",
                "related_rule": "R08",
                "attribute": "weather / avoid_outdoor_when_raining",
                "suggestion": (
                    "Pada kondisi hujan dengan avoid_outdoor_when_raining=true, pilih jadwal di hari cerah "
                    "atau fokus pada destinasi ber-setting indoor."
                ),
            }
        )
    if uncertain_results:
        proposals.append(
            {
                "status": "verifikasi",
                "related_rule": "R09/R11",
                "attribute": "missing_information",
                "suggestion": (
                    "Lengkapi/verifikasi fakta yang belum diketahui (tarif, waktu tempuh, jadwal, atau fasilitas) "
                    "pada kandidat yang berstatus belum_dapat_dipastikan."
                ),
            }
        )

    return {
        "violated_rules": violated_rules,
        "proposals": proposals,
    }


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

    eval_fn = evaluator or evaluate_candidate
    destination_ids = [row["id"] for row in kb.get("destinations", [])]
    all_routes = [list(route) for route in generate_candidates(destination_ids, request["destination_count"])]
    total_candidates = len(all_routes)

    if max_candidates is not None and max_candidates < total_candidates:
        routes_to_evaluate = all_routes[:max_candidates]
        search_complete = False
    else:
        routes_to_evaluate = all_routes
        search_complete = True

    evaluated = []
    for route in routes_to_evaluate:
        res = eval_fn(kb, request, route)
        evaluated.append(res)

    ranked_feasible = rank_feasible(evaluated, kb=kb, request=request)
    uncertain = [res for res in evaluated if res.get("status") == "belum_dapat_dipastikan"]
    infeasible = [res for res in evaluated if res.get("status") == "tidak_layak"]

    if not search_complete:
        if ranked_feasible:
            search_status = "layak_ditemukan_pencarian_belum_lengkap"
        else:
            search_status = "pencarian_belum_lengkap"
    else:
        if ranked_feasible:
            search_status = "layak_ditemukan"
        elif uncertain:
            search_status = "belum_dapat_dipastikan"
        else:
            search_status = "tidak_ada_paket_layak"

    conflict_summary = None
    if not ranked_feasible:
        conflict_summary = summarize_conflicts_and_proposals(infeasible, uncertain, request)

    return {
        "schema_version": "0.1",
        "request_id": request["request_id"],
        "dataset_kind": kb.get("metadata", {}).get("dataset_kind"),
        "total_candidates": total_candidates,
        "evaluated_count": len(evaluated),
        "search_complete": search_complete,
        "search_status": search_status,
        "ranked_feasible": ranked_feasible,
        "uncertain": uncertain,
        "infeasible": infeasible,
        "conflict_summary": conflict_summary,
    }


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
