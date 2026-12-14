"""Cakupan semua kartu portal dan pemetaan ke fakta aplikasi; tanpa jaringan."""
import copy
import json
import hashlib
import re
import shutil
import unittest
from pathlib import Path

from src.data_loader import load_knowledge, load_request
from src.planner import plan_packages
from src.presentation import present_results
from src.prolog_bridge import evaluate_candidate, filter_destinations

ROOT = Path(__file__).resolve().parents[1]


class PortalCatalogChecks(unittest.TestCase):
    def setUp(self):
        self.kb = load_knowledge(ROOT/'data/kb-nyata.json')
        self.catalog = json.loads((ROOT/'data/katalog-portal.json').read_text())
        self.sources = {s['id']: s for s in self.kb['sources']}
        self.report = json.loads((ROOT/'data/verification/portal-2026-12-01.json').read_text())

    def test_every_visible_portal_entry_maps_to_a_destination(self):
        home = (ROOT/'data'/self.sources[self.catalog['source_id']]['local_file']).read_text()
        links = set(re.findall(r'href="(https://tiketwisata\.surabaya\.go\.id/destination/[^"#]+)"', home))
        self.assertEqual(links, {e['url'] for e in self.catalog['entries']})
        self.assertEqual(len(links), 14)
        catalog_ids = {e['destination_id'] for e in self.catalog['entries']}
        kb_ids = {d['id'] for d in self.kb['destinations']}
        self.assertEqual(len(catalog_ids), 13)
        self.assertTrue(catalog_ids <= kb_ids)
        self.assertEqual(catalog_ids, {f'DEST{number:03d}' for number in range(1, 14)})
        self.assertEqual(len(kb_ids), 80)
        self.assertTrue(kb_ids - catalog_ids)

    def test_jamboree_ticket_variants_are_one_place_with_age_specific_tariffs(self):
        entries = [e for e in self.catalog['entries'] if 'Jamboree' in e['name']]
        self.assertEqual(len(entries), 2)
        self.assertEqual({e['destination_id'] for e in entries}, {'DEST013'})
        tariffs = [t for t in self.kb['tariffs'] if t['destination_id'] == 'DEST013']
        self.assertEqual({t['visitor_category'] for t in tariffs},
                         {'wni_dewasa','wna_dewasa','wni_anak','wna_anak'})
        self.assertEqual({t['amount_rp'] for t in tariffs if 'dewasa' in t['visitor_category']}, {20000})
        self.assertEqual({t['amount_rp'] for t in tariffs if 'anak' in t['visitor_category']}, {5000})

    def test_unavailable_api_dates_are_not_converted_to_closed(self):
        unknown = [s for s in self.kb['schedules']
                   if s['status'] is None and s.get('date')
                   and '2026-12-01' <= s['date'] <= '2026-12-07']
        self.assertEqual(len(unknown), 20)
        for schedule in unknown:
            self.assertFalse(schedule['complete'])
            self.assertEqual(schedule['windows'], [])
            captures = [json.loads((ROOT/'data'/self.sources[sid]['local_file']).read_text())
                        for sid in schedule['source_ids']]
            self.assertTrue(any(c['rc'] != 'SUCCESS' or
                                'Tiket Online sedang Tutup' in c['data']['status'].get('message','')
                                for c in captures))
        self.assertTrue(all(not r['available'] for e in self.catalog['entries']
                            for r in e['session_responses'] if r['date'] in {'2026-12-08','2026-12-09'}))
        window = self.kb.get('metadata', {}).get('schedule_window')
        if window:
            self.assertEqual(window['days'], 7)
            report = json.loads((ROOT / 'data' / window['crawler_report']).read_text())
            self.assertEqual(report['reference_date'], window['reference_date'])
            self.assertEqual(report['window']['from'], window['from'])
            self.assertEqual(report['window']['to'], window['to'])

    def test_operational_windows_include_only_available_dated_sessions(self):
        snapshot_schedules = [s for s in self.kb['schedules']
                              if s['destination_id'] not in {'DEST001','DEST002','DEST003'}
                              and (not s.get('date') or s['date'] <= '2026-12-07')]
        self.assertEqual(len(snapshot_schedules), 1912)
        portal_schedules = [s for s in self.kb['schedules']
                            if s['status_basis'] == 'portal_reservasi_bertanggal']
        self.assertGreaterEqual(len(portal_schedules), 70)
        for schedule in portal_schedules:
            captures = [json.loads((ROOT/'data'/self.sources[sid]['local_file']).read_text())
                        for sid in schedule['source_ids']]
            if schedule['status'] == 'open':
                self.assertTrue(schedule['windows'])
                for capture in captures:
                    self.assertTrue(capture['data']['status']['is_open'])
                    available = []
                    for shift in capture['data'].get('shifts', []):
                        if shift['status']['is_open']:
                            start,end = shift['time'].split(' - ')
                            minute = lambda value: int(value[:2])*60+int(value[3:])
                            available.append({'open_min':minute(start),'close_min':minute(end)})
                    self.assertTrue(all(w in available for w in schedule['windows']))
            if schedule['status'] == 'closed':
                self.assertEqual(schedule['windows'], [])
                self.assertTrue(all(c['rc']=='SUCCESS' and not c['data']['status']['is_open'] for c in captures))

        non_portal_schedules = [s for s in snapshot_schedules
                               if s['status_basis'] != 'portal_reservasi_bertanggal']
        self.assertEqual(len(non_portal_schedules), 1842)
        for schedule in non_portal_schedules:
            self.assertTrue(schedule['source_ids'])
            self.assertTrue(schedule['complete'])
            self.assertIn(schedule['status'], {'open', 'closed'})
            if schedule['status'] == 'open':
                self.assertTrue(schedule['windows'])
            else:
                self.assertEqual(schedule['windows'], [])

    def test_kenjeran_weekend_and_museum_nationality_prices_remain_distinct(self):
        def amount(dest, category, day):
            return next(t['amount_rp'] for t in self.kb['tariffs']
                        if t['destination_id']==dest and t['visitor_category']==category and t['date']==day)
        self.assertEqual(amount('DEST004','wni_umum','2026-12-01'),10000)
        self.assertEqual(amount('DEST004','wni_umum','2026-12-05'),15000)
        self.assertEqual(amount('DEST007','wni_umum','2026-12-01'),5000)
        self.assertEqual(amount('DEST007','wna_umum','2026-12-01'),15000)
        self.assertTrue(any(c.get('destination_id')=='DEST007' and c.get('category')=='wna_umum'
                            and c.get('selected')==15000 for c in self.report['conflicts_and_messages']))

    def test_prices_from_dated_api_match_the_selected_category(self):
        for tariff in self.kb['tariffs']:
            refs = tariff.get('field_sources',{}).get('amount_rp',[])
            if not refs or not refs[0].startswith('SRC_PORTAL_API_'): continue
            data = json.loads((ROOT/'data'/self.sources[refs[0]]['local_file']).read_text())['data']
            category = tariff['visitor_category']
            nation = 'wna' if category.startswith('wna_') else 'wni'
            label = ('Pelajar Non Surabaya' if 'pelajar_non_surabaya' in category else
                     'Pelajar Surabaya' if 'pelajar_surabaya' in category else 'Umum')
            self.assertEqual(tariff['amount_rp'],next(p['amount'] for p in data['nationality'][nation]['prices'] if p['label']==label))

    def test_missing_monday_price_is_not_invented_from_other_weekdays(self):
        self.assertFalse(any(t['destination_id']=='DEST006' and t['date']=='2026-12-07' for t in self.kb['tariffs']))

    def test_siola_monday_price_uses_its_explicit_source_without_opening_the_museum(self):
        tariffs = [t for t in self.kb['tariffs']
                   if t['destination_id']=='DEST003' and t['date']=='2026-12-07']
        self.assertEqual({t['visitor_category']:t['amount_rp'] for t in tariffs},
                         {'wni_umum':7000,'wna_umum':7000,
                          'pelajar_surabaya':0,'pelajar_non_surabaya':3500})
        self.assertTrue(all(t['field_sources']['amount_rp']==['SRC_PORTAL_PRICE_20261201']
                            for t in tariffs))
        schedule=next(s for s in self.kb['schedules']
                      if s['destination_id']=='DEST003' and s['date']=='2026-12-07')
        self.assertEqual(schedule['status'],'closed')
        self.assertTrue(all(t['amount_rp']==15000 for t in self.kb['tariffs']
                            if t['id']=='TAR_DEST003_WNA_UMUM'))

    def test_museum_wheelchair_fact_uses_the_exact_osm_element(self):
        museum=next(d for d in self.kb['destinations'] if d['id']=='DEST009')
        self.assertIs(museum['facilities']['akses_kursi_roda'],True)
        refs=museum['field_sources']['facilities.akses_kursi_roda']
        self.assertEqual(refs,['SRC_PORTAL_OSM_20261201'])
        osm=json.loads((ROOT/'data'/self.sources[refs[0]]['local_file']).read_text())
        element=next(e for e in osm['elements'] if e['type']=='way' and e['id']==450529576)
        self.assertEqual(element['tags']['name'],'Museum Olahraga Surabaya')
        self.assertEqual(element['tags']['wheelchair'],'yes')
        location=next(l for l in self.kb['locations'] if l['id']==museum['location_id'])
        self.assertIs(location['access_point_verified'],False)

    def test_example_keeps_confirmed_age_groups_separate_from_student_eligibility(self):
        request=load_request(ROOT/'data/permintaan-portal.json',self.kb)
        self.assertEqual({v['visitor_category']:v['count'] for v in request['visitor_counts']},
                         {'wni_dewasa':1,'wni_anak':1})
        for group in request['visitor_counts']:
            self.assertEqual(group['tariff_categories']['DEST013'],group['visitor_category'])
            self.assertEqual(group['tariff_categories']['DEST003'],'wni_umum')
            self.assertEqual(group['condition_evidence'],{})

    def test_location_matches_and_unverified_access_points_are_explicit(self):
        locations = {l['id']:l for l in self.kb['locations']}
        self.assertEqual((locations['LOC005']['latitude'],locations['LOC005']['longitude']),(-7.2378,112.795538))
        self.assertEqual((locations['LOC014']['latitude'],locations['LOC014']['longitude']),
                         (-7.3198122,112.7187174))
        for match in self.report['locations']:
            location = locations[match['location_id']]
            self.assertFalse(location['access_point_verified'])
            if match['match'] and 'osm_id' in match['match']:
                capture = json.loads((ROOT/'data'/self.sources[location['source_ids'][0]]['local_file']).read_text())
                element = next(e for e in capture['elements'] if e['type']==match['match']['osm_type'] and e['id']==match['match']['osm_id'])
                point = element.get('center',element)
                self.assertEqual((location['latitude'],location['longitude']),(point['lat'],point['lon']))

    def test_jamboree_coordinate_matches_public_place_identity_and_result_link(self):
        location=next(l for l in self.kb['locations'] if l['id']=='LOC014')
        source=self.sources[location['coordinate_source_id']]
        evidence=json.loads((ROOT/'data'/source['local_file']).read_text())
        self.assertEqual(evidence['place_name'],'Jamboree Playland')
        self.assertEqual(evidence['category'],'Kolam Renang')
        self.assertEqual(evidence['official_website'],'https://tiketwisata.surabaya.go.id/')
        point=re.search(r'!3d(-?[\d.]+)!4d(-?[\d.]+)',source['url'])
        self.assertIsNotNone(point)
        self.assertEqual(tuple(map(float,point.groups())),(location['latitude'],location['longitude']))
        self.assertEqual(evidence['coordinates'],{'latitude':location['latitude'],'longitude':location['longitude']})
        self.assertIs(evidence['access_point_verified'],False)
        self.assertIs(location['access_point_verified'],False)
        self.assertEqual(source['snapshot_format'],'public_place_observation')

    def test_full_travel_matrix_retains_unknown_coordinate_pairs(self):
        locations = {l['id']:l for l in self.kb['locations']}
        travel = self.kb['travel_times']
        self.assertEqual(len(travel),len(locations)*(len(locations)-1))
        self.assertEqual(sum(row['status']=='unknown' for row in travel),0)
        self.assertEqual(sum('LOC014' in (row['origin_id'],row['destination_id']) for row in travel),
                         2*(len(locations)-1))
        self.assertEqual(len({(t['origin_id'],t['destination_id'],t['mode']) for t in travel}),len(travel))
        for row in travel:
            missing = any(locations[row[key]]['latitude'] is None for key in ('origin_id','destination_id'))
            if missing:
                self.assertEqual(row['status'],'unknown')
                self.assertIsNone(row['duration_min'])
            else:
                self.assertEqual(row['status'],'estimated')
                self.assertIsNotNone(row['duration_min'])

    def test_transport_activity_duration_uses_sourced_estimates(self):
        request = load_request(ROOT/'data/permintaan-portal.json',self.kb)
        expected = {'DEST010':120,'DEST011':15}
        for did,minutes in expected.items():
            dest = next(d for d in self.kb['destinations'] if d['id']==did)
            entry = next(d for d in request['visit_durations'] if d['destination_id']==did)
            self.assertTrue(dest['returns_to_start'])
            self.assertEqual(entry['duration_min'],minutes)
            self.assertIn('estimasi',entry['basis'])
            self.assertTrue(entry['source_ids'])
            self.assertTrue(dest['visit_notes'])

    def test_new_source_check_retains_unpublished_dates_as_unknown(self):
        report=json.loads((ROOT/'data/verification/pemeriksaan-jadwal-2026-12-01.json').read_text())
        self.assertEqual(report['requested_date'],'2026-12-07')
        self.assertEqual(len(report['captures']),8)
        for capture in report['captures']:
            path=ROOT/'data'/capture['local_file']
            self.assertEqual(capture['status'],200)
            self.assertEqual(hashlib.sha256(path.read_bytes()).hexdigest(),capture['sha256'])
            if capture['name'].endswith('_api'):
                payload=json.loads(path.read_text())
                self.assertEqual(payload['rc'],'ERR_BAD_REQUEST')
                self.assertIsNone(payload['data'])
                self.assertFalse(capture['data_available'])
        schedules=[s for s in self.kb['schedules'] if s['date']=='2026-12-07'
                   and s['destination_id'] in {'DEST010','DEST011','DEST013'}]
        self.assertEqual(len(schedules),3)
        self.assertTrue(all(s['status'] is None and not s['complete'] for s in schedules))

    def test_consolidated_transport_notes_keep_registration_cost_and_trip_requirements(self):
        destinations={d['id']:d for d in self.kb['destinations']}
        for did in ('DEST010','DEST011'):
            self.assertEqual(len(destinations[did]['visit_notes']),1)
        bus=destinations['DEST010']['visit_notes'][0]
        for detail in ('09.00','30 menit','TIC Balai Pemuda','kembali','HTM','November 2026','Desember'):
            self.assertIn(detail,bus)
        boat=destinations['DEST011']['visit_notes'][0]
        for detail in ('07.50','12.50','17.50','kembali di Taman Prestasi','debit air','cuaca','durasi satu putaran'):
            self.assertIn(detail,boat)
        for tariff in self.kb['tariffs']:
            if tariff['destination_id'] in ('DEST010','DEST011'):
                self.assertIn(destinations[tariff['destination_id']]['visit_notes'][0],
                              tariff['registration_notes'])


