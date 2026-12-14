"""Electronic Check-In / Boarding Pass style PDF generator for SurabayaTrip itineraries.

Generates clean, tourist-friendly A4 multi-page PDFs with:
- Airline/Travel Electronic Check-In Boarding Pass header, pass ref & barcode graphic
- Full schedule summary (date, departure -> return, hubs, visitor count, total ticket)
- Visual Surabaya route map (live OSM street tiles when online + crisp cartographic fallback)
- Chronological itinerary timeline (visit windows, visit durations, travel minutes per leg,
  addresses, categories, verified facilities, ticket subtotals, and practical visit notes)
- Zero technical Prolog/KB IDs or rule jargon.
"""

from __future__ import annotations

from datetime import date as dt_date
import hashlib
import io
import math
import textwrap
from typing import Any
import urllib.request

import matplotlib
matplotlib.use("Agg")
from matplotlib.backends.backend_pdf import PdfPages
from matplotlib.patches import Ellipse, FancyBboxPatch, Rectangle
import matplotlib.pyplot as plt
from PIL import Image

_A4_RATIO = 8.27 / 11.69  # height factor so circles in [0..1] coords are geometrically circular!


def _perfect_circle(ax: plt.Axes, cx: float, cy: float, radius_x: float, **kwargs) -> None:
    ax.add_patch(Ellipse((cx, cy), width=radius_x * 2.0, height=radius_x * 2.0 * _A4_RATIO, **kwargs))

from .service import KnowledgeStore

_TILE_CACHE: dict[tuple[int, int, int], Image.Image | None] = {}

_DAYS_ID = ("Senin", "Selasa", "Rabu", "Kamis", "Jumat", "Sabtu", "Minggu")
_MONTHS_ID = (
    "",
    "Januari",
    "Februari",
    "Maret",
    "April",
    "Mei",
    "Juni",
    "Juli",
    "Agustus",
    "September",
    "Oktober",
    "November",
    "Desember",
)

_CATEGORY_LABELS = {
    "alam": "Alam & Pesisir",
    "budaya": "Budaya & Sejarah",
    "edukasi": "Edukasi",
    "keluarga": "Keluarga",
    "kuliner": "Kuliner",
    "olahraga": "Olahraga",
    "rekreasi": "Rekreasi",
}

_FACILITY_LABELS = {
    "ramah_anak": "Ramah Anak",
    "tempat_ibadah": "Tempat Ibadah",
    "akses_kursi_roda": "Akses Kursi Roda",
    "toilet_disabilitas": "Toilet Disabilitas",
}

_SETTING_LABELS = {
    "indoor": "Indoor",
    "outdoor": "Outdoor",
    "mixed": "Campuran",
}


