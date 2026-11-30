"""Program terminal utama dan penyajian hasil; pemilik integrasi: Azhar.

Menyediakan antarmuka baris perintah (CLI) untuk:
- --demo: Menampilkan contoh hitungan acuan simulasi (dengan penanda eksplisit bukan hasil inferensi).
- --list-candidates: Membentuk dan menampilkan kandidat urutan destinasi beserta status kelengkapan daftar.
- --evaluate: Menilai satu urutan destinasi (--route) melalui mesin penalaran dan menampilkan penjelasan.
- --plan / --recommend: Menjalankan alur penuh (permintaan -> kandidat -> evaluasi -> perankingan -> tampilan).
- --output: Menyimpan hasil rekomendasi JSON ke berkas (mis. output/hasil-rekomendasi.json).
"""

import argparse
import json
from pathlib import Path
import sys

from .data_loader import (
    load_json_object,
    load_knowledge,
    load_request,
    load_travel_times,
)
from .planner import generate_candidates, plan_packages
from .prolog_bridge import evaluate_candidate


ROOT = Path(__file__).resolve().parents[1]


def format_minutes(minutes):
    """Format integer menit sejak 00.00 menjadi HH.MM (mis. 695 -> '11.35')."""
    if minutes is None or isinstance(minutes, bool) or not isinstance(minutes, int):
        return "belum diketahui"
    hours, mins = divmod(minutes, 60)
    return f"{hours:02d}.{mins:02d} (menit {minutes})"


def format_rupiah(amount_rp):
    """Format integer rupiah menjadi string RpX.XXX tanpa mengarang angka bila null."""
    if amount_rp is None or isinstance(amount_rp, bool) or not isinstance(amount_rp, int):
        return "belum diketahui"
    formatted = f"{amount_rp:,}".replace(",", ".")
    return f"Rp{formatted}"


def format_candidate_explanation(result, kb=None, *, is_reference_example=False):
    """Susun tampilan terminal yang dapat dibaca dan ditelusuri untuk satu hasil kandidat."""
    dest_names = {}
    loc_names = {}
    if isinstance(kb, dict):
        dest_names = {d["id"]: d.get("name", d["id"]) for d in kb.get("destinations", [])}
        loc_names = {l["id"]: l.get("name", l["id"]) for l in kb.get("locations", [])}

    lines = []
    if is_reference_example or result.get("example_kind") == "hasil_hitungan_acuan_simulasi":
        lines.append("=" * 72)
        lines.append("CONTOH HITUNGAN SIMULASI — belum merupakan hasil inferensi program.")
        lines.append("=" * 72)

    route = result.get("route", [])
    route_display = " → ".join(
        f"{dest_id} ({dest_names[dest_id]})" if dest_id in dest_names else str(dest_id)
        for dest_id in route
    )
    lines.append(f"Permintaan       : {result.get('request_id', '-')}")
    lines.append(f"Urutan Destinasi : {route_display}")
    lines.append(f"Status Kelayakan : {result.get('status', '-')}")
    lines.append(f"Total Tiket      : {format_rupiah(result.get('ticket_total_rp'))}")
    lines.append(f"Waktu Tiba Akhir : {format_minutes(result.get('finish_min'))}")
    pref_score = result.get("preference_score")
    lines.append(
        f"Skor Preferensi  : {pref_score if pref_score is not None else 'tidak dinilai / belum tersedia'}"
    )

    legs = result.get("legs", [])
    if legs:
        lines.append("\nPerjalanan Antar Lokasi (Legs):")
        for idx, leg in enumerate(legs, start=1):
            orig = leg.get("origin_id", "?")
            dest = leg.get("destination_id", "?")
            orig_label = f"{orig} ({loc_names[orig]})" if orig in loc_names else orig
            dest_label = f"{dest} ({loc_names[dest]})" if dest in loc_names else dest
            dur = leg.get("duration_min")
            dur_str = f"{dur} menit" if isinstance(dur, int) else "belum diketahui"
            fact_id = leg.get("travel_fact_id") or "-"
            lines.append(f"  {idx}. {orig_label} → {dest_label}: {dur_str} [fakta: {fact_id}]")

    visits = result.get("visits", [])
    if visits:
        lines.append("\nJadwal & Biaya Kunjungan:")
        for idx, visit in enumerate(visits, start=1):
            did = visit.get("destination_id", "?")
            dlabel = f"{did} ({dest_names[did]})" if did in dest_names else did
            arr = format_minutes(visit.get("arrival_min"))
            wait = visit.get("wait_min")
            wait_str = f"{wait} menit" if isinstance(wait, int) else "belum diketahui"
            start = format_minutes(visit.get("start_min"))
            end = format_minutes(visit.get("end_min"))
            sch_id = visit.get("schedule_id") or "-"
            sub = format_rupiah(visit.get("ticket_subtotal_rp"))
            lines.append(
                f"  {idx}. {dlabel} [jadwal: {sch_id}]\n"
                f"     Tiba: {arr} | Tunggu: {wait_str} | Kunjungan: {start} s.d. {end}\n"
                f"     Subtotal Tiket: {sub}"
            )

    violations = result.get("violations", [])
    if violations:
        lines.append("\nPelanggaran Terbukti (Violations):")
        for viol in violations:
            rid = viol.get("rule_id", "-")
            msg = viol.get("message") or viol.get("reason") or viol.get("calculation") or "-"
            refs = ", ".join(str(r) for r in viol.get("references", [])) or "-"
            lines.append(f"  - [{rid}] {msg} (referensi: {refs})")

    missing = result.get("missing_information", [])
    if missing:
        lines.append("\nInformasi Belum Diketahui / Perlu Verifikasi (Missing Information):")
        for item in missing:
            if isinstance(item, dict):
                obj = item.get("object") or item.get("id") or item.get("reference") or "-"
                attr = item.get("attribute") or item.get("field") or "-"
                reason = item.get("reason") or item.get("message") or "Perlu verifikasi."
                lines.append(f"  - {obj} ({attr}): {reason}")
            else:
                lines.append(f"  - {item}")

    checks = result.get("checks", [])
    if checks:
        lines.append("\nJejak Aturan (Rule Checks):")
        for chk in checks:
            rid = chk.get("rule_id", "-")
            outcome = chk.get("outcome", "-")
            calc = chk.get("calculation", "-")
            refs = ", ".join(str(r) for r in chk.get("references", [])) or "-"
            lines.append(f"  - [{rid}] ({outcome}) {calc} [ref: {refs}]")

    return "\n".join(lines)


