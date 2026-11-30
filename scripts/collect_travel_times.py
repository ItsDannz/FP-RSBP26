"""Pengambilan estimasi waktu perjalanan berarah melalui OSRM; pemilik: Azhar.

Mengikuti model-data.md dan petunjuk-pengerjaan.md:
- Koordinat disimpan di KB sebagai (latitude, longitude), lalu diubah ke urutan
  longitude,latitude pada adaptor OSRM.
- Pembulatan durasi detik ke menit menggunakan pembulatan ke atas (math.ceil) secara konsisten.
- Menyimpan estimasi berarah (origin_id -> destination_id), moda, sumber, dan tanggal pengambilan.
- Membedakan lokasi dengan koordinat belum diketahui (status='unknown', duration_min=null)
  dari rute yang tidak dapat dijangkau menurut OSRM (status='unreachable', duration_min=null).
  Tidak mengisi durasi 0 untuk data yang belum diketahui atau gagal diambil.
"""

import argparse
from datetime import datetime, timezone
import json
import math
from pathlib import Path
import shutil
import subprocess
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen
from urllib.parse import urlsplit

from src.data_loader import load_json_object, validate_knowledge


DEFAULT_OSRM_BASE_URL = "https://router.project-osrm.org"
MODE_TO_OSRM_PROFILE = {
    "mobil": "driving",
}


def seconds_to_ceil_minutes(seconds):
    """Konversi detik OSRM ke integer menit dengan pembulatan ke atas secara konsisten."""
    if seconds is None or isinstance(seconds, bool) or not isinstance(seconds, (int, float)):
        raise ValueError(f"Durasi detik tidak sah: {seconds!r}")
    if not math.isfinite(seconds) or seconds < 0:
        raise ValueError(f"Durasi detik tidak boleh negatif: {seconds!r}")
    return int(math.ceil(float(seconds) / 60.0))


def has_valid_coordinates(location):
    """Periksa apakah rekaman lokasi memiliki latitude dan longitude numerik yang sah."""
    if not isinstance(location, dict):
        return False
    lat = location.get("latitude")
    lon = location.get("longitude")
    if lat is None or lon is None or isinstance(lat, bool) or isinstance(lon, bool):
        return False
    if not isinstance(lat, (int, float)) or not isinstance(lon, (int, float)):
        return False
    return -90.0 <= float(lat) <= 90.0 and -180.0 <= float(lon) <= 180.0


def format_osrm_coordinate(location):
    """Format rekaman lokasi menjadi string 'longitude,latitude' untuk endpoint OSRM."""
    if not has_valid_coordinates(location):
        raise ValueError(f"Lokasi {location.get('id')!r} belum memiliki koordinat terverifikasi.")
    lon = float(location["longitude"])
    lat = float(location["latitude"])
    return f"{lon:.6f},{lat:.6f}"


def build_osrm_table_url(locations, *, base_url=DEFAULT_OSRM_BASE_URL, mode="mobil"):
    """Bangun URL OSRM Table API untuk daftar lokasi yang memiliki koordinat valid."""
    if mode not in MODE_TO_OSRM_PROFILE:
        raise ValueError(f"Moda {mode!r} belum didukung pada adaptor OSRM versi awal.")
    profile = MODE_TO_OSRM_PROFILE[mode]
    parts = urlsplit(base_url)
    if parts.scheme not in ('http', 'https') or not parts.netloc or parts.query or parts.fragment:
        raise ValueError('Endpoint OSRM harus berupa URL HTTP(S) tanpa query/fragment.')
    coord_part = ";".join(format_osrm_coordinate(loc) for loc in locations)
    clean_base = base_url.rstrip("/")
    return f"{clean_base}/table/v1/{profile}/{coord_part}?annotations=duration"


