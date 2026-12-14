"""Ukur waktu pencarian paket pada KB nyata; bukan tes kelulusan."""
import argparse
import json
import statistics
import time
from pathlib import Path

from src.data_loader import load_knowledge, load_request
from src.planner import plan_packages

ROOT = Path(__file__).resolve().parents[1]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--kb", type=Path, default=ROOT / "data/kb-nyata.json")
    parser.add_argument("--request", type=Path, default=ROOT / "data/permintaan-portal.json")
    parser.add_argument("--repeat", type=int, default=3)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()

    kb = load_knowledge(args.kb)
    request = load_request(args.request, kb)
    durations = []
    report = None
    for _ in range(max(args.repeat, 1)):
        started = time.perf_counter()
        report = plan_packages(kb, request)
        durations.append(time.perf_counter() - started)

    result = {
        "kb": str(args.kb),
        "request": str(args.request),
        "destinations": len(kb["destinations"]),
        "evaluated_count": report["evaluated_count"],
        "ranked_feasible": len(report["ranked_feasible"]),
        "conditional_feasible": len(report["conditional_feasible"]),
        "uncertain": len(report["uncertain"]),
        "infeasible": len(report["infeasible"]),
        "seconds_min": round(min(durations), 3),
        "seconds_median": round(statistics.median(durations), 3),
        "seconds_max": round(max(durations), 3),
    }
    text = json.dumps(result, ensure_ascii=False, indent=2)
    if args.output:
        args.output.write_text(text + "\n")
    print(text)


if __name__ == "__main__":
    main()
