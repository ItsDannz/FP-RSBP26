"""Respons OSRM terkontrol: tanpa internet dan tanpa menulis data tim."""
import copy
import json
import unittest
from urllib.error import URLError
from pathlib import Path

from scripts.collect_travel_times import collect_directed_travel_times, update_kb_with_travel_times
from src.data_loader import load_knowledge

ROOT=Path(__file__).resolve().parents[1]


class Response:
    def __init__(self,payload):self.payload=payload
    def __enter__(self):return self
    def __exit__(self,*args):pass
    def read(self):return json.dumps(self.payload).encode()


class TravelChecks(unittest.TestCase):
    def setUp(self):
        # The controlled response below is a four-location matrix. Keep its
        # input snapshot fixed when the active portal catalog grows.
        self.kb=load_knowledge(ROOT/'data/raw/kb-sebelum-perluasan-portal-2026-12-01.json')
        self.payload={'code':'Ok','durations':[[0,60.1,None,0],[121,0,30,60],[300,120,0,120],[0,120,180,0]]}
    def opener(self,*args,**kwargs):return Response(self.payload)
    def fetch(self,**kwargs):return collect_directed_travel_times(self.kb,opener=self.opener,**kwargs)

    def test_directed_rounding_zero_and_unreachable(self):
        source,rows=self.fetch()
        lookup={(r['origin_id'],r['destination_id']):r for r in rows}
        self.assertEqual(len(rows),12)
        self.assertEqual(lookup['LOC001','LOC002']['duration_min'],2)
        self.assertEqual(lookup['LOC002','LOC001']['duration_min'],3)
        self.assertEqual(lookup['LOC001','LOC004']['duration_min'],0)
        self.assertEqual(lookup['LOC001','LOC003']['status'],'unreachable')
        self.assertIsNone(lookup['LOC001','LOC003']['duration_min'])
        self.assertEqual(source['verification_status'],'estimasi_osrm')

    def test_failed_refresh_preserves_existing_estimates(self):
        before=copy.deepcopy(self.kb)
        def fail(*args,**kwargs):raise URLError('Kegagalan uji')
        source,rows=collect_directed_travel_times(self.kb,opener=fail)
        result=update_kb_with_travel_times(self.kb,source,rows)
        self.assertEqual(result['travel_times'],before['travel_times'])
        self.assertEqual(self.kb,before)

    def test_dry_run_does_not_erase_estimates(self):
        source,rows=self.fetch(dry_run=True)
        result=update_kb_with_travel_times(self.kb,source,rows)
        self.assertEqual(result['travel_times'],self.kb['travel_times'])

    def test_other_modes_are_retained(self):
        other=copy.deepcopy(self.kb['travel_times'][0]);other.update(id='TT_JALAN_UJI',mode='jalan_kaki')
        self.kb['travel_times'].append(other)
        source,rows=self.fetch()
        result=update_kb_with_travel_times(self.kb,source,rows)
        self.assertIn(other,result['travel_times'])

    def test_unknown_new_pairs_remain_unknown(self):
        self.kb['travel_times']=[]
        source,rows=self.fetch(dry_run=True)
        result=update_kb_with_travel_times(self.kb,source,rows)
        self.assertEqual(len(result['travel_times']),12)
        self.assertTrue(all(r['status']=='unknown' and r['duration_min'] is None for r in result['travel_times']))

    def test_malformed_matrix_keeps_previous_data(self):
        self.payload['durations']=[[0],[0],[0],[0]]
        source,rows=self.fetch()
        result=update_kb_with_travel_times(self.kb,source,rows)
        self.assertEqual(result['travel_times'],self.kb['travel_times'])

    def test_straight_line_fallback_is_not_treated_as_a_road_route(self):
        self.payload['fallback_speed_cells']=[[0,1]]
        source,rows=self.fetch()
        self.assertEqual(source['verification_status'],'belum_diambil')
        self.assertTrue(all(r['status']=='unknown' for r in rows))

    def test_each_fetch_has_distinct_source_id(self):
        one,_=self.fetch();two,_=self.fetch()
        self.assertNotEqual(one['id'],two['id'])

    def test_source_id_collision_is_rejected(self):
        source,rows=self.fetch(source_id=self.kb['sources'][0]['id'])
        with self.assertRaises(ValueError):update_kb_with_travel_times(self.kb,source,rows)

    def test_invalid_mode_rejected_even_without_network(self):
        with self.assertRaises(ValueError):self.fetch(mode='pesawat',dry_run=True)
