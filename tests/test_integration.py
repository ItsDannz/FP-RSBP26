"""Uji integrasi melalui SWI-Prolog asli, bukan hasil acuan yang ditampilkan ulang."""
import copy
import json
import shutil
import subprocess
import unittest
from pathlib import Path

from scripts.convert_facts import convert
from scripts.evaluate_cq import evaluate_cq
from src.data_loader import (load_knowledge, load_request, request_warnings,
                             validate_knowledge, validate_request)
from src.main import present_results, present_destination_results
from src.planner import apply_test_case_overrides, plan_packages, rank_feasible
from src.prolog_bridge import evaluate_candidate, filter_destinations, summarize_candidate_results

ROOT = Path(__file__).resolve().parents[1]


@unittest.skipUnless(shutil.which('swipl'), 'Memerlukan SWI-Prolog')
class IntegrationChecks(unittest.TestCase):
    def setUp(self):
        self.kb = load_knowledge(ROOT/'examples/kb-simulasi.json')
        self.request = load_request(ROOT/'examples/permintaan.json', self.kb)

    def evaluate(self, kb=None, request=None, route=None):
        return evaluate_candidate(kb or self.kb, request or self.request, route or ['SIM_A','SIM_B'])

    def test_sixteen_reference_cases_through_real_bridge(self):
        cases = json.loads((ROOT/'examples/kasus-uji.json').read_text())['cases']
        for case in cases:
            with self.subTest(case=case['id']):
                kb, request = apply_test_case_overrides(self.kb,self.request,case)
                result = self.evaluate(kb,request,case['route'])
                for key, expected in case.get('expected_fields',{}).items():
                    self.assertEqual(result[key],expected)
                for expected in case.get('expected_visit_fields',[]):
                    visit = next(v for v in result['visits'] if v['destination_id']==expected['destination_id'])
                    for key,value in expected.items(): self.assertEqual(visit[key],value)
                for state in ('pass','fail','unknown'):
                    for rule in case.get(f'required_{state}_rules',[]):
                        self.assertTrue(any(c['rule_id']==rule and c['outcome']==state for c in result['checks']))
                refs = {m['reference'] for m in result['missing_information']}
                self.assertTrue(set(case.get('required_missing_references',[]))<=refs)

    def test_complete_search_and_ranking(self):
        result = plan_packages(self.kb,self.request)
        self.assertTrue(result['search_complete'])
        self.assertEqual(result['evaluated_count'],12)
        self.assertEqual([len(result[k]) for k in ('ranked_feasible','uncertain','infeasible')],[4,5,3])
        top = result['ranked_feasible'][0]
        self.assertEqual((top['route'],top['ticket_total_rp'],top['finish_min']),(['SIM_C','SIM_B'],50000,690))

    def test_limited_search_does_not_claim_global_best(self):
        result = plan_packages(self.kb,self.request,max_candidates=1)
        self.assertFalse(result['search_complete'])
        self.assertEqual(result['search_status'],'layak_ditemukan_pencarian_belum_lengkap')

    def test_unknown_score_is_not_replaced_by_a_number(self):
        self.kb['destinations'][0]['categories']=[]
        result = plan_packages(self.kb,self.request)
        self.assertFalse(result['ranking_complete'])
        self.assertEqual(len(result['unranked_feasible']),2)
        self.assertTrue(all(e['preference_score'] is None for e in result['unranked_feasible']))
        text = present_results(result,self.kb)
        self.assertIn('Peringkat belum lengkap',text)
        self.assertIn('BELUM DAPAT DIPERINGKAT',text)

    def test_direct_ranking_excludes_unknown_scores_without_mutating_results(self):
        known = self.evaluate()
        unknown = copy.deepcopy(known);unknown['preference_score']=None
        self.assertEqual(rank_feasible([unknown,known]),[known])
        self.assertIsNone(unknown['preference_score'])

    def test_closed_destination_suggests_date_or_destination(self):
        self.kb['schedules'][0].update(status='closed',windows=[])
        e = self.evaluate()
        summary = summarize_candidate_results(self.request,[e],False)
        self.assertEqual(summary['status'],'pencarian_belum_lengkap')
        self.assertEqual([s['action'] for s in summary['suggestions']],['pilih_tanggal_atau_destinasi_lain'])

    def test_insufficient_session_suggests_time_or_duration(self):
        self.kb['schedules'][0]['windows']=[{'open_min':540,'close_min':550}]
        e = self.evaluate()
        summary = summarize_candidate_results(self.request,[e],False)
        self.assertTrue(any(s['action']=='tinjau_jam_atau_durasi_kunjungan' for s in summary['suggestions']))

    def test_budget_proposal_has_computed_value_and_scope(self):
        self.request['budget_total_tickets_rp']=59999
        e = self.evaluate()
        report = summarize_candidate_results(self.request,[e],False)
        proposal = next(s for s in report['suggestions'] if s['action']=='tinjau_anggaran')
        self.assertEqual(proposal['value'],60000)
        self.assertEqual(proposal['route'],['SIM_A','SIM_B'])
        self.assertEqual(self.request['budget_total_tickets_rp'],59999)

    def test_cap_failure_references_request_and_suggests(self):
        self.request['max_ticket_per_person_rp']=15000
        self.request['budget_total_tickets_rp']=1000000
        e = self.evaluate()
        self.assertEqual(e['status'],'tidak_layak')
        fails = [c for c in e['checks'] if c['rule_id']=='R03' and c['outcome']=='fail']
        self.assertTrue(any('request.max_ticket_per_person_rp' in c['references'] for c in fails))
        report = summarize_candidate_results(self.request,[e],False)
        self.assertTrue(any(s['action']=='tinjau_batas_tiket' for s in report['suggestions']))

    def test_budget_failure_with_unknown_total_still_suggests(self):
        altered = copy.deepcopy(self.kb)
        next(t for t in altered['tariffs'] if t['id']=='TAR_A_UMUM')['amount_rp']=None
        self.request['budget_total_tickets_rp']=10000
        e = evaluate_candidate(altered,self.request,['SIM_A','SIM_B'])
        self.assertIsNone(e['ticket_total_rp'])
        report = summarize_candidate_results(self.request,[e],False)
        self.assertTrue(any(s['action']=='tinjau_anggaran' for s in report['suggestions']))

    def test_preferred_facility_unknown_is_note_not_blocker(self):
        self.request['preferred_facilities']=['toilet']
        e = self.evaluate()
        self.assertEqual(e['status'],'layak')
        self.assertTrue(any(n['facility']=='toilet' and n['state'] is None
                            for n in e['preferred_facility_notes']))

    def test_preferred_facility_score_and_tiebreak(self):
        self.request['preferred_facilities']=['tempat_ibadah']
        e = self.evaluate()
        self.assertEqual(e['preferred_facility_score'],1)
        high={'status':'layak','preference_score':2,'preferred_facility_score':1,
              'ticket_total_rp':50000,'finish_min':700,'route':['A','B']}
        low={'status':'layak','preference_score':2,'preferred_facility_score':0,
             'ticket_total_rp':50000,'finish_min':700,'route':['C','D']}
        self.assertEqual(rank_feasible([low,high])[0]['route'],['A','B'])

    def test_cumulative_per_person_cap(self):
        self.request['max_total_per_person_rp']=30000
        self.assertEqual(self.evaluate()['status'],'layak')
        self.request['max_total_per_person_rp']=29999
        e = self.evaluate()
        self.assertEqual(e['status'],'tidak_layak')
        self.assertTrue(any(c['rule_id']=='R03' and c['outcome']=='fail'
                            and 'request.max_total_per_person_rp' in c['references']
                            for c in e['checks']))

    def test_limited_real_search_prefilters_closed_destinations(self):
        real = load_knowledge(ROOT/'data/kb-nyata.json')
        request = load_request(ROOT/'data/permintaan-portal.json',real)
        report = plan_packages(real,request,max_candidates=10)
        self.assertEqual(report['selection_strategy'],'prefilter+spread')
        self.assertTrue(report['prefiltered_destinations'])
        self.assertGreaterEqual(len(report['ranked_feasible']),1)

    def test_uppercase_weekday_works_after_validation(self):
        self.kb['schedules'][0].update(date=None,day_of_week='SENIN')
        self.assertEqual(self.evaluate()['status'],'layak')

    def test_explicit_tariff_category_mapping(self):
        self.kb['tariffs'][0]['visitor_category']='lokal_umum'
        self.request['visitor_counts'][0]['tariff_categories']={'SIM_A':'lokal_umum'}
        self.assertEqual(self.evaluate()['ticket_total_rp'],60000)

    def condition_case(self, evidence):
        self.kb['tariffs'][0]['conditions']=['kartu_khusus']
        self.request['visitor_counts'][0]['condition_evidence']=evidence
        return self.evaluate()

    def test_verified_tariff_condition_allows_calculation(self):
        e = self.condition_case({'kartu_khusus':True})
        self.assertEqual((e['status'],e['ticket_total_rp']),('layak',60000))

    def test_unmet_tariff_condition_is_a_known_failure(self):
        e = self.condition_case({'kartu_khusus':False})
        self.assertEqual(e['status'],'tidak_layak')
        self.assertTrue(any(c['rule_id']=='R02' for c in e['violations']))

    def test_missing_tariff_evidence_remains_unknown(self):
        e = self.condition_case({})
        self.assertEqual(e['status'],'belum_dapat_dipastikan')
        self.assertTrue(any('condition_evidence.kartu_khusus' in m['reference'] for m in e['missing_information']))

    def test_missing_duration_does_not_abort_other_candidates(self):
        self.request['visit_durations']=[v for v in self.request['visit_durations'] if v['destination_id']!='SIM_A']
        result = plan_packages(self.kb,self.request)
        self.assertTrue(any(e['route']==['SIM_C','SIM_B'] for e in result['ranked_feasible']))
        self.assertTrue(any(e['route']==['SIM_A','SIM_B'] for e in result['uncertain']))

    def test_eight_cq_scenarios(self):
        report = evaluate_cq()
        for scenario in report['scenarios']:
            with self.subTest(cq=scenario['cq']):self.assertTrue(scenario['passed'])
        self.assertEqual(len(report['scenarios']),8)
        self.assertTrue(report['real_data']['cq4_real_passed'])

    def test_real_cli_uses_real_request(self):
        completed = subprocess.run(['python','-B','-m','src.main','--recommend','--kb','data/kb-nyata.json'],cwd=ROOT,capture_output=True,text=True,timeout=120)
        self.assertEqual(completed.returncode,0,completed.stderr)
        result = json.loads(completed.stdout)
        self.assertEqual(result['dataset_kind'],'nyata')
        real=load_knowledge(ROOT/'data/kb-nyata.json')
        self.assertEqual(result['evaluated_count'],len(real['destinations'])*(len(real['destinations'])-1))
        self.assertEqual(result['request_id'],'REQ_PORTAL_CONTOH')
        self.assertGreaterEqual(len(result['ranked_feasible']),1)
        self.assertEqual(result['request_warnings'],[])

    def test_real_cli_keeps_explicit_user_request(self):
        completed = subprocess.run(['python','-B','-m','src.main','--recommend','--kb','data/kb-nyata.json',
                                    '--request','data/permintaan-nyata.json'],cwd=ROOT,
                                   capture_output=True,text=True,timeout=120)
        self.assertEqual(completed.returncode,0,completed.stderr)
        result = json.loads(completed.stdout)
        self.assertEqual(result['request_id'],'REQ_NYATA_CONTOH')
        self.assertTrue(result['request_warnings'])

    def test_request_warnings_distinguish_complete_and_incomplete_requests(self):
        real = load_knowledge(ROOT/'data/kb-nyata.json')
        user = load_request(ROOT/'data/permintaan-nyata.json', real)
        portal = load_request(ROOT/'data/permintaan-portal.json', real)
        self.assertTrue(request_warnings(user, real))
        self.assertEqual(request_warnings(portal, real), [])
        outside = copy.deepcopy(portal)
        outside['date'] = '2026-12-10'
        codes = {w['code'] for w in request_warnings(outside, real)}
        self.assertIn('outside_verified_period', codes)

    def test_schedule_filter_does_not_require_visit_duration(self):
        request = copy.deepcopy(self.request)
        request['visit_durations'] = [v for v in request['visit_durations']
                                      if v['destination_id'] != 'SIM_B']
        auto = filter_destinations(self.kb, request, categories=['alam'])
        self.assertEqual({e['destination_id'] for e in auto['matched']}, {'SIM_B'})
        self.assertEqual(auto['matched'][0]['mode'], 'schedule')
        visit = filter_destinations(self.kb, request, categories=['alam'], mode='visit')
        self.assertEqual({e['destination_id'] for e in visit['uncertain']}, {'SIM_B'})
        self.assertTrue(any(m['field'] == 'visit_duration_min'
                            for m in visit['uncertain'][0]['missing_information']))

    def test_schedule_filter_reports_open_windows_without_start_time(self):
        report = filter_destinations(self.kb, self.request, categories=['alam'], mode='schedule')
        matched = report['matched'][0]
        self.assertEqual(matched['schedule_status'], 'buka')
        self.assertTrue(matched['windows'])
        self.assertIsNone(matched['visit']['start_min'])
        text = present_destination_results(report, self.kb)
        self.assertIn('Jadwal / Kunjungan', text)
        self.assertIn('buka', text)

    def test_invalid_filter_mode_is_rejected(self):
        with self.assertRaises(ValueError):
            filter_destinations(self.kb, self.request, categories=['alam'], mode='invalid')

    def test_bridge_keeps_knowledge_and_facts_unchanged(self):
        before = copy.deepcopy(self.kb)
        facts = (ROOT/'kb/facts.pl').read_bytes()
        self.evaluate()
        self.assertEqual(before,self.kb)
        self.assertEqual(facts,(ROOT/'kb/facts.pl').read_bytes())

    def add_promo(self, price=10000):
        promo = copy.deepcopy(self.kb['tariffs'][0])
        promo.update(id='TAR_A_PROMO',amount_rp=price,conditions=['punya_voucher'])
        self.kb['tariffs'].append(promo)

    def test_rejected_promo_does_not_disqualify_regular_tariff(self):
        self.add_promo()
        self.request['visitor_counts'][0]['condition_evidence']={'punya_voucher':False}
        e = self.evaluate()
        self.assertEqual((e['status'],e['ticket_total_rp']),('layak',60000))
        self.assertEqual(e['missing_information'],[])

    def test_rejected_tariff_with_unknown_price_is_ignored(self):
        self.add_promo(None)
        self.request['visitor_counts'][0]['condition_evidence']={'punya_voucher':False}
        self.assertEqual(self.evaluate()['ticket_total_rp'],60000)

    def test_pending_alternative_does_not_erase_valid_same_price_tariff(self):
        self.add_promo(20000)
        e = self.evaluate()
        self.assertEqual((e['status'],e['ticket_total_rp']),('layak',60000))

    def test_pending_alternative_price_keeps_conflict_unknown(self):
        self.add_promo()
        e = self.evaluate()
        self.assertEqual(e['status'],'belum_dapat_dipastikan')
        self.assertIsNone(e['ticket_total_rp'])

    def test_two_eligible_conflicting_prices_are_not_chosen_arbitrarily(self):
        self.add_promo()
        self.request['visitor_counts'][0]['condition_evidence']={'punya_voucher':True}
        self.assertEqual(self.evaluate()['status'],'belum_dapat_dipastikan')

    def test_rejected_and_pending_tariffs_remain_uncertain(self):
        self.kb['tariffs'][0]['conditions']=['kartu_khusus']
        self.add_promo()
        self.request['visitor_counts'][0]['condition_evidence']={'kartu_khusus':False}
        self.assertEqual(self.evaluate()['status'],'belum_dapat_dipastikan')

    def test_registration_note_is_preserved_without_changing_price_eligibility(self):
        self.kb['tariffs'][0]['registration_notes']=['Pendaftaran mengikuti ketentuan destinasi.']
        e = self.evaluate()
        self.assertEqual((e['status'],e['ticket_total_rp']),('layak',60000))
        self.assertEqual(e['registration_notes'][0]['status'],'tidak_dievaluasi_otomatis')
        self.assertEqual(e['registration_notes'][0]['source_ids'],['SIM_001'])

    def test_real_registration_note_does_not_request_age_evidence_for_pricing(self):
        kb=load_knowledge(ROOT/'data/kb-nyata.json')
        request=load_request(ROOT/'data/permintaan-nyata.json',kb)
        request['date']='2026-12-01'
        next(t for t in kb['tariffs'] if t['id']=='TAR_DEST001_UMUM')['amount_rp']=None
        e=self.evaluate(kb,request,['DEST001','DEST003'])
        self.assertIsNone(e['ticket_total_rp'])
        self.assertTrue(e['registration_notes'])
        self.assertTrue(any(m['reference']=='TAR_DEST001_UMUM' and m['field']=='amount_rp' for m in e['missing_information']))
        self.assertFalse(any('condition_evidence.anak_' in m['reference'] for m in e['missing_information']))

    def test_compact_output_still_explains_rejected_candidates(self):
        report=plan_packages(self.kb,self.request)
        text=present_results(report,self.kb)
        self.assertIn('3 tidak layak',text)
        self.assertIn('3 kandidat; fakta: SCH_A',text)
        self.assertNotIn('Jejak Aturan',text)
        self.assertLess(len(text.splitlines()),80)
        self.assertEqual(len(report['ranked_feasible']),4)
        self.assertIn('1 paket layak lain',text)

    def test_verbose_output_retains_checks_and_resolved_source(self):
        self.kb['sources'][0].update(url='https://example.invalid/simulasi',retrieved_at='2026-12-01')
        text=present_results(plan_packages(self.kb,self.request),self.kb,verbose=True)
        self.assertIn('Jejak Aturan',text)
        self.assertIn('https://example.invalid/simulasi',text)
        self.assertIn('diambil: 2026-12-01',text)
        self.assertIn('sumber: SIM_001',text)

    def test_missing_data_on_rejected_routes_is_not_presented_as_pending_feasibility(self):
        self.request['budget_total_tickets_rp']=1
        report=plan_packages(self.kb,self.request)
        self.assertEqual(len(report['infeasible']),12)
        self.assertEqual(report['uncertain'],[])
        text=present_results(report,self.kb)
        self.assertNotIn('Informasi yang perlu dilengkapi pada kandidat belum pasti:',text)
        self.assertIn('Kekurangan data pada kandidat yang sudah gugur:',text)
        self.assertIn('TAR_D_UMUM [amount_rp]',text)
        self.assertIn('tidak mengubah pelanggaran yang terbukti',text)

    def test_same_registration_note_is_shown_once_per_destination_across_tariffs(self):
        note='Wisatawan harus membawa bukti pendaftaran.'
        self.kb['tariffs'][0]['registration_notes']=[note]
        self.add_promo(price=20000)
        report=plan_packages(self.kb,self.request)
        original=copy.deepcopy(report)
        compact=present_results(report,self.kb)
        self.assertEqual(compact.count(note),1)
        verbose=present_results(report,self.kb,verbose=True)
        self.assertIn('TAR_A_UMUM',verbose)
        self.assertIn('TAR_A_PROMO',verbose)
        self.assertIn(note,verbose)
        self.assertEqual(report,original)

    def test_ranking_explanation_uses_engine_comparison(self):
        report=plan_packages(self.kb,self.request)
        reason=report['ranking_explanations'][0]
        self.assertEqual((reason['route'],reason['compared_to']),(['SIM_C','SIM_B'],['SIM_B','SIM_C']))
        self.assertEqual((reason['criterion'],reason['difference']),('finish_min',55))
        self.assertIn('55 menit lebih awal',present_results(report,self.kb))

    def test_destination_query_keeps_unknown_facility_and_uses_or_categories(self):
        self.request.update(required_facilities=['akses_kursi_roda','tempat_ibadah'],max_ticket_per_person_rp=49999)
        report=filter_destinations(self.kb,self.request,categories=['alam','budaya'])
        self.assertEqual({e['destination_id'] for e in report['matched']},{'SIM_A','SIM_B'})
        self.assertEqual({e['destination_id'] for e in report['conditional']},{'SIM_C'})
        self.assertIn('tanpa_perjalanan',report['scope'])

    def test_destination_query_does_not_claim_route_is_feasible(self):
        for t in self.kb['travel_times']:
            t.update(status='unreachable',duration_min=None)
        report=filter_destinations(self.kb,self.request,categories=['budaya'])
        self.assertEqual({e['destination_id'] for e in report['matched']},{'SIM_A','SIM_C'})
        self.assertTrue(all(c['rule_id']!='R05' for e in report['matched'] for c in e['checks']))
        self.assertEqual(self.evaluate()['status'],'tidak_layak')

    def test_destination_query_checks_deadline_and_visit_duration(self):
        self.request['deadline_min']=630
        report=filter_destinations(self.kb,self.request,categories=['alam'])
        b=next(e for e in report['infeasible'] if e['destination_id']=='SIM_B')
        self.assertTrue(any(c['rule_id']=='R06' for c in b['violations']))
        self.assertIn('perjalanan dan susunan paket belum diperiksa',present_destination_results(report,self.kb))

    def test_cli_filter_and_top_limit(self):
        completed=subprocess.run(['python','-B','-m','src.main','--filter-destinations','--categories','alam'],cwd=ROOT,capture_output=True,text=True,timeout=120)
        self.assertEqual(completed.returncode,0,completed.stderr)
        self.assertEqual([e['destination_id'] for e in json.loads(completed.stdout)['matched']],['SIM_B'])
        completed=subprocess.run(['python','-B','-m','src.main','--recommend','--top','1'],cwd=ROOT,capture_output=True,text=True,timeout=120)
        self.assertEqual(len(json.loads(completed.stdout)['ranked_feasible']),4)
        completed=subprocess.run(['python','-B','-m','src.main','--recommend','--top','0'],cwd=ROOT,capture_output=True,text=True,timeout=120)
        self.assertEqual(completed.returncode,2)
        completed=subprocess.run(['python','-B','-m','src.main','--recommend','--categories','alam'],cwd=ROOT,capture_output=True,text=True,timeout=120)
        self.assertEqual(completed.returncode,2)

    def test_coordinate_warning_preserves_original_measurements(self):
        kb=load_knowledge(ROOT/'data/kb-nyata.json')
        first=next(loc for loc in kb['locations'] if loc['id']=='LOC002')
        second=next(loc for loc in kb['locations'] if loc['id']=='LOC004')
        second.update(latitude=first['latitude'],longitude=first['longitude'])
        before=copy.deepcopy(kb['travel_times'])
        request=load_request(ROOT/'data/permintaan-nyata.json',kb)
        report=plan_packages(kb,request)
        self.assertTrue(any(w['references']==['LOC002','LOC004'] for w in report['data_warnings']))
        self.assertEqual(kb['travel_times'],before)


