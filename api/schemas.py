"""Pydantic schemas for the FastAPI wrapper over src/planner.py and src/prolog_bridge.py."""

from typing import Any, Literal
from pydantic import BaseModel, Field


class ResultLimit(BaseModel):
    ranked_feasible: int = Field(default=60, ge=1, le=500)
    unranked_feasible: int = Field(default=60, ge=1, le=500)
    conditional_feasible: int = Field(default=60, ge=1, le=500)
    uncertain: int = Field(default=60, ge=1, le=500)
    infeasible: int = Field(default=60, ge=1, le=500)


class PlanApiRequest(BaseModel):
    request: dict[str, Any]
    must_include_destinations: list[str] = Field(default_factory=list)
    max_candidates: int | None = Field(default=None, ge=1, le=2000)
    result_limit: ResultLimit | None = None


class FilterDestinationsApiRequest(BaseModel):
    request: dict[str, Any]
    categories: list[str] = Field(default_factory=list)
    mode: Literal["auto", "schedule", "visit"] = "auto"


class EvaluateRouteApiRequest(BaseModel):
    request: dict[str, Any]
    route: list[str] = Field(..., min_length=2, max_length=12)


class ItineraryPdfApiRequest(BaseModel):
    request: dict[str, Any]
    candidate: dict[str, Any]
    package_rank: int | None = None
