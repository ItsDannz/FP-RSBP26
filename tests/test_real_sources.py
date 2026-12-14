"""Cocokkan KB nyata dengan snapshot sumber, tanpa meminta jaringan saat tes."""
import csv
import hashlib
import json
import shutil
import unittest
import zipfile
from pathlib import Path

from src.data_loader import knowledge_warnings, load_knowledge, load_request, summarize_knowledge_completeness
from src.planner import plan_packages
from src.prolog_bridge import filter_destinations

ROOT = Path(__file__).resolve().parents[1]


class VerifiedSources(unittest.TestCase):
    def setUp(self):
        self.kb = load_knowledge(ROOT / 'data/kb-nyata.json')
        self.sources = {s['id']: s for s in self.kb['sources']}
        self.audit = json.loads((ROOT / 'data/verification/2026-12-01.json').read_text())

    def test_local_source_snapshots_keep_original_hashes(self):
        snapshots = [s for s in self.kb['sources'] if s.get('local_file')]
        self.assertGreaterEqual(len(snapshots), 26)
        for source in snapshots:
            with self.subTest(source=source['id']):
                self.assertNotEqual(source.get('snapshot_status'), 'tidak_tersedia')
                path = ROOT / 'data' / source['local_file']
                self.assertEqual(hashlib.sha256(path.read_bytes()).hexdigest(), source['sha256'])
                metadata = path.with_name(path.name + '.metadata.json')
                if metadata.exists():
                    capture = json.loads(metadata.read_text())
                    self.assertEqual(capture['status'], 200)
                    self.assertEqual(capture['sha256'], source['sha256'])
                    self.assertEqual(capture['url'], source['url'])

    def test_reverified_snapshots_keep_new_hashes_and_audit_trail(self):
        old = json.loads((ROOT / 'data/verification/snapshot-2026-12-13.json').read_text())
        report = json.loads((ROOT / 'data/verification/snapshot-reverifikasi-2026-12-13.json').read_text())
        old_rows = {row['id']: row for row in old['sources']}
        rows = {row['id']: row for row in report['sources']}
        self.assertEqual(set(rows), set(old_rows))
        self.assertEqual(report['summary']['recaptured'], 29)
        self.assertEqual(report['summary']['still_unavailable'], 0)
        for source_id, row in rows.items():
            source = self.sources[source_id]
            self.assertTrue(source['snapshot_note'])
            if not row['file']:
                self.assertEqual(source['snapshot_status'], 'tidak_tersedia')
                self.assertNotIn('local_file', source)
                self.assertNotIn('sha256', source)
                self.assertEqual(source['verification_status'], 'perlu_verifikasi_ulang')
                continue
            self.assertEqual(source['retrieved_at'], '2026-12-13')
            self.assertEqual(source['local_file'], row['file'])
            self.assertEqual(source['sha256'], row['sha256'])
            path = ROOT / 'data' / source['local_file']
            self.assertEqual(hashlib.sha256(path.read_bytes()).hexdigest(), source['sha256'])
            self.assertEqual(source['snapshot_status'], 'diperbarui_20261213')
            self.assertEqual(source['previous_snapshot']['local_file'], old_rows[source_id]['local_file'])
            self.assertEqual(source['previous_snapshot']['sha256'], old_rows[source_id]['sha256'])
            if row['supported']:
                self.assertIn(source['verification_status'],
                              {'terverifikasi_snapshot_20261213', 'terverifikasi_halaman_resmi',
                               'terverifikasi_halaman_web', 'bukti_tangkapan_browser',
                               'arsip_pdf_pengguna', 'arsip_html_pengguna'})
            else:
                self.assertEqual(source['verification_status'], 'perlu_verifikasi_ulang')

    def test_metadata_report_references_exist(self):
        for key, value in self.kb.get('metadata', {}).items():
            if not isinstance(value, str) or not value.endswith('.json'):
                continue
            path = ROOT / value if value.startswith('data/') else ROOT / 'data' / value
            self.assertTrue(path.exists(), f'{key} merujuk file yang tidak ada: {value}')

    def test_csv_origin_is_byte_identical_to_downloaded_kaggle_member(self):
        source = self.sources['SRC002']
        evidence = source['verification_evidence']
        with zipfile.ZipFile(ROOT / 'data' / evidence['archive_file']) as archive:
            downloaded = archive.read(evidence['member'])
        self.assertEqual(downloaded, (ROOT / 'data' / source['local_file']).read_bytes())
        self.assertEqual(hashlib.sha256(downloaded).hexdigest(), source['sha256'])

    def test_coordinates_match_named_csv_rows_and_remain_unverified_entrances(self):
        with (ROOT / 'data' / self.sources['SRC002']['local_file']).open(newline='') as file:
            rows = {row['Place_Name']: row for row in csv.DictReader(file)}
        locations = {loc['id']: loc for loc in self.kb['locations']}
        for correction in self.audit['coordinate_corrections']:
            location = locations[correction['location_id']]
            row = rows[correction['dataset_place_name']]
            self.assertEqual((location['latitude'], location['longitude']),
                             (float(row['Lat']), float(row['Long'])))
            self.assertIs(location['access_point_verified'], False)
        warnings = knowledge_warnings(self.kb)
        self.assertFalse(any(w['code'] == 'identical_coordinates' for w in warnings))
        pending = next(w for w in warnings if w['code'] == 'unverified_access_points')
        self.assertTrue({'LOC002', 'LOC003', 'LOC004'} <= set(pending['references']))
        self.assertEqual(summarize_knowledge_completeness(self.kb)['unverified_access_point_location_ids'],
                         pending['references'])

    def test_all_dated_schedules_match_captured_portal_status_and_windows(self):
        original_schedules = [s for s in self.kb['schedules']
                              if s['destination_id'] in {'DEST001', 'DEST002', 'DEST003'}
                              and s['status_basis'] == 'portal_reservasi_bertanggal'
                              and '2026-12-01' <= (s.get('date') or '') <= '2026-12-07']
        self.assertEqual(len(original_schedules), 21)
        for schedule in original_schedules:
            with self.subTest(schedule=schedule['id']):
                source = self.sources[schedule['source_ids'][0]]
                captured = json.loads((ROOT / 'data' / source['local_file']).read_text())
                self.assertEqual(captured['rc'], 'SUCCESS')
                data = captured['data']
                self.assertTrue(source['url'].endswith(schedule['date'].replace('-', '')))
                self.assertEqual(schedule['status'], 'open' if data['status']['is_open'] else 'closed')
                windows = []
                for shift in data.get('shifts', []):
                    if shift['status']['is_open']:
                        start, end = shift['time'].split(' - ')
                        minutes = lambda value: int(value[:2]) * 60 + int(value[3:])
                        windows.append({'open_min': minutes(start), 'close_min': minutes(end)})
                self.assertEqual(schedule['windows'], windows)
                self.assertEqual(schedule['status_basis'], 'portal_reservasi_bertanggal')

    def test_general_prices_are_filled_with_weekday_difference_preserved(self):
        tariffs = {t['id']: t for t in self.kb['tariffs']}
        self.assertEqual(tariffs['TAR_DEST001_UMUM']['amount_rp'], 5000)
        self.assertEqual(tariffs['TAR_DEST001_UMUM_20261207']['amount_rp'], 500)
        self.assertEqual(tariffs['TAR_DEST002_UMUM']['amount_rp'], 8000)
        self.assertEqual(tariffs['TAR_DEST002_PELAJAR_NON_SURABAYA']['amount_rp'], 3000)
        for key in ('TAR_DEST001_UMUM', 'TAR_DEST002_UMUM'):
            self.assertEqual(tariffs[key]['field_sources']['amount_rp'], ['SRC010'])
        self.assertEqual(self.audit['price_list_extracted']['DEST001']['Senin']['wni']['Umum'], 500)

    def test_siola_price_conflict_keeps_specific_api_price_and_audit(self):
        tariff = next(t for t in self.kb['tariffs'] if t['id'] == 'TAR_DEST003_WNA_UMUM')
        self.assertEqual(tariff['amount_rp'], 15000)
        for source_id in tariff['field_sources']['amount_rp']:
            source = self.sources[source_id]
            data = json.loads((ROOT / 'data' / source['local_file']).read_text())['data']
            self.assertEqual(next(p['amount'] for p in data['nationality']['wna']['prices']
                                  if p['label'] == 'Umum'), tariff['amount_rp'])
        decision = self.audit['source_precedence'][0]
        self.assertEqual((decision['general_price_list'], decision['selected']), (7000, 15000))

    def test_facility_claims_record_snapshot_visibility(self):
        report = json.loads((ROOT / 'data/verification/snapshot-reverifikasi-2026-12-13.json').read_text())
        rows = {row['id']: row for row in report['sources']}
        current = {d['id']: d for d in self.kb['destinations']}
        self.assertEqual(len(self.audit['facility_claims_requiring_verification']), 5)
        for claim in self.audit['facility_claims_requiring_verification']:
            dest, _, facility = claim['reference'].split('.')
            field = f'facilities.{facility}'
            self.assertIs(current[dest]['facilities'][facility], True)
            self.assertIn('Google Maps', current[dest]['facility_verification_notes'][facility])
            refs = current[dest]['field_sources'][field]
            self.assertTrue(refs)
            for source_id in refs:
                self.assertIn(source_id, rows)
                self.assertTrue((ROOT / 'data' / self.sources[source_id]['local_file']).exists())
                expected = ('terverifikasi_snapshot_20261213' if rows[source_id]['supported']
                            else 'perlu_verifikasi_ulang')
                self.assertEqual(self.sources[source_id]['verification_status'], expected)
        self.assertTrue(rows['SRC_GMAPS_DEST001_DEST002_ABOUT_20261205']['supported'])
        self.assertTrue(rows['SRC_GMAPS_DEST001_DEST002_MUSHOLA_20261205']['supported'])
        self.assertTrue(rows['SRC_GMAPS_DEST003_MUSHOLA_20261205']['supported'])

    def test_original_travel_snapshot_keeps_coordinate_order_and_distinct_pairs(self):
        refresh = self.audit['travel_refresh']
        source = self.sources[refresh['source_id']]
        snapshot = json.loads((ROOT/'data'/refresh['snapshot_file']).read_text())
        coordinates = ';'.join(f"{loc['longitude']:.6f},{loc['latitude']:.6f}"
                               for loc in self.kb['locations'] if loc['id'] in {'LOC001','LOC002','LOC003','LOC004'})
        self.assertIn('/driving/' + coordinates + '?', source['url'])
        pairs = {(t['origin_id'], t['destination_id']) for t in snapshot['travel_times']}
        self.assertEqual(len(pairs), 12)
        for travel in snapshot['travel_times']:
            self.assertEqual(travel['source_ids'], [source['id']])
            self.assertEqual(travel['status'], 'estimated')
            self.assertGreater(travel['duration_min'], 0)