def present_results(plan_report, kb=None):
    """Susun keluaran terminal untuk hasil pencarian paket lengkap sesuai kontrak-modul.md."""
    lines = []
    lines.append("=" * 72)
    lines.append(f"HASIL REKOMENDASI PAKET WISATA — Permintaan: {plan_report.get('request_id')}")
    lines.append("=" * 72)
    lines.append(f"Dataset KB          : {plan_report.get('dataset_kind') or 'tidak diketahui'}")
    lines.append(
        f"Kandidat Dievaluasi : {plan_report.get('evaluated_count')} dari {plan_report.get('total_candidates')} kandidat"
    )
    search_complete = plan_report.get("search_complete", True)
    lines.append(
        f"Kelengkapan Ruang   : {'Lengkap' if search_complete else 'PENCARIAN BELUM LENGKAP (dibatasi)'}"
    )
    lines.append(f"Status Pencarian    : {plan_report.get('search_status')}")

    feasible = plan_report.get("ranked_feasible", [])
    uncertain = plan_report.get("uncertain", [])
    infeasible = plan_report.get("infeasible", [])

    lines.append(
        f"Ringkasan Kandidat  : {len(feasible)} layak, {len(uncertain)} belum dapat dipastikan, {len(infeasible)} tidak layak"
    )

    if feasible:
        lines.append("\n--- PAKET LAYAK (Diurutkan menurut R10: Skor Preferensi, Biaya, Waktu Akhir, Rute) ---")
        for rank, item in enumerate(feasible, start=1):
            lines.append(f"\n[Peringkat #{rank}]")
            lines.append(format_candidate_explanation(item, kb=kb))
    elif uncertain:
        lines.append(
            "\nTidak ditemukan paket yang terbukti layak, namun terdapat kandidat yang BELUM DAPAT DIPASTIKAN "
            "(jangan dianggap mustahil sebelum fakta diverifikasi):"
        )
    else:
        if search_complete:
            lines.append("\nTidak ada paket layak dalam cakupan pencarian lengkap ini.")
        else:
            lines.append("\nBelum ditemukan paket layak pada sebagian kandidat yang diperiksa (pencarian belum lengkap).")

    if uncertain:
        lines.append("\n--- KANDIDAT BELUM DAPAT DIPASTIKAN (Perlu Verifikasi Fakta) ---")
        for idx, item in enumerate(uncertain, start=1):
            lines.append(f"\n[Belum Pasti #{idx}]")
            lines.append(format_candidate_explanation(item, kb=kb))

    conflict_summary = plan_report.get("conflict_summary")
    if conflict_summary:
        violated_rules = conflict_summary.get("violated_rules", {})
        if violated_rules:
            lines.append("\n--- RINGKASAN PENYEBAB KEGAGALAN KANDIDAT ---")
            for rule_id, entries in sorted(violated_rules.items()):
                sample = entries[0]
                route_str = " → ".join(sample.get("route", []))
                lines.append(
                    f"  - Aturan {rule_id} ({len(entries)} kandidat, mis. {route_str}): {sample.get('message')}"
                )
        proposals = conflict_summary.get("proposals", [])
        if proposals:
            lines.append("\n--- USULAN PERUBAHAN (Status: Usulan — Batasan Asli Tidak Diubah Otomatis) ---")
            for prop in proposals:
                lines.append(
                    f"  - [{prop.get('related_rule')}] ({prop.get('attribute')}): {prop.get('suggestion')}"
                )

    return "\n".join(lines)