class ValidationChecks(unittest.TestCase):
    def setUp(self):self.kb=load_knowledge(ROOT/'examples/kb-simulasi.json')

    def test_compact_date_rejected_before_prolog(self):
        self.kb['schedules'][0]['date']='20261207'
        with self.assertRaises(ValueError):validate_knowledge(self.kb)

    def test_reversed_tariff_dates_rejected(self):
        self.kb['tariffs'][0].update(valid_from='2026-12-08',valid_until='2026-12-06')
        with self.assertRaises(ValueError):validate_knowledge(self.kb)

    def test_closed_schedule_cannot_have_open_sessions(self):
        self.kb['schedules'][0]['status']='closed'
        with self.assertRaises(ValueError):validate_knowledge(self.kb)

    def test_unknown_travel_cannot_have_numeric_duration(self):
        self.kb['travel_times'][0]['status']='unknown'
        with self.assertRaises(ValueError):validate_knowledge(self.kb)

    def test_tariff_evidence_must_be_boolean_or_unknown(self):
        r=load_request(ROOT/'examples/permintaan.json',self.kb)
        r['visitor_counts'][0]['condition_evidence']={'kartu':1}
        with self.assertRaises(ValueError):validate_request(r,self.kb)

    def test_current_real_facts_match_json(self):
        real=load_knowledge(ROOT/'data/kb-nyata.json')
        self.assertEqual(convert(real),(ROOT/'kb/facts.pl').read_text())

    def test_registration_notes_must_be_text_list(self):
        self.kb['tariffs'][0]['registration_notes']=[True]
        with self.assertRaises(ValueError):validate_knowledge(self.kb)