def fetch_osrm_table(locations, *, base_url=DEFAULT_OSRM_BASE_URL, mode="mobil", timeout_sec=15, opener=urlopen):
    """Panggil endpoint OSRM Table API dan kembalikan matriks durasi (detik)."""
    url = build_osrm_table_url(locations, base_url=base_url, mode=mode)
    req = Request(url, headers={"User-Agent": "FP-RSBP26-TourismRecommender/0.1"})
    payload = None
    try:
        with opener(req, timeout=timeout_sec) as response:
            payload = json.loads(response.read().decode("utf-8"))
    except URLError as exc:
        curl_bin = shutil.which("curl.exe") or shutil.which("curl")
        if opener is urlopen and curl_bin:
            completed = subprocess.run(
                [curl_bin, "-sL", "--max-time", str(timeout_sec), url],
                capture_output=True,
                text=True,
                encoding="utf-8",
                check=False,
            )
            if completed.returncode == 0 and completed.stdout.strip():
                payload = json.loads(completed.stdout)
            else:
                raise exc
        else:
            raise
    if not isinstance(payload, dict) or payload.get("code") != "Ok":
        raise RuntimeError(f"Respons OSRM tidak berhasil: {payload!r}")
    durations = payload.get("durations")
    if not isinstance(durations, list) or len(durations) != len(locations):
        raise RuntimeError("Matriks durations dari OSRM tidak sesuai dengan jumlah lokasi.")
    if payload.get('fallback_speed_cells'):
        raise RuntimeError('Estimasi garis lurus tidak digunakan sebagai durasi rute jalan.')
    for row in durations:
        if not isinstance(row, list) or len(row) != len(locations):
            raise RuntimeError('Jumlah kolom matriks OSRM tidak sesuai.')
        for value in row:
            if value is not None:
                seconds_to_ceil_minutes(value)
    return url, durations


def collect_directed_travel_times(
    kb,
    *,
    mode="mobil",
    base_url=DEFAULT_OSRM_BASE_URL,
    source_id=None,
    retrieved_at=None,
    dry_run=False,
    opener=urlopen,
):
    """Susun daftar rekaman travel_times berarah untuk seluruh pasangan lokasi berbeda di KB.

    - Jika salah satu lokasi belum memiliki koordinat (latitude/longitude bernilai null),
      rekaman dibuat dengan status='unknown' dan duration_min=None (bukan 0).
    - Jika dry_run=True atau permintaan jaringan OSRM gagal, pasangan berkoordinat yang
      belum punya hasil OSRM dicatat sebagai status='unknown' dan duration_min=None.
    - Jika OSRM mengembalikan null pada sel matriks (rute tidak ditemukan), rekaman dicatat
      dengan status='unreachable' dan duration_min=None.
    """
    validate_knowledge(kb)
    if mode not in MODE_TO_OSRM_PROFILE:
        raise ValueError(f'Moda {mode} belum didukung OSRM.')
    locations = kb.get("locations", [])
    valid_locs = [loc for loc in locations if has_valid_coordinates(loc)]
    valid_index = {loc["id"]: idx for idx, loc in enumerate(valid_locs)}

    durations_matrix = None
    osrm_url = f"{base_url.rstrip('/')}/table/v1/{MODE_TO_OSRM_PROFILE.get(mode, 'driving')}"
    network_note = "Estimasi waktu tempuh berarah dari OSRM Table API (pembulatan detik ke menit ke atas)."

    if len(valid_locs) >= 2 and not dry_run:
        try:
            osrm_url, durations_matrix = fetch_osrm_table(
                valid_locs, base_url=base_url, mode=mode, opener=opener
            )
        except (HTTPError, URLError, TimeoutError, OSError, RuntimeError, ValueError) as exc:
            durations_matrix = None
            network_note = f"OSRM belum dapat dihubungi ({exc}); status perjalanan dicatat sebagai unknown."
    elif dry_run:
        network_note = "Mode dry-run (tanpa pemanggilan jaringan OSRM); waktu tempuh dicatat sebagai unknown."

    instant = datetime.now(timezone.utc)
    source_id = source_id or 'SRC_OSRM_' + instant.strftime('%Y%m%dT%H%M%S%f')
    today_str = retrieved_at or instant.isoformat()
    source_record = {
        "id": source_id,
        "kind": "estimasi",
        "url": osrm_url,
        "retrieved_at": today_str,
        "verification_status": "estimasi_osrm" if durations_matrix is not None else "belum_diambil",
        "notes": network_note + ' Moda mobil; tanpa kemacetan langsung. Titik akses perlu diverifikasi.',
    }

    travel_records = []
    for origin in locations:
        orig_id = origin["id"]
        for dest in locations:
            dest_id = dest["id"]
            if orig_id == dest_id:
                continue
            rec_id = f"TT_OSRM_{mode}_{orig_id}_{dest_id}"
            if orig_id in valid_index and dest_id in valid_index and durations_matrix is not None:
                raw_sec = durations_matrix[valid_index[orig_id]][valid_index[dest_id]]
                if raw_sec is None:
                    status = "unreachable"
                    duration_min = None
                else:
                    status = "estimated"
                    duration_min = seconds_to_ceil_minutes(raw_sec)
            else:
                status = "unknown"
                duration_min = None

            travel_records.append(
                {
                    "id": rec_id,
                    "origin_id": orig_id,
                    "destination_id": dest_id,
                    "mode": mode,
                    "status": status,
                    "duration_min": duration_min,
                    "source_ids": [source_id],
                }
            )

    return source_record, travel_records