def save_output_artifact(payload, output_path, *, kb=None, request=None):
    """Simpan hasil rekomendasi/evaluasi JSON ke folder output beserta metadata penelusuran."""
    target = Path(output_path)
    target.parent.mkdir(parents=True, exist_ok=True)
    record = dict(payload)
    if kb is not None and "dataset_kind" not in record:
        record["dataset_kind"] = kb.get("metadata", {}).get("dataset_kind")
    if request is not None and "request_id" not in record:
        record["request_id"] = request.get("request_id")
    target.write_text(json.dumps(record, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    return target


def main(argv=None):
    parser = argparse.ArgumentParser(description="Starter Tourism Knowledge Recommender")
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--demo", action="store_true", help="Tampilkan hitungan acuan simulasi")
    mode.add_argument("--list-candidates", action="store_true", help="Tampilkan kandidat urutan")
    mode.add_argument("--evaluate", action="store_true", help="Nilai satu urutan destinasi melalui mesin penalaran")
    mode.add_argument(
        "--plan",
        "--recommend",
        dest="plan",
        action="store_true",
        help="Evaluasi kandidat urutan, urutkan paket layak, dan tampilkan penjelasan",
    )
    parser.add_argument("--kb", type=Path, default=ROOT / "examples/kb-simulasi.json")
    parser.add_argument("--request", type=Path, default=ROOT / "examples/permintaan.json")
    parser.add_argument("--route", nargs="+", default=["SIM_A", "SIM_B"])
    parser.add_argument(
        "--max-candidates",
        type=int,
        default=None,
        help="Batas tampilan --list-candidates (default: 10) atau batas evaluasi kandidat pada --plan (default: 0/tanpa batas)",
    )
    parser.add_argument(
        "--format",
        choices=("json", "text"),
        default="json",
        help="Format keluaran untuk --demo, --evaluate, dan --plan (default: json)",
    )
    parser.add_argument(
        "--output",
        type=Path,
        default=None,
        help="Simpan keluaran JSON hasil evaluasi atau rekomendasi ke berkas (mis. output/hasil-rekomendasi.json)",
    )
    args = parser.parse_args(argv)
    try:
        if args.demo:
            result = load_json_object(ROOT / "examples/hasil-diharapkan.json")
            kb = load_knowledge(args.kb) if args.kb.is_file() else None
            if args.format == "text":
                print(format_candidate_explanation(result, kb=kb, is_reference_example=True))
            else:
                print("CONTOH HITUNGAN SIMULASI — belum merupakan hasil inferensi program.")
                print(json.dumps(result, ensure_ascii=False, indent=2))
            if args.output:
                save_output_artifact(result, args.output, kb=kb)
            return 0

        if not (args.list_candidates or args.evaluate or args.plan):
            parser.print_help()
            return 0

        kb = load_knowledge(args.kb)
        request = load_request(args.request, kb=kb)
        load_travel_times(kb, mode=request.get("mode"))

        if args.list_candidates:
            ids = [row["id"] for row in kb["destinations"]]
            all_candidates = list(generate_candidates(ids, request["destination_count"]))
            total = len(all_candidates)
            raw_limit = 10 if args.max_candidates is None else args.max_candidates
            limit = None if raw_limit == 0 else raw_limit
            if limit is not None and limit < 0:
                raise ValueError("--max-candidates tidak boleh bernilai negatif.")
            shown = all_candidates if limit is None else all_candidates[:limit]
            print(
                f"Kandidat urutan — kelayakan belum diperiksa (menampilkan {len(shown)} dari {total} kandidat):"
            )
            for route in shown:
                print(" → ".join(route))
            if len(shown) < total:
                print(
                    f"Status daftar: pencarian kandidat dibatasi ({len(shown)}/{total} ditampilkan; gunakan --max-candidates 0 untuk seluruh kandidat)."
                )
            return 0

        if args.evaluate:
            result = evaluate_candidate(kb, request, args.route)
            if args.output:
                save_output_artifact(result, args.output, kb=kb, request=request)
            if args.format == "text":
                print(format_candidate_explanation(result, kb=kb))
            else:
                print(json.dumps(result, ensure_ascii=False, indent=2))
            return 0

        limit = None if args.max_candidates in (None, 0) else args.max_candidates
        report = plan_packages(kb, request, max_candidates=limit)
        if args.output:
            save_output_artifact(report, args.output, kb=kb, request=request)
        if args.format == "text":
            print(present_results(report, kb=kb))
        else:
            print(json.dumps(report, ensure_ascii=False, indent=2))
        return 0
    except (OSError, ValueError, KeyError, NotImplementedError, RuntimeError) as error:
        print(f"Program: {error}", file=sys.stderr)
        return 2


if __name__ == "__main__":
    raise SystemExit(main())
