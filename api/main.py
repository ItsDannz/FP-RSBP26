"""FastAPI application exposing Tourism Knowledge Recommender endpoints over SWI-Prolog."""

from __future__ import annotations

from pathlib import Path

from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import JSONResponse, Response
from fastapi.staticfiles import StaticFiles

from .pdf_generator import generate_itinerary_pdf
from .schemas import (
    EvaluateRouteApiRequest,
    FilterDestinationsApiRequest,
    ItineraryPdfApiRequest,
    PlanApiRequest,
)
from .service import (
    get_health_status,
    get_store,
    run_admin_cq_suite,
    run_evaluate_route,
    run_filter_destinations,
    run_plan,
)

app = FastAPI(
    title="Tourism Knowledge Recommender API",
    version="1.1.0",
    description=(
        "Thin FastAPI bridge over Tourism Knowledge Recommender (src/planner.py, "
        "src/prolog_bridge.py, SWI-Prolog rules R01-R12, and data/kb-nyata.json)."
    ),
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=[
        "http://localhost:5173",
        "http://127.0.0.1:5173",
        "http://localhost:4173",
        "http://127.0.0.1:4173",
    ],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


@app.on_event("startup")
def _warm_cache() -> None:
    get_store()


@app.exception_handler(ValueError)
def _handle_value_error(_request, exc: ValueError) -> JSONResponse:
    return JSONResponse(
        status_code=422,
        content={"error_type": "validation_error", "message": str(exc)},
    )


@app.exception_handler(RuntimeError)
def _handle_runtime_error(_request, exc: RuntimeError) -> JSONResponse:
    return JSONResponse(
        status_code=500,
        content={"error_type": "reasoning_runtime_error", "message": str(exc)},
    )


@app.get("/api/health")
def api_health() -> dict:
    return get_health_status()


@app.get("/api/kb/metadata")
def api_kb_metadata() -> dict:
    return get_store().metadata_payload


@app.get("/api/kb/destinations/{dest_id}")
def api_destination_detail(dest_id: str) -> dict:
    detail = get_store().get_destination_detail(dest_id)
    if detail is None:
        raise HTTPException(status_code=404, detail=f"Destinasi '{dest_id}' tidak ditemukan di KB.")
    return detail


@app.get("/api/presets")
def api_presets() -> dict:
    return {"presets": get_store().get_presets()}


@app.post("/api/plan")
def api_plan(body: PlanApiRequest) -> dict:
    limits = body.result_limit.model_dump() if body.result_limit else None
    return run_plan(
        body.request,
        must_include_destinations=body.must_include_destinations,
        max_candidates=body.max_candidates,
        limits=limits,
    )


@app.post("/api/filter-destinations")
def api_filter_destinations(body: FilterDestinationsApiRequest) -> dict:
    return run_filter_destinations(body.request, categories=body.categories, mode=body.mode)


@app.post("/api/evaluate-route")
def api_evaluate_route(body: EvaluateRouteApiRequest) -> dict:
    return run_evaluate_route(body.request, body.route)


@app.post("/api/admin/run-all-cq")
def api_admin_run_all_cq() -> dict:
    return run_admin_cq_suite()


@app.post("/api/itinerary-pdf")
def api_itinerary_pdf(body: ItineraryPdfApiRequest) -> Response:
    pdf_bytes, filename = generate_itinerary_pdf(
        get_store(),
        body.request,
        body.candidate,
        package_rank=body.package_rank,
    )
    return Response(
        content=pdf_bytes,
        media_type="application/pdf",
        headers={
            "Content-Disposition": f'attachment; filename="{filename}"',
        },
    )


_DIST_DIR = Path(__file__).resolve().parents[1] / "frontend/dist"
if _DIST_DIR.is_dir():
    app.mount("/", StaticFiles(directory=str(_DIST_DIR), html=True), name="frontend")
