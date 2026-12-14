"""Tes kontrak API FastAPI yang dipakai frontend. Dilewati bila dependensi API tidak terpasang."""
import json
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

try:
    from fastapi.testclient import TestClient
    from api.main import app
    API_AVAILABLE = True
except Exception:
    TestClient = None
    app = None
    API_AVAILABLE = False


@unittest.skipUnless(API_AVAILABLE, "Dependensi API (fastapi/httpx/matplotlib) belum terpasang")
class ApiContractChecks(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.client = TestClient(app)
        cls.request = json.loads((ROOT / "data/permintaan-portal.json").read_text())

    def test_health_and_kb_counts(self):
        response = self.client.get("/api/health")
        self.assertEqual(response.status_code, 200)
        payload = response.json()
        self.assertEqual(payload["status"], "ok")
        self.assertTrue(payload["swipl_available"])
        kb = json.loads((ROOT / "data/kb-nyata.json").read_text())
        self.assertEqual(payload["counts"]["destinations"], 80)
        self.assertEqual(payload["counts"]["sources"], len(kb["sources"]))
        self.assertEqual(payload["counts"]["schedules"], len(kb["schedules"]))

    def test_metadata_presets_and_destination_detail(self):
        metadata = self.client.get("/api/kb/metadata")
        self.assertEqual(metadata.status_code, 200)
        self.assertEqual(metadata.json()["counts"]["destinations"], 80)

        presets = self.client.get("/api/presets")
        self.assertEqual(presets.status_code, 200)
        codes = {item["code"] for item in presets.json()["presets"]}
        self.assertTrue({"PORTAL", "CQ1", "CQ3"}.issubset(codes))

        detail = self.client.get("/api/kb/destinations/DEST031")
        self.assertEqual(detail.status_code, 200)
        self.assertEqual(detail.json()["destination"]["name"], "Ekowisata Mangrove Wonorejo")
        self.assertEqual(self.client.get("/api/kb/destinations/UNKNOWN").status_code, 404)

    def test_plan_endpoint_marks_limited_search(self):
        response = self.client.post("/api/plan", json={
            "request": self.request,
            "must_include_destinations": [],
            "max_candidates": 10,
        })
        self.assertEqual(response.status_code, 200)
        payload = response.json()
        self.assertEqual(payload["evaluated_count"], 10)
        self.assertFalse(payload["search_complete"])
        self.assertEqual(payload["dataset_kind"], "nyata")

    def test_filter_and_evaluate_route_endpoints(self):
        filtered = self.client.post("/api/filter-destinations", json={
            "request": self.request,
            "categories": ["budaya"],
            "mode": "schedule",
        })
        self.assertEqual(filtered.status_code, 200)
        self.assertIn("matched", filtered.json())

        evaluated = self.client.post("/api/evaluate-route", json={
            "request": self.request,
            "route": ["DEST004", "DEST007"],
        })
        self.assertEqual(evaluated.status_code, 200)
        self.assertIn("checks", evaluated.json()["result"])

    def test_itinerary_pdf_endpoint(self):
        plan_response = self.client.post("/api/plan", json={
            "request": self.request,
            "must_include_destinations": [],
            "max_candidates": 200,
            "result_limit": {"ranked_feasible": 5, "unranked_feasible": 5,
                             "conditional_feasible": 5, "uncertain": 5, "infeasible": 5},
        })
        self.assertEqual(plan_response.status_code, 200)
        plan = plan_response.json()
        self.assertTrue(plan["ranked_feasible"])
        candidate = plan["ranked_feasible"][0]
        pdf = self.client.post("/api/itinerary-pdf", json={
            "request": self.request,
            "candidate": candidate,
            "package_rank": 1,
        })
        self.assertEqual(pdf.status_code, 200)
        self.assertEqual(pdf.headers["content-type"], "application/pdf")
        self.assertTrue(pdf.content.startswith(b"%PDF"))


if __name__ == "__main__":
    unittest.main()