def update_kb_with_travel_times(kb, source_record, travel_records):
    """Gabungkan sumber OSRM dan daftar travel_times baru ke salinan struktur KB."""
    import copy

    updated = copy.deepcopy(kb)
    validate_knowledge(kb)
    same_source = [s for s in updated['sources'] if s['id'] == source_record['id']]
    if same_source and same_source != [source_record]:
        raise ValueError('ID sumber OSRM sudah dipakai dengan metadata berbeda; gunakan ID baru.')
    rows = updated['travel_times']
    incoming = set()
    for record in travel_records:
        pair = (record['origin_id'], record['destination_id'], record['mode'])
        if pair in incoming:
            raise ValueError('Hasil OSRM memuat pasangan rute ganda.')
        incoming.add(pair)
        previous = [r for r in rows if (r['origin_id'],r['destination_id'],r['mode']) == pair]
        if record['status'] == 'unknown' and any(r['status'] != 'unknown' for r in previous):
            continue
        rows = [r for r in rows if (r['origin_id'],r['destination_id'],r['mode']) != pair]
        rows.append(dict(record))
    updated['travel_times'] = rows
    if not same_source and any(source_record['id'] in r['source_ids'] for r in rows):
        updated['sources'].append(source_record)
    validate_knowledge(updated)
    return updated


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--kb", type=Path, default=Path("data/kb-nyata.json"), help="Berkas JSON KB masukan")
    parser.add_argument(
        "--output",
        type=Path,
        default=None,
        help="Simpan hasil matriks perjalanan ke berkas JSON (gunakan --write-kb untuk memperbarui berkas --kb)",
    )
    parser.add_argument(
        "--write-kb",
        action="store_true",
        help="Tulis langsung pembaruan travel_times dan sumber OSRM ke berkas --kb",
    )
    parser.add_argument("--mode", default="mobil", help="Moda transportasi (default: mobil)")
    parser.add_argument("--base-url", default=DEFAULT_OSRM_BASE_URL, help="Endpoint dasar OSRM")
    parser.add_argument("--source-id", default=None, help="ID sumber unik; default memakai waktu pengambilan")
    parser.add_argument("--travel-output", type=Path, help="Simpan bundle sources dan travel_times untuk Faqih")
    parser.add_argument("--retrieved-at", default=None, help="Tanggal pengambilan YYYY-MM-DD")
    parser.add_argument(
        "--dry-run",
        action="store_true",
        help="Bentuk kerangka travel_times berstatus unknown tanpa memanggil jaringan OSRM",
    )
    args = parser.parse_args(argv)

    kb = load_json_object(args.kb)
    source_record, travel_records = collect_directed_travel_times(
        kb,
        mode=args.mode,
        base_url=args.base_url,
        source_id=args.source_id,
        retrieved_at=args.retrieved_at,
        dry_run=args.dry_run,
    )

    if args.write_kb and args.output:
        parser.error('Pilih --write-kb atau --output.')
    updated_kb = update_kb_with_travel_times(kb, source_record, travel_records)
    if args.write_kb or args.output:
        target_path = args.output if args.output is not None else args.kb
        target_path.parent.mkdir(parents=True, exist_ok=True)
        target_path.write_text(json.dumps(updated_kb, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        print(f"KB dengan {len(updated_kb['travel_times'])} rekaman perjalanan disimpan ke {target_path}")
    else:
        preview = {
            "source": source_record,
            "travel_times_count": len(travel_records),
            "travel_times": travel_records,
        }
        print(json.dumps(preview, ensure_ascii=False, indent=2))
    if args.travel_output:
        records = [r for r in updated_kb['travel_times'] if r['mode'] == args.mode]
        used = {sid for r in records for sid in r['source_ids']}
        bundle = {'sources': [s for s in updated_kb['sources'] if s['id'] in used], 'travel_times': records}
        args.travel_output.parent.mkdir(parents=True, exist_ok=True)
        args.travel_output.write_text(json.dumps(bundle, ensure_ascii=False, indent=2, allow_nan=False) + '\n',encoding='utf-8')
        print(f'Bundle perjalanan disimpan ke {args.travel_output}')
    if source_record['verification_status'] == 'belum_diambil':
        print(source_record['notes'])
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
