"""Pemeriksaan komponen starter, terpisah dari evaluasi KBS yang belum dibuat."""

import tempfile
import unittest
from pathlib import Path

from scripts.convert_facts import convert
from src.data_loader import load_knowledge
from src.planner import generate_candidates


ROOT = Path(__file__).resolve().parents[1]


class StarterChecks(unittest.TestCase):
    def test_orders_and_no_repeated_destination(self):
        routes = list(generate_candidates(["A", "B", "C"], 2))
        self.assertEqual(len(routes), 6)
        self.assertIn(("A", "B"), routes)
        self.assertIn(("B", "A"), routes)
        self.assertTrue(all(len(set(route)) == 2 for route in routes))

    def test_insufficient_destinations(self):
        self.assertEqual(list(generate_candidates(["A"], 2)), [])

    def test_duplicate_ids_are_rejected(self):
        with self.assertRaises(ValueError):
            generate_candidates(["A", "A"], 2)

    def test_conversion_preserves_unknown_false_and_zero(self):
        kb = load_knowledge(ROOT / "examples/kb-simulasi.json")
        kb["destinations"][0]["facilities"]["ramah_anak"] = False
        kb["tariffs"][0]["amount_rp"] = 0
        text = convert(kb)
        self.assertIn("facility('SIM_C', 'akses_kursi_roda', unknown).", text)
        self.assertIn("facility('SIM_A', 'ramah_anak', false).", text)
        self.assertIn("unknown, unknown, unknown, 0).", text)

    def test_conversion_quotes_names(self):
        kb = load_knowledge(ROOT / "examples/kb-simulasi.json")
        kb["destinations"][0]["name"] = "Museum O'Brien"
        self.assertIn("'Museum O''Brien'", convert(kb))

    def test_loader_rejects_duplicate_record_ids(self):
        import json
        kb = load_knowledge(ROOT / "examples/kb-simulasi.json")
        kb["destinations"].append(kb["destinations"][0].copy())
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp) / "kb.json"
            path.write_text(json.dumps(kb), encoding="utf-8")
            with self.assertRaises(ValueError):
                load_knowledge(path)


if __name__ == "__main__":
    unittest.main()
