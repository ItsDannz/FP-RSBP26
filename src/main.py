"""Program terminal awal; pemilik integrasi: Azhar."""

import argparse
import json
import sys
from itertools import islice
from pathlib import Path

from .data_loader import load_json_object, load_knowledge
from .planner import generate_candidates
from .prolog_bridge import evaluate_candidate


ROOT = Path(__file__).resolve().parents[1]


def main(argv=None):
    parser = argparse.ArgumentParser(description="Starter Tourism Knowledge Recommender")
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--demo", action="store_true", help="Tampilkan hitungan acuan simulasi")
    mode.add_argument("--list-candidates", action="store_true", help="Tampilkan kandidat urutan")
    mode.add_argument("--evaluate", action="store_true", help="Panggil mesin penalaran setelah tersedia")
    parser.add_argument("--kb", type=Path, default=ROOT / "examples/kb-simulasi.json")
    parser.add_argument("--request", type=Path, default=ROOT / "examples/permintaan.json")
    parser.add_argument("--route", nargs="+", default=["SIM_A", "SIM_B"])
    args = parser.parse_args(argv)
    try:
        if args.demo:
            result = load_json_object(ROOT / "examples/hasil-diharapkan.json")
            print("CONTOH HITUNGAN SIMULASI — belum merupakan hasil inferensi program.")
            print(json.dumps(result, ensure_ascii=False, indent=2))
            return 0
        if not (args.list_candidates or args.evaluate):
            parser.print_help()
            return 0
        kb = load_knowledge(args.kb)
        request = load_json_object(args.request)
        if args.list_candidates:
            ids = [row["id"] for row in kb["destinations"]]
            candidates = generate_candidates(ids, request["destination_count"])
            print("Kandidat urutan — kelayakan belum diperiksa (maksimal 10 ditampilkan):")
            for route in islice(candidates, 10):
                print(" → ".join(route))
            return 0
        result = evaluate_candidate(kb, request, args.route)
        print(json.dumps(result, ensure_ascii=False, indent=2))
        return 0
    except (OSError, ValueError, KeyError, NotImplementedError) as error:
        print(f"Program: {error}", file=sys.stderr)
        return 2


if __name__ == "__main__":
    raise SystemExit(main())
