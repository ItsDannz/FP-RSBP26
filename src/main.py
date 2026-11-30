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
from .prolog_bridge import evaluate_candidate, filter_destinations
from .presentation import (format_minutes, format_rupiah, format_candidate_explanation,
                           present_results, present_destination_results)


ROOT = Path(__file__).resolve().parents[1]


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
    mode.add_argument("--filter-destinations", action="store_true", help="Saring destinasi tunggal untuk CQ1/CQ2, tanpa perjalanan")
    parser.add_argument("--categories", nargs="*", default=[], help="Kategori filter destinasi; cocok sedikitnya satu")
    parser.add_argument("--verbose", action="store_true", help="Tampilkan seluruh kandidat, jejak aturan, dan sumber pada keluaran teks")
    parser.add_argument("--top", type=int, default=3, help="Jumlah paket layak yang ditampilkan; tidak membatasi pencarian")
    mode.add_argument(
        "--plan",
        "--recommend",
        dest="plan",
        action="store_true",
        help="Evaluasi kandidat urutan, urutkan paket layak, dan tampilkan penjelasan",
    )
    parser.add_argument("--kb", type=Path, default=ROOT / "examples/kb-simulasi.json")
    parser.add_argument("--request", type=Path, default=None)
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
        if args.top < 1:
            raise ValueError("--top harus minimal 1.")
        if args.categories and not args.filter_destinations:
            raise ValueError("--categories digunakan bersama --filter-destinations; kategori wajib paket diatur pada request.")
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

        if not (args.list_candidates or args.evaluate or args.plan or args.filter_destinations):
            parser.print_help()
            return 0

        kb = load_knowledge(args.kb)
        request_path = args.request or (ROOT / "data/permintaan-nyata.json"
            if kb.get("metadata", {}).get("dataset_kind") == "nyata" else ROOT / "examples/permintaan.json")
        request = load_request(request_path, kb=kb)
        if args.filter_destinations:
            report = filter_destinations(kb, request, categories=args.categories)
            if args.output:
                save_output_artifact(report, args.output, kb=kb, request=request)
            if args.format == "text":
                print(present_destination_results(report, kb, verbose=args.verbose))
            else:
                print(json.dumps(report, ensure_ascii=False, indent=2))
            return 0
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
            print(present_results(report, kb=kb, verbose=args.verbose, top=args.top))
        else:
            print(json.dumps(report, ensure_ascii=False, indent=2))
        return 0
    except (OSError, ValueError, KeyError, NotImplementedError, RuntimeError) as error:
        print(f"Program: {error}", file=sys.stderr)
        return 2


if __name__ == "__main__":
    raise SystemExit(main())