def _fmt_time(minutes: int | None) -> str:
    if not isinstance(minutes, int):
        return "--.--"
    h = (minutes // 60) % 24
    m = minutes % 60
    return f"{h:02d}.{m:02d}"


def _fmt_duration_hr(minutes: int | None) -> str:
    if not isinstance(minutes, int) or minutes < 0:
        return "-"
    h, m = divmod(minutes, 60)
    if h and m:
        return f"{h} jam {m} mnt"
    if h:
        return f"{h} jam"
    return f"{m} menit"


def _fmt_rupiah(amount: int | None) -> str:
    if amount is None:
        return "Belum pasti"
    if amount == 0:
        return "Gratis (Rp0)"
    return "Rp" + f"{amount:,}".replace(",", ".")


def _fmt_date_id(iso_str: str) -> str:
    try:
        d = dt_date.fromisoformat(iso_str)
        return f"{_DAYS_ID[d.weekday()]}, {d.day} {_MONTHS_ID[d.month]} {d.year}"
    except ValueError:
        return iso_str


def _latlon_to_tile_xy(lat: float, lon: float, zoom: int) -> tuple[float, float]:
    lat_rad = math.radians(lat)
    n = 2.0**zoom
    x = (lon + 180.0) / 360.0 * n
    y = (1.0 - math.asinh(math.tan(lat_rad)) / math.pi) / 2.0 * n
    return x, y


def _tile_xy_to_latlon(x: float, y: float, zoom: int) -> tuple[float, float]:
    n = 2.0**zoom
    lon = x / n * 360.0 - 180.0
    lat_rad = math.atan(math.sinh(math.pi * (1 - 2 * y / n)))
    lat = math.degrees(lat_rad)
    return lat, lon


def _fetch_osm_basemap(
    min_lat: float, max_lat: float, min_lon: float, max_lon: float
) -> tuple[Image.Image | None, tuple[float, float, float, float]]:
    """Try stitching OpenStreetMap tiles for the bounding box; returns (None, extent) if offline."""
    # Pick zoom level so width fits cleanly in 2..4 tiles
    chosen_zoom = 13
    for z in (14, 13, 12, 11):
        x0, y0 = _latlon_to_tile_xy(max_lat, min_lon, z)
        x1, y1 = _latlon_to_tile_xy(min_lat, max_lon, z)
        tx0, tx1 = int(math.floor(x0)), int(math.floor(x1))
        ty0, ty1 = int(math.floor(y0)), int(math.floor(y1))
        if (tx1 - tx0 + 1) <= 4 and (ty1 - ty0 + 1) <= 3:
            chosen_zoom = z
            break

    x0, y0 = _latlon_to_tile_xy(max_lat, min_lon, chosen_zoom)
    x1, y1 = _latlon_to_tile_xy(min_lat, max_lon, chosen_zoom)
    tx0, tx1 = int(math.floor(x0)), int(math.floor(x1))
    ty0, ty1 = int(math.floor(y0)), int(math.floor(y1))

    # Ensure at least 2x2 grid for nice framing
    if tx1 == tx0:
        tx0 -= 1
        tx1 += 1
    if ty1 == ty0:
        ty0 -= 1
        ty1 += 1

    cols = tx1 - tx0 + 1
    rows = ty1 - ty0 + 1
    canvas = Image.new("RGB", (cols * 256, rows * 256), (237, 245, 243))
    fetched_any = False

    for tx in range(tx0, tx1 + 1):
        for ty in range(ty0, ty1 + 1):
            key = (chosen_zoom, tx, ty)
            if key in _TILE_CACHE:
                tile_img = _TILE_CACHE[key]
            else:
                url = f"https://tile.openstreetmap.org/{chosen_zoom}/{tx}/{ty}.png"
                req = urllib.request.Request(
                    url,
                    headers={"User-Agent": "SurabayaTrip-ItineraryPDF/1.0"},
                )
                try:
                    with urllib.request.urlopen(req, timeout=2.0) as resp:
                        tile_img = Image.open(io.BytesIO(resp.read())).convert("RGB")
                except Exception:
                    tile_img = None
                _TILE_CACHE[key] = tile_img
            if tile_img is not None:
                canvas.paste(tile_img, ((tx - tx0) * 256, (ty - ty0) * 256))
                fetched_any = True

    top_lat, left_lon = _tile_xy_to_latlon(tx0, ty0, chosen_zoom)
    bot_lat, right_lon = _tile_xy_to_latlon(tx1 + 1, ty1 + 1, chosen_zoom)
    extent = (left_lon, right_lon, bot_lat, top_lat)
    return (canvas if fetched_any else None), extent


def _haversine_km(lat1: float, lon1: float, lat2: float, lon2: float) -> float:
    r = 6371.0
    p1, p2 = math.radians(lat1), math.radians(lat2)
    dp = math.radians(lat2 - lat1)
    dl = math.radians(lon2 - lon1)
    a = math.sin(dp / 2) ** 2 + math.cos(p1) * math.cos(p2) * math.sin(dl / 2) ** 2
    return 2 * r * math.atan2(math.sqrt(a), math.sqrt(1 - a))


def _draw_barcode(ax: plt.Axes, x: float, y: float, w: float, h: float, seed_str: str) -> None:
    """Draw a crisp deterministic electronic check-in barcode graphic."""
    digest = hashlib.sha256(seed_str.encode("utf-8")).digest()
    bits = "".join(f"{b:08b}" for b in digest)[:56]
    bar_unit = w / len(bits)
    cx = x
    for idx, bit in enumerate(bits):
        if bit == "1" or idx in (0, 1, len(bits) - 2, len(bits) - 1):
            ax.add_patch(
                Rectangle(
                    (cx, y),
                    bar_unit * 0.72,
                    h,
                    facecolor="#FFFFFF",
                    edgecolor="none",
                    alpha=0.92,
                    zorder=5,
                )
            )
        cx += bar_unit


def _draw_perforation(ax: plt.Axes, y: float, x_left: float = 0.04, x_right: float = 0.96) -> None:
    """Draw classic boarding-pass dashed tear line with side semicircular notches."""
    ax.plot([x_left + 0.016, x_right - 0.016], [y, y], linestyle="--", linewidth=1.0, color="#CBD5E1", zorder=4)
    _perfect_circle(ax, x_left, y, 0.015, facecolor="#F8FAFC", edgecolor="#CBD5E1", linewidth=0.8, zorder=5)
    _perfect_circle(ax, x_right, y, 0.015, facecolor="#F8FAFC", edgecolor="#CBD5E1", linewidth=0.8, zorder=5)


def _shorten(text: str, width: int) -> str:
    clean = " ".join((text or "").split())
    if len(clean) <= width:
        return clean
    return clean[: width - 1].rstrip() + "…"


def generate_itinerary_pdf(
    store: KnowledgeStore,
    request_payload: dict[str, Any],
    candidate: dict[str, Any],
    package_rank: int | None = None,
) -> tuple[bytes, str]:
    """Build an Electronic Check-In Boarding Pass style PDF and return (pdf_bytes, filename)."""
    route: list[str] = list(candidate.get("route") or [])
    visits: list[dict[str, Any]] = list(candidate.get("visits") or [])
    legs: list[dict[str, Any]] = list(candidate.get("legs") or [])
    reg_notes_raw: list[dict[str, Any]] = list(candidate.get("registration_notes") or [])

    start_loc = store.locations_by_id.get(request_payload.get("start_location_id", ""), {})
    end_loc = store.locations_by_id.get(request_payload.get("end_location_id", ""), {})
    same_hub = request_payload.get("start_location_id") == request_payload.get("end_location_id")

    iso_date = str(request_payload.get("date") or "2026-12-07")
    date_label = _fmt_date_id(iso_date)
    dep_min = request_payload.get("departure_min")
    fin_min = candidate.get("finish_min")
    total_trip_min = (
        (fin_min - dep_min)
        if isinstance(fin_min, int) and isinstance(dep_min, int) and fin_min >= dep_min
        else None
    )

    total_visitors = sum(
        int(v.get("count", 0))
        for v in (request_payload.get("visitor_counts") or [])
        if isinstance(v, dict)
    )
    total_ticket = candidate.get("ticket_total_rp")

    total_travel_min = sum(
        int(lg["duration_min"]) for lg in legs if isinstance(lg.get("duration_min"), int)
    )
    total_visit_min = sum(
        int(v["end_min"]) - int(v["start_min"])
        for v in visits
        if isinstance(v.get("start_min"), int) and isinstance(v.get("end_min"), int)
    )

    # Clean tourist-facing electronic pass code (zero internal IDs)
    hash_tail = hashlib.md5(f"{iso_date}:{'-'.join(route)}:{dep_min}".encode("utf-8")).hexdigest()[:4].upper()
    pass_code = f"SBY-{iso_date.replace('-', '')[2:]}-{hash_tail}"

    # Deduplicate practical visit notes cleanly
    notes_clean: list[tuple[str, str]] = []
    seen_notes: set[tuple[str, str]] = set()
    for n in reg_notes_raw:
        dname = store.destinations_by_id.get(n.get("destination_id", ""), {}).get("name", "Destinasi")
        txt = str(n.get("note") or "").strip()
        if txt and (dname, txt) not in seen_notes:
            seen_notes.add((dname, txt))
            notes_clean.append((dname, txt))

    # Pagination layout:
    # Page 1: Electronic Check-In Boarding Pass Header + Trip Info Grid + Large Route Map + Pin Directory
    # Page 2+: Detailed Chronological Boarding Timeline (5 stops per page) + Practical Visit Notes
    stops_per_page = 5
    stop_chunks = [
        list(range(i, min(i + stops_per_page, len(route))))
        for i in range(0, max(1, len(route)), stops_per_page)
    ]
    total_pages = 1 + len(stop_chunks)

    buf = io.BytesIO()
    plt.rcParams["font.sans-serif"] = ["DejaVu Sans", "Arial", "Helvetica"]

    with PdfPages(buf) as pdf:
        # =====================================================================
        # PAGE 1: ELECTRONIC CHECK-IN BOARDING PASS & VISUAL ROUTE MAP
        # =====================================================================
        fig = plt.figure(figsize=(8.27, 11.69), facecolor="#F8FAFC")
        ax = fig.add_axes([0, 0, 1, 1])
        ax.set_xlim(0, 1)
        ax.set_ylim(0, 1)
        ax.axis("off")

        # Main White Boarding Pass Card Frame
        ax.add_patch(
            FancyBboxPatch(
                (0.04, 0.045),
                0.92,
                0.915,
                boxstyle="round,pad=0.0,rounding_size=0.02",
                facecolor="#FFFFFF",
                edgecolor="#CBD5E1",
                linewidth=1.1,
                zorder=1,
            )
        )

        # Top Boarding Pass Teal Header Banner
        ax.add_patch(
            FancyBboxPatch(
                (0.04, 0.835),
                0.92,
                0.125,
                boxstyle="round,pad=0.0,rounding_size=0.02",
                facecolor="#0F766E",
                edgecolor="none",
                zorder=2,
            )
        )
        # Square off bottom corners of header banner cleanly
        ax.add_patch(Rectangle((0.04, 0.835), 0.92, 0.025, facecolor="#0F766E", edgecolor="none", zorder=2))
        # Dark right check-in stub
        ax.add_patch(
            FancyBboxPatch(
                (0.695, 0.835),
                0.265,
                0.125,
                boxstyle="round,pad=0.0,rounding_size=0.02",
                facecolor="#0F172A",
                edgecolor="none",
                zorder=3,
            )
        )
        ax.add_patch(Rectangle((0.695, 0.835), 0.03, 0.125, facecolor="#0F172A", edgecolor="none", zorder=3))
        ax.add_patch(Rectangle((0.695, 0.835), 0.265, 0.025, facecolor="#0F172A", edgecolor="none", zorder=3))
        # Vertical dashed perforation on header stub
        ax.plot([0.695, 0.695], [0.842, 0.953], linestyle="--", linewidth=1.0, color="#5EEAD4", alpha=0.6, zorder=4)

        # Header Left Text
        ax.text(0.068, 0.932, "SURABAYATRIP  •  ITINERARY WISATA", fontsize=8.5, fontweight="bold", color="#99F6E4", zorder=4)
        ax.text(0.068, 0.892, "Kartu Rencana Perjalanan Wisata", fontsize=17.5, fontweight="bold", color="#FFFFFF", zorder=4)
        subtitle = (
            f"Paket Pilihan #{package_rank}  •  {len(route)} Destinasi Pilihan Kota Surabaya"
            if isinstance(package_rank, int)
            else f"Rencana Perjalanan Pribadi  •  {len(route)} Destinasi Kota Surabaya"
        )
        ax.text(0.068, 0.858, subtitle, fontsize=9.5, color="#CCFBF1", zorder=4)

        # Header Right Pass Stub
        ax.text(0.718, 0.935, "KODE PERJALANAN", fontsize=7.2, fontweight="bold", color="#94A3B8", zorder=4)
        ax.text(0.718, 0.908, pass_code, fontsize=11.5, fontweight="bold", color="#FFFFFF", family="monospace", zorder=4)
        ax.add_patch(
            FancyBboxPatch(
                (0.718, 0.880),
                0.135,
                0.020,
                boxstyle="round,pad=0.0,rounding_size=0.008",
                facecolor="#059669",
                edgecolor="none",
                zorder=4,
            )
        )
        ax.text(0.7855, 0.890, "SIAP BERANGKAT", fontsize=6.6, fontweight="bold", color="#FFFFFF", ha="center", va="center", zorder=5)
        _draw_barcode(ax, 0.718, 0.846, 0.220, 0.026, pass_code)

        # 4 Electronic Boarding Pass Summary Tiles
        tile_y = 0.728
        tile_h = 0.088
        tiles = [
            (
                "TANGGAL LIBURAN",
                date_label,
                f"Rombongan: {total_visitors} Wisatawan",
            ),
            (
                "JADWAL PERJALANAN",
                f"{_fmt_time(dep_min)} – {_fmt_time(fin_min)} WIB",
                f"Total durasi: {_fmt_duration_hr(total_trip_min)}",
            ),
            (
                "ESTIMASI TOTAL TIKET",
                _fmt_rupiah(total_ticket),
                f"{len(route)} destinasi  •  Jalan ±{total_travel_min} mnt",
            ),
            (
                "TITIK AWAL & PULANG",
                _shorten(start_loc.get("name", "Surabaya"), 22),
                "Pulang ke titik yang sama" if same_hub else f"Pulang: {_shorten(end_loc.get('name', 'Surabaya'), 19)}",
            ),
        ]
        tile_w = 0.212
        gap = 0.012
        start_x = 0.058
        for i, (lbl, val, sub) in enumerate(tiles):
            tx = start_x + i * (tile_w + gap)
            ax.add_patch(
                FancyBboxPatch(
                    (tx, tile_y),
                    tile_w,
                    tile_h,
                    boxstyle="round,pad=0.0,rounding_size=0.012",
                    facecolor="#F8FAFC",
                    edgecolor="#E2E8F0",
                    linewidth=0.9,
                    zorder=2,
                )
            )
            ax.text(tx + 0.011, tile_y + tile_h - 0.018, lbl, fontsize=6.6, fontweight="bold", color="#64748B", zorder=3)
            ax.text(tx + 0.011, tile_y + 0.041, _shorten(val, 24), fontsize=7.9, fontweight="bold", color="#0F172A", zorder=3)
            ax.text(tx + 0.011, tile_y + 0.015, sub, fontsize=6.7, color="#0F766E", zorder=3)

        # Boarding Pass Perforation
        _draw_perforation(ax, 0.706)

        # Map Section Header
        ax.text(0.062, 0.678, "PETA LOKASI & ALUR RUTE PERJALANAN", fontsize=10.5, fontweight="bold", color="#0F172A", zorder=3)
        ax.text(
            0.938,
            0.678,
            f"Waktu wisata ±{_fmt_duration_hr(total_visit_min)}  •  Waktu di jalan ±{_fmt_duration_hr(total_travel_min)}",
            fontsize=7.8,
            color="#475569",
            ha="right",
            zorder=3,
        )

        # Map Axes Panel (0.062 .. 0.938, y: 0.295 .. 0.665)
        map_ax = fig.add_axes([0.062, 0.305, 0.876, 0.360])
        map_points: list[tuple[str, str, float, float, str]] = []  # (label, name, lat, lon, color)
        if start_loc.get("latitude") is not None and start_loc.get("longitude") is not None:
            map_points.append(("A", start_loc.get("name", "Berangkat"), float(start_loc["latitude"]), float(start_loc["longitude"]), "#0F172A"))
        for idx, did in enumerate(route, start=1):
            d = store.destinations_by_id.get(did, {})
            loc = store.locations_by_id.get(d.get("location_id", ""), {})
            if loc.get("latitude") is not None and loc.get("longitude") is not None:
                map_points.append((str(idx), d.get("name", f"Destinasi {idx}"), float(loc["latitude"]), float(loc["longitude"]), "#0F766E"))
        if end_loc.get("latitude") is not None and end_loc.get("longitude") is not None:
            map_points.append(("P", end_loc.get("name", "Pulang"), float(end_loc["latitude"]), float(end_loc["longitude"]), "#059669"))

        if map_points:
            lats = [p[2] for p in map_points]
            lons = [p[3] for p in map_points]
            lat_span = max(0.015, max(lats) - min(lats))
            lon_span = max(0.025, max(lons) - min(lons))
            pad_lat = lat_span * 0.24
            pad_lon = lon_span * 0.22
            min_lat, max_lat = min(lats) - pad_lat, max(lats) + pad_lat
            min_lon, max_lon = min(lons) - pad_lon, max(lons) + pad_lon

            # Keep aspect ratio roughly matched to map_ax (8.27*0.876 vs 11.69*0.360 => ~1.72 width:height)
            desired_ratio = (8.27 * 0.876) / (11.69 * 0.360)
            cur_lon_span = max_lon - min_lon
            cur_lat_span = max_lat - min_lat
            if cur_lon_span / max(cur_lat_span, 1e-6) < desired_ratio:
                target_lon = cur_lat_span * desired_ratio
                extra = (target_lon - cur_lon_span) / 2
                min_lon -= extra
                max_lon += extra
            else:
                target_lat = cur_lon_span / desired_ratio
                extra = (target_lat - cur_lat_span) / 2
                min_lat -= extra
                max_lat += extra

            tile_img, extent = _fetch_osm_basemap(min_lat, max_lat, min_lon, max_lon)
            if tile_img is not None:
                map_ax.imshow(tile_img, extent=extent, aspect="auto", zorder=1)
                map_ax.set_xlim(min_lon, max_lon)
                map_ax.set_ylim(min_lat, max_lat)
            else:
                # Styled cartographic fallback when offline
                map_ax.set_facecolor("#EDF5F3")
                map_ax.set_xlim(min_lon, max_lon)
                map_ax.set_ylim(min_lat, max_lat)
                map_ax.grid(True, linestyle=":", linewidth=0.7, color="#CBD5E1", alpha=0.85, zorder=1)
                map_ax.text(
                    0.02,
                    0.04,
                    "Peta Koordinat Rute Kota Surabaya (Mode Offline)",
                    transform=map_ax.transAxes,
                    fontsize=7.2,
                    color="#64748B",
                    bbox={"boxstyle": "round,pad=0.3", "facecolor": "#FFFFFF", "edgecolor": "#CBD5E1", "alpha": 0.9},
                    zorder=8,
                )

            # Route Polyline + Travel Minute Pills along legs
            poly_lons = [p[3] for p in map_points]
            poly_lats = [p[2] for p in map_points]
            map_ax.plot(poly_lons, poly_lats, color="#FFFFFF", linewidth=4.8, alpha=0.85, zorder=3)
            map_ax.plot(poly_lons, poly_lats, color="#0F766E", linewidth=2.5, linestyle="--", alpha=0.95, zorder=4)

            for i in range(len(map_points) - 1):
                if i < len(legs) and isinstance(legs[i].get("duration_min"), int):
                    dur_m = legs[i]["duration_min"]
                    mid_lon = (map_points[i][3] + map_points[i + 1][3]) / 2.0
                    mid_lat = (map_points[i][2] + map_points[i + 1][2]) / 2.0
                    if _haversine_km(map_points[i][2], map_points[i][3], map_points[i + 1][2], map_points[i + 1][3]) > 0.45:
                        map_ax.text(
                            mid_lon,
                            mid_lat,
                            f"{dur_m}m",
                            fontsize=6.5,
                            fontweight="bold",
                            color="#0F172A",
                            ha="center",
                            va="center",
                            bbox={"boxstyle": "round,pad=0.2", "facecolor": "#FFFFFF", "edgecolor": "#0F766E", "linewidth": 0.7, "alpha": 0.92},
                            zorder=6,
                        )

            # Plot Markers (A, 1..N, P)
            for idx_pt, (lbl, _name, lat, lon, color) in enumerate(map_points):
                if same_hub and lbl == "P":
                    continue
                size = 240 if lbl in ("A", "P") else 260
                map_ax.scatter([lon], [lat], s=size + 90, color="#FFFFFF", zorder=7)
                map_ax.scatter([lon], [lat], s=size, color=color, zorder=8)
                map_ax.text(lon, lat, lbl, color="#FFFFFF", fontsize=8.0, fontweight="bold", ha="center", va="center", zorder=9)

            # North Compass & Scale Bar
            map_ax.text(
                0.97,
                0.93,
                "U ▲",
                transform=map_ax.transAxes,
                fontsize=7.5,
                fontweight="bold",
                color="#0F172A",
                ha="right",
                va="top",
                bbox={"boxstyle": "round,pad=0.25", "facecolor": "#FFFFFF", "edgecolor": "#CBD5E1", "alpha": 0.9},
                zorder=9,
            )
            span_km = _haversine_km((min_lat + max_lat) / 2, min_lon, (min_lat + max_lat) / 2, max_lon)
            bar_km = 5 if span_km > 15 else (2 if span_km > 6 else 1)
            bar_frac = min(0.25, bar_km / max(span_km, 0.5))
            map_ax.plot([0.74, 0.74 + bar_frac], [0.07, 0.07], transform=map_ax.transAxes, color="#0F172A", linewidth=2.5, zorder=9)
            map_ax.text(
                0.74 + bar_frac / 2,
                0.10,
                f"±{bar_km} km",
                transform=map_ax.transAxes,
                fontsize=6.8,
                fontweight="bold",
                color="#0F172A",
                ha="center",
                bbox={"boxstyle": "round,pad=0.15", "facecolor": "#FFFFFF", "edgecolor": "none", "alpha": 0.8},
                zorder=9,
            )

        map_ax.set_xticks([])
        map_ax.set_yticks([])
        for spine in map_ax.spines.values():
            spine.set_edgecolor("#CBD5E1")
            spine.set_linewidth(1.0)

        # Pin Legend Directory below Map (y: 0.095 .. 0.288)
        ax.text(0.062, 0.278, "DAFTAR TITIK PADA PETA", fontsize=9.2, fontweight="bold", color="#0F172A", zorder=3)
        legend_rows: list[tuple[str, str, str, str]] = [
            ("A", "#0F172A", f"Berangkat: {start_loc.get('name', 'Titik Berangkat')}", f"{_fmt_time(dep_min)} WIB"),
        ]
        for idx, did in enumerate(route, start=1):
            d = store.destinations_by_id.get(did, {})
            v = visits[idx - 1] if idx - 1 < len(visits) else {}
            time_str = f"{_fmt_time(v.get('start_min'))}–{_fmt_time(v.get('end_min'))}"
            legend_rows.append((str(idx), "#0F766E", d.get("name", f"Destinasi {idx}"), time_str))
        legend_rows.append(
            ("P", "#059669", f"Pulang: {end_loc.get('name', 'Titik Pulang')}", f"{_fmt_time(fin_min)} WIB"),
        )

        # Render in 2 tidy columns (fits up to 14 rows = A + 12 stops + P cleanly!)
        half = math.ceil(len(legend_rows) / 2)
        row_step = min(0.026, 0.175 / max(1, half))
        for i, (badge, color, label_txt, t_txt) in enumerate(legend_rows):
            col = 0 if i < half else 1
            r_idx = i if i < half else i - half
            lx = 0.065 + col * 0.445
            ly = 0.254 - r_idx * row_step
            _perfect_circle(ax, lx + 0.011, ly + 0.004, 0.011, facecolor=color, edgecolor="none", zorder=3)
            ax.text(lx + 0.011, ly + 0.004, badge, fontsize=6.5, fontweight="bold", color="#FFFFFF", ha="center", va="center", zorder=4)
            ax.text(lx + 0.028, ly + 0.004, _shorten(label_txt, 36), fontsize=7.5, color="#1E293B", va="center", zorder=3)
            ax.text(lx + 0.425, ly + 0.004, t_txt, fontsize=7.2, fontweight="bold", color="#0F766E", ha="right", va="center", family="monospace", zorder=3)

        # Page 1 Footer
        ax.plot([0.06, 0.94], [0.072, 0.072], linewidth=0.7, color="#E2E8F0", zorder=2)
        ax.text(
            0.062,
            0.056,
            "SurabayaTrip  •  Panduan Rencana Perjalanan Wisata Kota Surabaya",
            fontsize=7.2,
            color="#64748B",
            zorder=3,
        )
        ax.text(0.938, 0.056, f"Halaman 1 dari {total_pages}", fontsize=7.2, fontweight="bold", color="#475569", ha="right", zorder=3)

        pdf.savefig(fig, dpi=180)
        plt.close(fig)

        # =====================================================================
        # PAGE 2+: DETAILED CHRONOLOGICAL ELECTRONIC ITINERARY SCHEDULE
        # =====================================================================
        for page_idx, chunk in enumerate(stop_chunks, start=2):
            fig = plt.figure(figsize=(8.27, 11.69), facecolor="#F8FAFC")
            ax = fig.add_axes([0, 0, 1, 1])
            ax.set_xlim(0, 1)
            ax.set_ylim(0, 1)
            ax.axis("off")

            ax.add_patch(
                FancyBboxPatch(
                    (0.04, 0.045),
                    0.92,
                    0.915,
                    boxstyle="round,pad=0.0,rounding_size=0.02",
                    facecolor="#FFFFFF",
                    edgecolor="#CBD5E1",
                    linewidth=1.1,
                    zorder=1,
                )
            )

            # Compact Header Strip
            ax.add_patch(
                FancyBboxPatch(
                    (0.04, 0.902),
                    0.92,
                    0.058,
                    boxstyle="round,pad=0.0,rounding_size=0.02",
                    facecolor="#0F766E",
                    edgecolor="none",
                    zorder=2,
                )
            )
            ax.add_patch(Rectangle((0.04, 0.902), 0.92, 0.02, facecolor="#0F766E", edgecolor="none", zorder=2))
            ax.text(0.065, 0.935, "JADWAL PERJALANAN & DURASI LENGKAP", fontsize=11.5, fontweight="bold", color="#FFFFFF", zorder=3)
            ax.text(0.065, 0.914, f"{date_label}  •  {_fmt_time(dep_min)} – {_fmt_time(fin_min)} WIB", fontsize=8.0, color="#CCFBF1", zorder=3)
            ax.text(0.935, 0.928, pass_code, fontsize=9.5, fontweight="bold", color="#FFFFFF", ha="right", family="monospace", zorder=3)

            cursor_y = 0.878

            # Departure Banner on first schedule page
            if page_idx == 2:
                ax.add_patch(
                    FancyBboxPatch(
                        (0.062, cursor_y - 0.044),
                        0.876,
                        0.044,
                        boxstyle="round,pad=0.0,rounding_size=0.01",
                        facecolor="#0F172A",
                        edgecolor="none",
                        zorder=2,
                    )
                )
                ax.text(0.082, cursor_y - 0.017, f"{_fmt_time(dep_min)} WIB  •  BERANGKAT", fontsize=8.5, fontweight="bold", color="#5EEAD4", zorder=3)
                ax.text(
                    0.082,
                    cursor_y - 0.034,
                    f"{start_loc.get('name', 'Titik Berangkat')} ({start_loc.get('area') or 'Surabaya'})",
                    fontsize=8.2,
                    color="#FFFFFF",
                    zorder=3,
                )
                cursor_y -= 0.056

            # Render Stops in this Page Chunk
            for stop_i in chunk:
                did = route[stop_i]
                dest = store.destinations_by_id.get(did, {})
                visit = visits[stop_i] if stop_i < len(visits) else {}
                leg = legs[stop_i] if stop_i < len(legs) else None

                # Travel Leg Connector Pill
                if leg is not None:
                    d_min = leg.get("duration_min")
                    leg_txt = (
                        f"Perjalanan mobil sekitar {d_min} menit"
                        if isinstance(d_min, int)
                        else "Estimasi perjalanan mobil belum tersedia"
                    )
                    ax.plot([0.115, 0.115], [cursor_y + 0.008, cursor_y - 0.022], linewidth=1.6, color="#99F6E4", zorder=2)
                    ax.add_patch(
                        FancyBboxPatch(
                            (0.145, cursor_y - 0.019),
                            0.36,
                            0.022,
                            boxstyle="round,pad=0.0,rounding_size=0.008",
                            facecolor="#F1F5F9",
                            edgecolor="#E2E8F0",
                            linewidth=0.7,
                            zorder=3,
                        )
                    )
                    ax.text(0.160, cursor_y - 0.008, f"↓  {leg_txt}", fontsize=7.5, fontweight="bold", color="#334155", va="center", zorder=4)
                    cursor_y -= 0.028

                # Boarding Stop Card
                card_h = 0.106
                cy = cursor_y - card_h
                ax.add_patch(
                    FancyBboxPatch(
                        (0.062, cy),
                        0.876,
                        card_h,
                        boxstyle="round,pad=0.0,rounding_size=0.012",
                        facecolor="#FFFFFF",
                        edgecolor="#CBD5E1",
                        linewidth=0.95,
                        zorder=2,
                    )
                )
                # Left Teal Time Block
                ax.add_patch(
                    FancyBboxPatch(
                        (0.062, cy),
                        0.158,
                        card_h,
                        boxstyle="round,pad=0.0,rounding_size=0.012",
                        facecolor="#F0FDFA",
                        edgecolor="none",
                        zorder=2,
                    )
                )
                ax.add_patch(Rectangle((0.205, cy), 0.015, card_h, facecolor="#F0FDFA", edgecolor="none", zorder=2))
                ax.plot([0.220, 0.220], [cy + 0.008, cy + card_h - 0.008], linestyle="--", linewidth=0.8, color="#99F6E4", zorder=3)

                # Number Circle + Time Range + Duration
                _perfect_circle(ax, 0.088, cy + card_h - 0.022, 0.0135, facecolor="#0F766E", edgecolor="none", zorder=4)
                ax.text(0.088, cy + card_h - 0.022, str(stop_i + 1), fontsize=8.0, fontweight="bold", color="#FFFFFF", ha="center", va="center", zorder=5)
                ax.text(0.108, cy + card_h - 0.022, f"STOP #{stop_i + 1}", fontsize=7.0, fontweight="bold", color="#0F766E", va="center", zorder=4)

                s_min = visit.get("start_min")
                e_min = visit.get("end_min")
                w_min = visit.get("wait_min")
                dur_visit = (e_min - s_min) if isinstance(s_min, int) and isinstance(e_min, int) else None

                ax.text(0.075, cy + 0.052, f"{_fmt_time(s_min)} – {_fmt_time(e_min)}", fontsize=9.2, fontweight="bold", color="#0F172A", family="monospace", zorder=4)
                ax.text(
                    0.075,
                    cy + 0.032,
                    f"Durasi: {_fmt_duration_hr(dur_visit)}",
                    fontsize=7.3,
                    fontweight="bold",
                    color="#0F766E",
                    zorder=4,
                )
                if isinstance(w_min, int) and w_min > 0:
                    ax.text(0.075, cy + 0.014, f"Tunggu buka: {w_min} mnt", fontsize=6.7, fontweight="bold", color="#B45309", zorder=4)
                else:
                    ax.text(0.075, cy + 0.014, "WIB (Waktu Lokal)", fontsize=6.6, color="#64748B", zorder=4)

                # Center Info: Name, Address, Categories, Facilities
                ax.text(0.236, cy + card_h - 0.020, _shorten(dest.get("name", "Destinasi"), 52), fontsize=9.8, fontweight="bold", color="#0F172A", va="center", zorder=4)
                addr = dest.get("address") or "Surabaya, Jawa Timur"
                ax.text(0.236, cy + card_h - 0.043, _shorten(addr, 68), fontsize=7.4, color="#475569", va="center", zorder=4)

                cats = [_CATEGORY_LABELS.get(c, c.title()) for c in (dest.get("categories") or [])]
                setting_lbl = _SETTING_LABELS.get(dest.get("setting") or "", "")
                meta_line = " • ".join(cats[:3]) + (f"  |  Area {setting_lbl}" if setting_lbl else "")
                ax.text(0.236, cy + 0.036, meta_line, fontsize=7.2, fontweight="bold", color="#0F766E", va="center", zorder=4)

                facs = dest.get("facilities") or {}
                avail_facs = [_FACILITY_LABELS[k] for k in _FACILITY_LABELS if facs.get(k) is True]
                fac_txt = (
                    "Fasilitas tersedia: " + ", ".join(avail_facs)
                    if avail_facs
                    else "Fasilitas khusus: periksa ketersediaan di lokasi"
                )
                ax.text(0.236, cy + 0.016, fac_txt, fontsize=6.9, color="#64748B", va="center", zorder=4)

                # Right Ticket Price Box
                sub_rp = visit.get("ticket_subtotal_rp")
                ax.text(0.922, cy + card_h - 0.024, "TIKET MASUK", fontsize=6.4, fontweight="bold", color="#94A3B8", ha="right", zorder=4)
                ax.text(0.922, cy + card_h - 0.048, _fmt_rupiah(sub_rp), fontsize=9.0, fontweight="bold", color="#0F766E", ha="right", zorder=4)
                ax.text(0.922, cy + 0.030, f"{total_visitors} orang", fontsize=6.8, color="#64748B", ha="right", zorder=4)

                cursor_y = cy - 0.010

            # Return Leg + Arrival + Notes on LAST page
            if page_idx == total_pages:
                if len(legs) > len(route):
                    back_leg = legs[len(route)]
                    b_min = back_leg.get("duration_min")
                    back_txt = (
                        f"Perjalanan pulang mobil sekitar {b_min} menit"
                        if isinstance(b_min, int)
                        else "Estimasi perjalanan pulang belum tersedia"
                    )
                    ax.plot([0.115, 0.115], [cursor_y + 0.008, cursor_y - 0.020], linewidth=1.6, color="#A7F3D0", zorder=2)
                    ax.add_patch(
                        FancyBboxPatch(
                            (0.145, cursor_y - 0.018),
                            0.40,
                            0.022,
                            boxstyle="round,pad=0.0,rounding_size=0.008",
                            facecolor="#ECFDF5",
                            edgecolor="#A7F3D0",
                            linewidth=0.7,
                            zorder=3,
                        )
                    )
                    ax.text(0.160, cursor_y - 0.007, f"↓  {back_txt}", fontsize=7.5, fontweight="bold", color="#047857", va="center", zorder=4)
                    cursor_y -= 0.026

                # Arrival Card
                ax.add_patch(
                    FancyBboxPatch(
                        (0.062, cursor_y - 0.044),
                        0.876,
                        0.044,
                        boxstyle="round,pad=0.0,rounding_size=0.01",
                        facecolor="#059669",
                        edgecolor="none",
                        zorder=2,
                    )
                )
                ax.text(0.082, cursor_y - 0.017, f"{_fmt_time(fin_min)} WIB  •  TIBA DI TITIK PULANG", fontsize=8.5, fontweight="bold", color="#ECFDF5", zorder=3)
                ax.text(
                    0.082,
                    cursor_y - 0.034,
                    f"{end_loc.get('name', 'Titik Pulang')} ({end_loc.get('area') or 'Surabaya'})",
                    fontsize=8.2,
                    color="#FFFFFF",
                    zorder=3,
                )
                cursor_y -= 0.058

                # Practical Visit & Booking Notes Box (if room remains on page)
                if notes_clean and cursor_y > 0.16:
                    box_top = cursor_y
                    box_bot = max(0.088, cursor_y - min(0.135, 0.034 + 0.026 * min(4, len(notes_clean))))
                    ax.add_patch(
                        FancyBboxPatch(
                            (0.062, box_bot),
                            0.876,
                            box_top - box_bot,
                            boxstyle="round,pad=0.0,rounding_size=0.01",
                            facecolor="#FFFBEB",
                            edgecolor="#FDE68A",
                            linewidth=0.9,
                            zorder=2,
                        )
                    )
                    ax.text(0.080, box_top - 0.018, "CATATAN PENTING KUNJUNGAN & PEMESANAN", fontsize=7.8, fontweight="bold", color="#92400E", zorder=3)
                    ny = box_top - 0.036
                    for dname, ntxt in notes_clean[:4]:
                        if ny < box_bot + 0.012:
                            break
                        wrapped = textwrap.shorten(f"• {dname}: {ntxt}", width=108, placeholder="…")
                        ax.text(0.080, ny, wrapped, fontsize=7.0, color="#78350F", zorder=3)
                        ny -= 0.022

            # Page Footer
            ax.plot([0.06, 0.94], [0.072, 0.072], linewidth=0.7, color="#E2E8F0", zorder=2)
            ax.text(
                0.062,
                0.056,
                "SurabayaTrip  •  Simpan dokumen ini di ponsel Anda sebagai panduan perjalanan",
                fontsize=7.2,
                color="#64748B",
                zorder=3,
            )
            ax.text(0.938, 0.056, f"Halaman {page_idx} dari {total_pages}", fontsize=7.2, fontweight="bold", color="#475569", ha="right", zorder=3)

            pdf.savefig(fig, dpi=180)
            plt.close(fig)

    pdf_bytes = buf.getvalue()
    filename = f"SurabayaTrip-Itinerary-{iso_date}-{len(route)}dest.pdf"
    return pdf_bytes, filename
