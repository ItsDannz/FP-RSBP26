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
    request_warnings,
)
from .planner import generate_candidates, plan_packages
from .prolog_bridge import evaluate_candidate, filter_destinations
from .presentation import (format_minutes, format_rupiah, format_candidate_explanation,
                           present_results, present_destination_results)


ROOT = Path(__file__).resolve().parents[1]


def default_request_path(kb):
    """Pilih contoh permintaan yang mencakup KB tanpa mengubah input pengguna.

    Untuk KB nyata, permintaan pengguna (permintaan-nyata.json) tetap dipertahankan
    bila sudah mencakup seluruh destinasi. Jika belum, contoh portal yang lengkap
    dipakai agar demo tidak berakhir "0 layak" hanya karena durasi/pemetaan tarif
    belum diisi. Berkas pengguna tetap dapat dipilih eksplisit melalui --request.
    """
    if kb.get("metadata", {}).get("dataset_kind") != "nyata":
        return ROOT / "examples/permintaan.json"
    user_path = ROOT / "data/permintaan-nyata.json"
    portal_path = ROOT / "data/permintaan-portal.json"
    if not portal_path.is_file():
        return user_path
    if not user_path.is_file():
        return portal_path
    try:
        user_data = load_json_object(user_path)
        if not request_warnings(user_data, kb):
            return user_path
        portal_data = load_json_object(portal_path)
        # Jangan diam-diam mengganti tanggal rencana pengguna. Contoh portal hanya
        # dipakai bila tanggalnya sama; kasus lain mempertahankan input pengguna
        # beserta request_warnings-nya.
        if user_data.get("date") != portal_data.get("date"):
            return user_path
        if not request_warnings(portal_data, kb):
            load_request(portal_path, kb=kb)
            return portal_path
    except (OSError, ValueError):
        pass
    return user_path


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
    parser.add_argument("--route", nargs="+", default=None,
                        help="Urutan destinasi untuk --evaluate, mis. SIM_A SIM_B atau DEST004 DEST007")
    parser.add_argument(
        "--filter-mode",
        choices=("auto", "schedule", "visit"),
        default="auto",
        help=("Mode --filter-destinations: schedule = cek jadwal buka saja (CQ1); "
              "visit = cek kunjungan dengan durasi (CQ2); auto = pilih menurut ketersediaan durasi."),
    )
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
        if args.plan and args.top < 1:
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
        request_path = args.request or default_request_path(kb)
        request = load_request(request_path, kb=kb)
        if args.filter_destinations:
            report = filter_destinations(kb, request, categories=args.categories, mode=args.filter_mode)
            if args.output:
                save_output_artifact(report, args.output, kb=kb, request=request)
            if args.format == "text":
                print(present_destination_results(report, kb, verbose=args.verbose))
            else:
                print(json.dumps(report, ensure_ascii=False, indent=2))
            return 0

        if args.list_candidates:
            ids = [row["id"] for row in kb["destinations"]]
            all_candidates = list(generate_candidates(ids, request["destination_count"]))
            total = len(all_candidates)
            raw_limit = 10 if args.max_candidates is None else args.max_candidates
            limit = None if raw_limit == 0 else raw_limit
            if limit is not None and limit < 0:
                raise ValueError("--max-candidates tidak boleh bernilai negatif.")
            shown = all_candidates if limit is None else all_candidates[:limit]
            payload = {"schema_version": "0.1", "request_id": request["request_id"],
                       "dataset_kind": kb.get("metadata", {}).get("dataset_kind"),
                       "total_candidates": total, "shown_count": len(shown),
                       "limited": len(shown) < total,
                       "routes": [list(route) for route in shown]}
            if args.output:
                save_output_artifact(payload, args.output, kb=kb, request=request)
            if args.format == "json":
                print(json.dumps(payload, ensure_ascii=False, indent=2))
                return 0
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
            if not args.route:
                raise ValueError("--evaluate memerlukan --route, mis. --route SIM_A SIM_B atau --route DEST004 DEST007.")
            for warning in request_warnings(request, kb):
                print(f"Peringatan permintaan: {warning['message']}", file=sys.stderr)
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