@unittest.skipUnless(shutil.which('swipl'), 'Memerlukan SWI-Prolog')
class VerifiedRealDecisions(unittest.TestCase):
    def setUp(self):
        self.kb = load_knowledge(ROOT / 'data/kb-nyata.json')
        self.request = load_request(ROOT / 'data/permintaan-nyata.json', self.kb)
        self.request['date'] = '2026-12-01'
        # These regression cases cover the original three-destination dataset;
        # the expanded portal catalog has its own decision tests.
        self.kb['destinations'] = [d for d in self.kb['destinations']
                                   if d['id'] in {'DEST001','DEST002','DEST003'}]
        self.kb['schedules'] = [row for row in self.kb['schedules']
                                if row['destination_id'] in {'DEST001','DEST002','DEST003'}
                                and row['status_basis'] == 'portal_reservasi_bertanggal']
        self.kb['tariffs'] = [row for row in self.kb['tariffs']
                              if row['destination_id'] in {'DEST001','DEST002','DEST003'}]

    def test_current_pairs_fail_on_verified_closure_with_known_prices(self):
        report = plan_packages(self.kb, self.request)
        self.assertEqual(report['search_status'], 'tidak_ada_paket_layak')
        self.assertEqual(len(report['infeasible']), 6)
        self.assertEqual(report['uncertain'], [])
        totals = {frozenset(('DEST001', 'DEST002')): 26000,
                  frozenset(('DEST001', 'DEST003')): 24000,
                  frozenset(('DEST002', 'DEST003')): 30000}
        for result in report['infeasible']:
            self.assertEqual(result['ticket_total_rp'], totals[frozenset(result['route'])])
            self.assertEqual(result['missing_information'], [])
            self.assertTrue(any(c['rule_id'] == 'R04' for c in result['violations']))

    def test_single_destination_query_can_select_siola_without_claiming_package(self):
        report = filter_destinations(self.kb, self.request, categories=['budaya', 'edukasi'])
        self.assertEqual([d['destination_id'] for d in report['matched']], ['DEST003'])
        self.assertEqual(report['uncertain'], [])
        self.assertEqual({d['destination_id'] for d in report['infeasible']}, {'DEST001', 'DEST002'})

    def test_outside_snapshot_period_does_not_inherit_open_or_closed_status(self):
        self.request['date'] = '2026-12-08'
        report = filter_destinations(self.kb, self.request, categories=['budaya'])
        self.assertEqual(report['matched'], [])
        self.assertEqual(report['infeasible'], [])
        self.assertEqual(len(report['uncertain']), 3)
        self.assertTrue(all(any(m['field'] == 'schedule' for m in result['missing_information'])
                            for result in report['uncertain']))


