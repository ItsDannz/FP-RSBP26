"""Evaluasi skenario CQ pada data simulasi dan laporan kesiapan data nyata."""
import copy
import json
import argparse
from pathlib import Path

from src.data_loader import load_knowledge, load_request, request_warnings, summarize_knowledge_completeness
from src.planner import plan_packages
from src.prolog_bridge import evaluate_candidate, filter_destinations, summarize_candidate_results

ROOT = Path(__file__).resolve().parents[1]


def evaluate_cq():
    kb = load_knowledge(ROOT / 'examples/kb-simulasi.json')
    request = load_request(ROOT / 'examples/permintaan.json', kb)
    scenarios = []

    def record(cq, question, result, passed, scope='paket'):
        scenarios.append({'cq': cq, 'question': question, 'scope': scope,
                          'dataset_kind': 'simulasi', 'passed': bool(passed), 'result': result})

    r = copy.deepcopy(request)
    r.update(required_facilities=['akses_kursi_roda', 'tempat_ibadah'], max_ticket_per_person_rp=49999)
    e = filter_destinations(kb, r, categories=['budaya', 'alam'], mode='schedule')
    record(1, 'Destinasi alam atau budaya mana yang memenuhi batas tiket, jadwal Senin, dan fasilitas?', e,
           {d['destination_id'] for d in e['matched']} == {'SIM_A', 'SIM_B'}
           and {d['destination_id'] for d in e['conditional']} == {'SIM_C'}
           and e['uncertain'] == [], 'destinasi tunggal; jadwal buka tanpa durasi')
    r.update(required_facilities=['ramah_anak'], max_visit_duration_min=120)
    e = filter_destinations(kb, r, categories=['edukasi', 'kuliner'], mode='visit')
    record(2, 'Destinasi edukasi atau kuliner mana yang memenuhi kebutuhan keluarga dan durasi?', e,
           {d['destination_id'] for d in e['matched']} == {'SIM_A', 'SIM_B', 'SIM_C'}
           and {d['destination_id'] for d in e['uncertain']} == {'SIM_D'}, 'destinasi tunggal; kunjungan dengan durasi')
    r = copy.deepcopy(request)
    r.update(destination_count=3, deadline_min=900, budget_total_tickets_rp=150000,
             max_total_per_person_rp=150000,
             visitor_counts=[{'visitor_category': 'umum', 'count': 1}],
             required_categories=['budaya', 'alam', 'edukasi'],
             distinct_category_assignment=True)
    e = evaluate_candidate(kb, r, ['SIM_A', 'SIM_B', 'SIM_C'])
    record(3, 'Apakah kombinasi tiga destinasi memenuhi kategori, total tiket Rp150.000 per orang, dan waktu?', e,
           e['status'] == 'layak' and e['ticket_total_rp'] == 45000,
           'satu wisatawan; batas kumulatif Rp150.000 per orang')
    r = copy.deepcopy(request)
    r.update(weather='hujan', avoid_outdoor_when_raining=True)
    e = evaluate_candidate(kb, r, ['SIM_A', 'SIM_B'])
    rain_plan = plan_packages(kb, r)
    night_request = copy.deepcopy(r)
    night_request.update(departure_min=1140, deadline_min=1320)
    night_plan = plan_packages(kb, night_request)
    settings = {d['id']: d['setting'] for d in kb['destinations']}
    record(4, 'Apakah outdoor gugur saat hujan, ada alternatif indoor teruji, dan jadwal malam diperiksa?',
           {'rejected_outdoor': e, 'rain_alternatives': rain_plan, 'night_request': night_request,
            'night_plan': night_plan},
           any(c['rule_id'] == 'R08' and c['outcome'] == 'fail' for c in e['checks'])
           and bool(rain_plan['ranked_feasible'])
           and all(settings[d] == 'indoor' for p in rain_plan['ranked_feasible'] for d in p['route'])
           and night_plan['search_status'] == 'tidak_ada_paket_layak',
           'simulasi: alternatif hujan dievaluasi; pukul 19–22 tidak ada paket karena jadwal fixture sudah tutup')
    p = plan_packages(kb, request)
    top = p['ranked_feasible'][0]
    reasons = p['ranking_explanations']
    record(5, 'Apakah rekomendasi memiliki skor, alasan perbandingan, jejak aturan, dan sumber?',
           {'top': top, 'ranking_explanations': reasons},
           top['route'] == ['SIM_C', 'SIM_B'] and any(c['source_ids'] for c in top['checks'])
           and reasons[0]['criterion'] == 'finish_min' and reasons[0]['difference'] == 55)
    e = evaluate_candidate(kb, request, ['SIM_B', 'SIM_A'])
    record(6, 'Apakah perubahan urutan memengaruhi kelayakan jadwal?', e,
           e['status'] == 'tidak_layak' and any(c['rule_id'] == 'R04' for c in e['violations']))
    altered = copy.deepcopy(kb)
    next(t for t in altered['tariffs'] if t['id'] == 'TAR_A_UMUM')['amount_rp'] = None
    e = evaluate_candidate(altered, request, ['SIM_A', 'SIM_B'])
    record(7, 'Apakah tarif yang belum diketahui tetap dibedakan dari gratis?', e,
           e['status'] == 'belum_dapat_dipastikan' and e['ticket_total_rp'] is None)
    altered = copy.deepcopy(kb)
    altered['schedules'][0].update(status='closed', windows=[])
    e = evaluate_candidate(altered, request, ['SIM_A', 'SIM_B'])
    summary = summarize_candidate_results(request, [e], False)
    constrained = copy.deepcopy(request)
    constrained['budget_total_tickets_rp'] = 49999
    before = plan_packages(kb, constrained)
    proposal = next(s for s in before['conflict_summary']['proposals']
                    if s['action'] == 'tinjau_anggaran' and s['route'] == ['SIM_C', 'SIM_B'])
    proposed = copy.deepcopy(constrained)
    proposed['budget_total_tickets_rp'] = proposal['value']
    after = evaluate_candidate(kb, proposed, proposal['route'])
    record(8, 'Apakah usulan sesuai kegagalan dan perubahan anggaran dievaluasi ulang tanpa mengubah input asli?',
           {'closed_candidate_summary': summary, 'original_request': constrained, 'before': before,
            'proposal': proposal, 'proposed_request': proposed, 'reevaluated': after},
           any(s['action'] == 'pilih_tanggal_atau_destinasi_lain' for s in summary['suggestions'])
           and not before['ranked_feasible']
           and any(p['route'] == proposal['route'] for p in before['infeasible'])
           and constrained['budget_total_tickets_rp'] == 49999 and proposal['value'] == 50000
           and after['status'] == 'layak',
           'simulasi: usulan anggaran membuktikan satu paket layak; kandidat lain bisa belum pasti. Saran tanggal memerlukan jadwal baru terverifikasi')

    real = load_knowledge(ROOT / 'data/kb-nyata.json')
    real_request = load_request(ROOT / 'data/permintaan-portal.json', real)
    real_plan = plan_packages(real, real_request)
    user_request = load_request(ROOT / 'data/permintaan-nyata.json', real)
    user_plan = plan_packages(real, user_request)
    real_rain = copy.deepcopy(real_request)
    real_rain.update(date='2026-12-01', weather='hujan', avoid_outdoor_when_raining=True)
    real_rain_plan = plan_packages(real, real_rain)
    real_night = copy.deepcopy(real_request)
    real_night.update(date='2026-12-01', departure_min=1140, deadline_min=1320)
    real_night_plan = plan_packages(real, real_night)
    settings = {row['id']: row.get('setting') for row in real['destinations']}
    rain_indoor = all(settings[dest] == 'indoor'
                      for package in real_rain_plan['ranked_feasible']
                      for dest in package['route'])
    cq4_real = {
        'rain': {'date': '2026-12-01', 'weather': 'hujan',
                 'search_status': real_rain_plan['search_status'],
                 'search_complete': real_rain_plan['search_complete'],
                 'ranked_feasible': len(real_rain_plan['ranked_feasible']),
                 'conditional_feasible': len(real_rain_plan['conditional_feasible']),
                 'uncertain': len(real_rain_plan['uncertain']),
                 'infeasible': len(real_rain_plan['infeasible']),
                 'all_ranked_indoor': rain_indoor},
        'night': {'date': '2026-12-01', 'departure_min': 1140, 'deadline_min': 1320,
                  'search_status': real_night_plan['search_status'],
                  'search_complete': real_night_plan['search_complete'],
                  'ranked_feasible': len(real_night_plan['ranked_feasible']),
                  'conditional_feasible': len(real_night_plan['conditional_feasible']),
                  'uncertain': len(real_night_plan['uncertain']),
                  'infeasible': len(real_night_plan['infeasible'])},
    }
    # Data kuliner menambah tempat yang buka malam, sehingga jadwal malam tidak lagi
    # diharapkan kosong. Yang diuji adalah pencarian lengkap dan hasil hujan yang indoor.
    cq4_real_passed = (bool(real_rain_plan['ranked_feasible']) and rain_indoor
                       and real_rain_plan['search_complete']
                       and real_night_plan['search_complete']
                       and real_night_plan['evaluated_count'] == real_plan['evaluated_count'])
    completeness = summarize_knowledge_completeness(real)
    return {'scope': ('Delapan skenario CQ pada simulasi: CQ1/CQ2 destinasi tunggal, alternatif hujan/malam, '
                      'alasan peringkat, dan evaluasi ulang usulan anggaran. Data nyata memakai contoh '
                      'permintaan seluruh portal; input pengguna dilaporkan terpisah. Hasil ini bukan bukti '
                      'semua CQ terjawab pada data nyata.'),
            'scenarios': scenarios, 'passed': sum(s['passed'] for s in scenarios),
            'real_data': {'completeness': completeness,
                          'coordinate_collisions': completeness['coordinate_collisions'],
                          'request_file': 'data/permintaan-portal.json',
                          'request_warnings': request_warnings(real_request, real),
                          'request': real_request, 'plan': real_plan,
                          'cq4_real': cq4_real, 'cq4_real_passed': cq4_real_passed,
                          'user_request': {'request_file': 'data/permintaan-nyata.json',
                                           'request_warnings': request_warnings(user_request, real),
                                           'search_status': user_plan['search_status'],
                                           'ranked_feasible': len(user_plan['ranked_feasible']),
                                           'unranked_feasible': len(user_plan['unranked_feasible']),
                                           'uncertain': len(user_plan['uncertain']),
                                           'infeasible': len(user_plan['infeasible'])}}}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, default=ROOT / 'output/evaluasi-cq.json')
    args = parser.parse_args()
    result = evaluate_cq()
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    print(f"{result['passed']}/8 skenario CQ simulasi lulus. Laporan: {args.output}")
    return 0 if result['passed'] == 8 else 1


if __name__ == '__main__':
    raise SystemExit(main())
