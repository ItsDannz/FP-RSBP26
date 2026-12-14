"""Crawler jadwal portal resmi untuk jendela H+1 sampai H+7.

Contoh pemakaian:
    python -m scripts.crawl_schedules --reference-date 2026-12-15

Script mengambil jadwal bertanggal untuk destinasi portal DEST001-DEST013,
menyimpan respons mentah + metadata, memperbarui data/kb-nyata.json, dan
menulis laporan verifikasi. Destinasi non-portal memakai pola jadwal
mingguan/harian yang sudah berlaku mulai 2026-12-01.
"""
import argparse
import hashlib
import json
import time
import urllib.error
import urllib.request
from datetime import date, datetime, timedelta
from pathlib import Path
from zoneinfo import ZoneInfo

ROOT = Path(__file__).resolve().parents[1]
API_BASE = "https://tiketwisata.surabaya.go.id/api/destination/{api_id}/daily-shifts/{yyyymmdd}"
PORTAL_BASIS = "portal_reservasi_bertanggal"


def sha256(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def now_iso():
    return datetime.now(ZoneInfo("Asia/Jakarta")).replace(microsecond=0).isoformat()


def parse_windows(shifts):
    windows = []
    for shift in shifts or []:
        status = shift.get("status") or {}
        if not status.get("is_open"):
            continue
        labels = str(shift.get("time") or "").split(" - ")
        if len(labels) != 2:
            continue
        start, end = labels
        try:
            open_min = int(start[:2]) * 60 + int(start[3:5])
            close_min = int(end[:2]) * 60 + int(end[3:5])
        except (ValueError, IndexError):
            continue
        if 0 <= open_min < close_min <= 1440:
            windows.append({"open_min": open_min, "close_min": close_min})
    return windows


def parse_response(payload):
    rc = payload.get("rc")
    data = payload.get("data") if isinstance(payload.get("data"), dict) else None
    if rc != "SUCCESS" or not data:
        return {
            "rc": rc,
            "status": None,
            "windows": [],
            "complete": False,
            "message": payload.get("message"),
            "ticket_sales_status": None,
            "verification_notes": "Respons API tidak memuat sesi bertanggal yang dapat dipakai.",
        }
    status = data.get("status") or {}
    is_open = status.get("is_open")
    shifts = data.get("shifts") or []
    windows = parse_windows(shifts)
    ticket_sales = {
        "name": status.get("name"),
        "label": status.get("label"),
        "message": status.get("message"),
        "is_open": is_open,
    }
    if is_open is True:
        return {
            "rc": rc,
            "status": "open",
            "windows": windows,
            "complete": True,
            "message": payload.get("message"),
            "ticket_sales_status": ticket_sales,
            "verification_notes": None,
        }
    if windows:
        return {
            "rc": rc,
            "status": None,
            "windows": [],
            "complete": False,
            "message": payload.get("message"),
            "ticket_sales_status": ticket_sales,
            "verification_notes": (
                "Tiket online sementara tutup tetapi sesi kunjungan masih ditampilkan buka. "
                "Ketersediaan perlu dikonfirmasi sebelum dinyatakan layak/tutup."
            ),
        }
    return {
        "rc": rc,
        "status": "closed",
        "windows": [],
        "complete": True,
        "message": payload.get("message"),
        "ticket_sales_status": ticket_sales,
        "verification_notes": None,
    }


def combine_responses(parsed, source_ids):
    statuses = [item["status"] for item in parsed]
    if any(item["rc"] != "SUCCESS" or not item["complete"] and item["status"] is None for item in parsed):
        if all(item["status"] is None for item in parsed) and all(item["verification_notes"] for item in parsed):
            pass
        else:
            messages = []
            for item in parsed:
                message = (item.get("ticket_sales_status") or {}).get("message")
                if message and message not in messages:
                    messages.append(message)
            return {
                "status": None,
                "windows": [],
                "complete": False,
                "source_ids": source_ids,
                "verification_notes": "Sebagian respons API tidak tersedia atau tidak konsisten.",
                "portal_status_messages": messages,
                "ticket_sales_status": [
                    {"source_id": sid, "status": item.get("ticket_sales_status")}
                    for sid, item in zip(source_ids, parsed)
                ],
            }
    if all(status == "open" for status in statuses):
        windows = []
        for item in parsed:
            for window in item["windows"]:
                if window not in windows:
                    windows.append(window)
        windows.sort(key=lambda window: (window["open_min"], window["close_min"]))
        return {
            "status": "open",
            "windows": windows,
            "complete": True,
            "source_ids": source_ids,
            "ticket_sales_status": [
                {"source_id": sid, "status": item.get("ticket_sales_status")}
                for sid, item in zip(source_ids, parsed)
            ],
        }
    if all(status == "closed" for status in statuses):
        return {
            "status": "closed",
            "windows": [],
            "complete": True,
            "source_ids": source_ids,
            "ticket_sales_status": [
                {"source_id": sid, "status": item.get("ticket_sales_status")}
                for sid, item in zip(source_ids, parsed)
            ],
        }
    if all(status is None for status in statuses):
        messages = []
        for item in parsed:
            message = (item.get("ticket_sales_status") or {}).get("message")
            if message and message not in messages:
                messages.append(message)
        return {
            "status": None,
            "windows": [],
            "complete": False,
            "source_ids": source_ids,
            "verification_notes": parsed[0].get("verification_notes"),
            "portal_status_messages": messages,
            "ticket_sales_status": [
                {"source_id": sid, "status": item.get("ticket_sales_status")}
                for sid, item in zip(source_ids, parsed)
            ],
        }
    return {
        "status": None,
        "windows": [],
        "complete": False,
        "source_ids": source_ids,
        "verification_notes": "Status antarentri tiket tidak konsisten.",
        "ticket_sales_status": [
            {"source_id": sid, "status": item.get("ticket_sales_status")}
            for sid, item in zip(source_ids, parsed)
        ],
    }


def fetch_json(url, timeout=30, retries=2):
    last_error = None
    for attempt in range(retries + 1):
        try:
            request = urllib.request.Request(url, headers={"User-Agent": "fp-rsbp-schedule-crawler/1.0"})
            with urllib.request.urlopen(request, timeout=timeout) as response:
                raw = response.read()
                return raw, response.status, response.headers.get("Content-Type", "application/json")
        except (urllib.error.URLError, TimeoutError) as exc:
            last_error = exc
            if attempt < retries:
                time.sleep(1.5 * (attempt + 1))
    raise RuntimeError(f"Gagal mengambil {url}: {last_error}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--reference-date", type=date.fromisoformat,
                        default=datetime.now(ZoneInfo("Asia/Jakarta")).date(),
                        help="Tanggal acuan; jendela = besok sampai +days (default hari ini WIB).")
    parser.add_argument("--days", type=int, default=7)
    parser.add_argument("--delay", type=float, default=0.25)
    parser.add_argument("--kb", type=Path, default=ROOT / "data/kb-nyata.json")
    parser.add_argument("--catalog", type=Path, default=ROOT / "data/katalog-portal.json")
    args = parser.parse_args()
    if args.days < 1:
        raise SystemExit("--days harus >= 1")

    start = args.reference_date + timedelta(days=1)
    end = args.reference_date + timedelta(days=args.days)
    dates = [start + timedelta(days=offset) for offset in range(args.days)]
    run_date = args.reference_date.isoformat()
    retrieved_at = now_iso()

    kb = json.loads(args.kb.read_text())
    catalog = json.loads(args.catalog.read_text())
    sources = {row["id"]: row for row in kb["sources"]}
    entries_by_dest = {}
    for entry in catalog.get("entries", []):
        entries_by_dest.setdefault(entry["destination_id"], []).append(entry)

    raw_dir = ROOT / "data" / "raw" / f"crawl-schedules-{run_date}"
    raw_dir.mkdir(parents=True, exist_ok=True)
    results = []
    for day in dates:
        yyyymmdd = day.strftime("%Y%m%d")
        for dest_id in sorted(entries_by_dest):
            parsed_items = []
            source_ids = []
            for entry in entries_by_dest[dest_id]:
                api_id = entry["api_id"]
                url = API_BASE.format(api_id=api_id, yyyymmdd=yyyymmdd)
                raw, status, content_type = fetch_json(url)
                raw_file = raw_dir / f"PORTAL_{api_id}_{yyyymmdd}.json"
                raw_file.write_bytes(raw)
                digest = sha256(raw_file)
                metadata = {
                    "url": url,
                    "retrieved_at": retrieved_at,
                    "status": status,
                    "content_type": content_type,
                    "sha256": digest,
                    "size_bytes": raw_file.stat().st_size,
                }
                Path(str(raw_file) + ".metadata.json").write_text(
                    json.dumps(metadata, ensure_ascii=False, indent=2) + "\n"
                )
                payload = json.loads(raw)
                parsed = parse_response(payload)
                parsed_items.append(parsed)
                source_id = f"SRC_PORTAL_CRAWL_{run_date.replace('-', '')}_{api_id}_{yyyymmdd}"
                source_ids.append(source_id)
                source_record = {
                    "id": source_id,
                    "kind": "resmi",
                    "url": url,
                    "retrieved_at": retrieved_at,
                    "verification_status": (
                        "terverifikasi_api_bertanggal" if payload.get("rc") == "SUCCESS"
                        else "tanggal_tidak_tersedia_di_api"
                    ),
                    "notes": (
                        f"Respons crawler sesi {entry['name']} tanggal {day.isoformat()}; "
                        f"rc={payload.get('rc')}. HTTP 200 belum membuktikan sesi tersedia."
                    ),
                    "local_file": raw_file.relative_to(ROOT / "data").as_posix(),
                    "sha256": digest,
                }
                sources[source_id] = source_record
                # update catalog session_responses for visibility
                response_rows = entry.setdefault("session_responses", [])
                row = next((r for r in response_rows if r.get("date") == day.isoformat()), None)
                summary = {
                    "date": day.isoformat(),
                    "source_id": source_id,
                    "rc": payload.get("rc"),
                    "available": bool(((payload.get("data") or {}).get("status") or {}).get("is_open")),
                    "message": payload.get("message"),
                }
                if row is None:
                    response_rows.append(summary)
                else:
                    row.update(summary)
                time.sleep(args.delay)
            combined = combine_responses(parsed_items, source_ids)
            schedule_id = f"SCH_{dest_id}_{yyyymmdd}"
            schedule = {
                "id": schedule_id,
                "destination_id": dest_id,
                "date": day.isoformat(),
                "day_of_week": None,
                "valid_from": None,
                "valid_until": None,
                "status": combined["status"],
                "windows": combined["windows"],
                "complete": combined["complete"],
                "source_ids": combined["source_ids"],
                "status_basis": PORTAL_BASIS,
            }
            for optional in ("verification_notes", "portal_status_messages", "ticket_sales_status"):
                if combined.get(optional):
                    schedule[optional] = combined[optional]
            # replace any dated portal schedule for this destination/date
            kb["schedules"] = [
                row for row in kb["schedules"]
                if not (row["destination_id"] == dest_id and row.get("date") == day.isoformat()
                        and row.get("status_basis") == PORTAL_BASIS)
            ]
            kb["schedules"].append(schedule)
            results.append({
                "date": day.isoformat(),
                "destination_id": dest_id,
                "schedule_id": schedule_id,
                "status": combined["status"],
                "windows": combined["windows"],
                "source_ids": combined["source_ids"],
            })

    kb["sources"] = list(sources.values())
    report_path = ROOT / "data" / "verification" / f"schedule-crawl-{run_date}.json"
    report = {
        "report_id": f"schedule-crawl-{run_date}",
        "crawled_at": retrieved_at,
        "reference_date": args.reference_date.isoformat(),
        "window": {"from": start.isoformat(), "to": end.isoformat(), "days": args.days},
        "scope": "DEST001-DEST013 portal; destinasi non-portal memakai pola mingguan/harian yang sudah berlaku.",
        "summary": {
            "portal_destinations": len(entries_by_dest),
            "dates": len(dates),
            "schedules_written": len(results),
            "open": sum(1 for row in results if row["status"] == "open"),
            "closed": sum(1 for row in results if row["status"] == "closed"),
            "unknown": sum(1 for row in results if row["status"] is None),
            "raw_files": len([p for p in raw_dir.glob("*.json") if not p.name.endswith(".metadata.json")]),
        },
        "results": results,
    }
    report_path.write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n")
    kb.setdefault("metadata", {})["schedule_window"] = {
        "from": start.isoformat(),
        "to": end.isoformat(),
        "days": args.days,
        "reference_date": args.reference_date.isoformat(),
        "crawled_at": retrieved_at,
        "crawler_report": f"verification/schedule-crawl-{run_date}.json",
    }
    args.kb.write_text(json.dumps(kb, ensure_ascii=False, indent=2) + "\n")
    args.catalog.write_text(json.dumps(catalog, ensure_ascii=False, indent=2) + "\n")
    print(json.dumps(report["summary"], ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