@unittest.skipUnless(shutil.which('swipl'), 'Memerlukan SWI-Prolog')
class VerifiedFacilityEvidence(unittest.TestCase):
    def setUp(self):
        self.kb = load_knowledge(ROOT / 'data/kb-nyata.json')
        self.request = load_request(ROOT / 'data/permintaan-portal.json', self.kb)

    def test_kenjeran_accessibility_supports_cq1(self):
        request = dict(self.request)
        request['required_facilities'] = ['akses_kursi_roda', 'tempat_ibadah']
        report = filter_destinations(self.kb, request,
                                     categories=['budaya', 'alam', 'rekreasi', 'kuliner'],
                                     mode='schedule')
        self.assertIn('DEST004', [row['destination_id'] for row in report['matched']])

    def test_museum_olahraga_prayer_conflict_remains_unknown(self):
        dest = next(row for row in self.kb['destinations'] if row['id'] == 'DEST009')
        self.assertIsNone(dest['facilities']['tempat_ibadah'])
        self.assertIn('Konflik', dest['facility_verification_notes']['tempat_ibadah'])
        report = json.loads((ROOT / 'data/verification/facility-2026-12-03.json').read_text())
        conflict = next(row for row in report['conflicts']
                        if row['destination_id'] == 'DEST009' and row['field'] == 'facilities.tempat_ibadah')
        self.assertIsNone(conflict['value'])

    def test_unavailable_facility_evidence_is_not_invented(self):
        dest = next(row for row in self.kb['destinations'] if row['id'] == 'DEST007')
        self.assertIsNone(dest['facilities']['akses_kursi_roda'])
        self.assertIn('Tidak ditemukan', dest['facility_verification_notes']['akses_kursi_roda'])
        report = json.loads((ROOT / 'data/verification/facility-2026-12-03.json').read_text())
        target = next(row for row in report['targets']
                      if row['destination_id'] == 'DEST007' and row['field'] == 'facilities.akses_kursi_roda')
        self.assertIsNone(target['value'])
        self.assertEqual(target['confidence'], 'tidak_ditemukan')

    def test_child_friendly_evidence_supports_cq2(self):
        request = dict(self.request)
        request['required_facilities'] = ['ramah_anak']
        report = filter_destinations(self.kb, request,
                                     categories=['budaya', 'alam', 'rekreasi', 'kuliner'],
                                     mode='visit')
        matched = {row['destination_id'] for row in report['matched']}
        self.assertTrue({'DEST004', 'DEST007'}.issubset(matched))