@unittest.skipUnless(shutil.which('swipl'),'Memerlukan SWI-Prolog')
class PortalDecisionChecks(unittest.TestCase):
    def setUp(self):
        self.kb = load_knowledge(ROOT/'data/kb-nyata.json')
        self.request = load_request(ROOT/'data/permintaan-portal.json',self.kb)
        self.request['date']='2026-12-07'

    def test_expanded_weekday_example_evaluates_every_route_and_finds_verified_pair(self):
        plan = plan_packages(self.kb,self.request)
        self.assertEqual(plan['evaluated_count'],
                         len(self.kb['destinations'])*(len(self.kb['destinations'])-1))
        self.assertTrue(plan['search_complete'])
        feasible = {tuple(p['route']): p['ticket_total_rp'] for p in plan['ranked_feasible']}
        self.assertEqual(len(feasible),1378)
        self.assertEqual(feasible[('DEST004','DEST007')],30000)
        self.assertEqual(feasible[('DEST007','DEST004')],30000)
        self.assertTrue(plan['uncertain'])

    def test_missing_data_priority_separates_pending_routes_from_rejected_routes(self):
        plan=plan_packages(self.kb,self.request)
        text=present_results(plan,self.kb)
        pending=text.split('Informasi yang perlu dilengkapi pada kandidat belum pasti:')[1]
        pending=pending.split('Kekurangan tambahan pada kandidat yang sudah gugur:')[0]
        self.assertNotIn('DEST006.tariff',pending)
        pending_lines=[line for line in pending.splitlines() if line.strip().startswith('- ')]
        self.assertEqual(len(pending_lines),3)
        self.assertTrue(all(re.search(r'\(\d+ kandidat\)$',line) for line in pending_lines))
        def count_with_reference(reference):
            return sum(1 for result in plan['uncertain']
                       if any(item['reference']==reference for item in result['missing_information']))
        for reference in ('SCH_DEST010_20261207 [schedule]','SCH_DEST013_20261207 [schedule]'):
            line=next(line for line in pending_lines if reference in line)
            self.assertTrue(line.endswith(f'({count_with_reference(reference.split()[0])} kandidat)'))
        rejected=text.split('Kekurangan tambahan pada kandidat yang sudah gugur:')[1]
        self.assertIn('DEST006.tariff.wni_umum [tariff]',rejected)
        self.assertIn('jumlah per alasan dapat tumpang tindih',text)
        verbose=present_results(plan,self.kb,verbose=True)
        self.assertIn('Kekurangan data pada kandidat yang sudah gugur:',verbose)
        self.assertIn('SCH_DEST010_20261207 [schedule]',verbose)
        self.assertEqual(len(plan['uncertain']),355)

    def test_date_outside_portal_snapshot_remains_unknown_for_all_places(self):
        self.request['date']='2026-12-09'
        kb=copy.deepcopy(self.kb)
        portal_ids={s['destination_id'] for s in kb['schedules']
                    if s['status_basis']=='portal_reservasi_bertanggal'}
        kb['destinations']=[d for d in kb['destinations'] if d['id'] in portal_ids]
        kb['schedules']=[s for s in kb['schedules']
                         if s['status_basis']=='portal_reservasi_bertanggal']
        kb['tariffs']=[t for t in kb['tariffs'] if t['destination_id'] in portal_ids]
        request=copy.deepcopy(self.request)
        for group in request['visitor_counts']:
            group['tariff_categories']={k:v for k,v in group['tariff_categories'].items()
                                        if k in portal_ids}
        request['visit_durations']=[v for v in request['visit_durations']
                                    if v['destination_id'] in portal_ids]
        result=filter_destinations(kb,request)
        self.assertEqual(result['matched'],[])
        self.assertEqual(result['infeasible'],[])
        self.assertEqual(len(result['uncertain']),len(kb['destinations']))

    def test_jamboree_schedule_remains_unknown_after_travel_is_resolved(self):
        result=evaluate_candidate(self.kb,self.request,['DEST007','DEST013'])
        self.assertEqual(result['status'],'belum_dapat_dipastikan')
        self.assertTrue(any(c['rule_id']=='R05' and c['outcome']=='pass' for c in result['checks']))
        self.assertFalse(any(m['reference'].startswith('TT_OSRM_') for m in result['missing_information']))
        self.assertTrue(any(m['field']=='schedule' for m in result['missing_information']))

    def test_confirmed_adult_and_child_pay_different_jamboree_prices_without_assuming_open(self):
        result=evaluate_candidate(self.kb,self.request,['DEST007','DEST013'])
        jamboree=next(v for v in result['visits'] if v['destination_id']=='DEST013')
        self.assertEqual(jamboree['ticket_subtotal_rp'],25000)
        self.assertEqual(result['ticket_total_rp'],35000)
        self.assertEqual(result['status'],'belum_dapat_dipastikan')
        self.assertFalse(any(m['field']=='tariff' for m in result['missing_information']))

    def test_missing_transport_schedules_are_reported_without_duration_gap(self):
        result=evaluate_candidate(self.kb,self.request,['DEST010','DEST011'])
        self.assertEqual(result['status'],'belum_dapat_dipastikan')
        for did in ('DEST010','DEST011'):
            self.assertFalse(any(m['reference']==did and m['field']=='visit_duration_min'
                                 for m in result['missing_information']))
            self.assertTrue(any(m['reference']=='SCH_'+did+'_20261207' and m['field']=='schedule'
                                for m in result['missing_information']))

    def test_booking_information_reaches_engine_notes_with_duration_estimate(self):
        result=evaluate_candidate(self.kb,self.request,['DEST010','DEST011'])
        notes=' '.join(n['note'] for n in result['registration_notes'])
        self.assertIn('H-1 mulai pukul 09.00',notes)
        self.assertIn('07.50',notes)
        self.assertIn('12.50',notes)
        self.assertIn('17.50',notes)
        self.assertEqual(result['status'],'belum_dapat_dipastikan')
