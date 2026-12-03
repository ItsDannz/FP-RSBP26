"""Penyajian hasil; keputusan, skor, dan alasan peringkat tetap berasal dari Prolog."""

import shutil
import textwrap


def _width():
    return max(80, min(120, shutil.get_terminal_size((100, 20)).columns))


def _section(title):
    return ['', title, '-' * min(len(title), _width())]


def _wrap_text(text, indent='  ', width=None):
    width = width or _width()
    return textwrap.wrap(str(text), width=max(40, width - len(indent)),
                         initial_indent=indent, subsequent_indent=indent)


def format_minutes(minutes):
    """Format integer menit sejak 00.00 menjadi HH.MM (mis. 695 -> '11.35')."""
    if minutes is None or isinstance(minutes, bool) or not isinstance(minutes, int):
        return "belum diketahui"
    hours, mins = divmod(minutes, 60)
    return f"{hours:02d}.{mins:02d} (menit {minutes})"


def format_rupiah(amount_rp):
    """Format integer rupiah menjadi string RpX.XXX tanpa mengarang angka bila null."""
    if amount_rp is None or isinstance(amount_rp, bool) or not isinstance(amount_rp, int):
        return "belum diketahui"
    formatted = f"{amount_rp:,}".replace(",", ".")
    return f"Rp{formatted}"


def format_candidate_explanation(result, kb=None, *, is_reference_example=False, include_sources=True):
    """Susun tampilan terminal yang dapat dibaca dan ditelusuri untuk satu hasil kandidat."""
    dest_names = {}
    loc_names = {}
    if isinstance(kb, dict):
        dest_names = {d["id"]: d.get("name", d["id"]) for d in kb.get("destinations", [])}
        loc_names = {l["id"]: l.get("name", l["id"]) for l in kb.get("locations", [])}

    lines = []
    if is_reference_example or result.get("example_kind") == "hasil_hitungan_acuan_simulasi":
        lines.append("=" * 72)
        lines.append("CONTOH HITUNGAN SIMULASI — belum merupakan hasil inferensi program.")
        lines.append("=" * 72)

    route = result.get("route", [])
    route_display = " → ".join(
        f"{dest_id} ({dest_names[dest_id]})" if dest_id in dest_names else str(dest_id)
        for dest_id in route
    )
    lines.append(f"Permintaan       : {result.get('request_id', '-')}")
    lines.append(f"Urutan Destinasi : {route_display}")
    lines.append(f"Status Kelayakan : {result.get('status', '-')}")
    lines.append(f"Total Tiket      : {format_rupiah(result.get('ticket_total_rp'))}")
    lines.append(f"Waktu Tiba Akhir : {format_minutes(result.get('finish_min'))}")
    pref_score = result.get("preference_score")
    lines.append(
        f"Skor Preferensi  : {pref_score if pref_score is not None else 'tidak dinilai / belum tersedia'}"
    )
    fac_score = result.get("preferred_facility_score")
    if fac_score is not None:
        lines.append(f"Skor Fasilitas   : {fac_score}")

    legs = result.get("legs", [])
    if legs:
        lines.append("\nPerjalanan Antar Lokasi (Legs):")
        for idx, leg in enumerate(legs, start=1):
            orig = leg.get("origin_id", "?")
            dest = leg.get("destination_id", "?")
            orig_label = f"{orig} ({loc_names[orig]})" if orig in loc_names else orig
            dest_label = f"{dest} ({loc_names[dest]})" if dest in loc_names else dest
            dur = leg.get("duration_min")
            dur_str = f"{dur} menit" if isinstance(dur, int) else "belum diketahui"
            fact_id = leg.get("travel_fact_id") or "-"
            lines.append(f"  {idx}. {orig_label} → {dest_label}: {dur_str} [fakta: {fact_id}]")

    visits = result.get("visits", [])
    if visits:
        lines.append("\nJadwal & Biaya Kunjungan:")
        for idx, visit in enumerate(visits, start=1):
            did = visit.get("destination_id", "?")
            dlabel = f"{did} ({dest_names[did]})" if did in dest_names else did
            arr = format_minutes(visit.get("arrival_min"))
            wait = visit.get("wait_min")
            wait_str = f"{wait} menit" if isinstance(wait, int) else "belum diketahui"
            start = format_minutes(visit.get("start_min"))
            end = format_minutes(visit.get("end_min"))
            sch_id = visit.get("schedule_id") or "-"
            sub = format_rupiah(visit.get("ticket_subtotal_rp"))
            lines.append(
                f"  {idx}. {dlabel} [jadwal: {sch_id}]\n"
                f"     Tiba: {arr} | Tunggu: {wait_str} | Kunjungan: {start} s.d. {end}\n"
                f"     Subtotal Tiket: {sub}"
            )

    violations = result.get("violations", [])
    if violations:
        lines.append("\nPelanggaran Terbukti (Violations):")
        for viol in violations:
            rid = viol.get("rule_id", "-")
            msg = viol.get("message") or viol.get("reason") or viol.get("calculation") or "-"
            refs = ", ".join(str(r) for r in viol.get("references", [])) or "-"
            lines.append(f"  - [{rid}] {msg} (referensi: {refs})")

    missing = result.get("missing_information", [])
    if missing:
        lines.append("\nInformasi Belum Diketahui / Perlu Verifikasi (Missing Information):")
        for item in missing:
            if isinstance(item, dict):
                obj = item.get("object") or item.get("id") or item.get("reference") or "-"
                attr = item.get("attribute") or item.get("field") or "-"
                reason = item.get("reason") or item.get("message") or "Perlu verifikasi."
                lines.append(f"  - {obj} ({attr}): {reason}")
            else:
                lines.append(f"  - {item}")

    checks = result.get("checks", [])
    if checks:
        lines.append("\nJejak Aturan (Rule Checks):")
        for chk in checks:
            rid = chk.get("rule_id", "-")
            outcome = chk.get("outcome", "-")
            calc = chk.get("calculation", "-")
            refs = ", ".join(str(r) for r in chk.get("references", [])) or "-"
            sources = ", ".join(chk.get("source_ids", [])) or "masukan wisatawan / tanpa sumber eksternal"
            lines.append(f"  - [{rid}] ({outcome}) {calc} [ref: {refs}; sumber: {sources}]")

    lines.extend(_registration_lines([result], kb))
    lines.extend(_preference_lines([result], kb))
    if include_sources:
        lines.extend(_source_lines([result], kb))
    return "\n".join(lines)



def _clock(value):
    return format_minutes(value).split(' (menit')[0]


def _name(kb, dest_id):
    return next((d['name'] for d in (kb or {}).get('destinations', []) if d['id'] == dest_id), dest_id)


def _route(route):
    return ' → '.join(route)


def _request_lines(report):
    request = report.get('request', {})
    if not request:
        return []
    counts = ', '.join(f"{v['count']} {v['visitor_category']}" for v in request['visitor_counts'] if v['count'])
    lines = [f"Tanggal           : {request['date']}",
             f"Wisatawan         : {counts}",
             f"Waktu             : {_clock(request['departure_min'])}–{_clock(request['deadline_min'])}",
             f"Anggaran tiket    : {format_rupiah(request['budget_total_tickets_rp'])}",
             f"Minat             : {', '.join(request['preferred_categories']) or '-'}",
             f"Fasilitas wajib   : {', '.join(request['required_facilities']) or '-'}"]
    if request.get('preferred_facilities'):
        lines.append(f"Fasilitas diinginkan: {', '.join(request['preferred_facilities'])}")
    extra = []
    if request.get('required_categories'):
        extra.append('kategori wajib: ' + ', '.join(request['required_categories']))
    if request.get('max_ticket_per_person_rp') is not None:
        extra.append('batas tiket/orang/destinasi: ' + format_rupiah(request['max_ticket_per_person_rp']))
    if request.get('max_total_per_person_rp') is not None:
        extra.append('batas kumulatif/orang: ' + format_rupiah(request['max_total_per_person_rp']))
    if request.get('max_interdestination_travel_min') is not None:
        extra.append(f"batas antardestinasi: {request['max_interdestination_travel_min']} menit")
    if request.get('max_visit_duration_min') is not None:
        extra.append(f"batas durasi kunjungan: {request['max_visit_duration_min']} menit")
    if request.get('weather'):
        extra.append(f"cuaca: {request['weather']}")
    if request.get('distinct_category_assignment'):
        extra.append('penugasan kategori berbeda')
    if extra:
        prefix = 'Batasan lain      : '
        lines.extend(textwrap.wrap(prefix + '; '.join(extra), width=_width(),
                                   subsequent_indent=' ' * len(prefix)))
    return lines


def _source_lines(results, kb):
    used = {sid for result in results for check in result.get('checks', []) for sid in check.get('source_ids', [])}
    used.update(sid for result in results for note in result.get('registration_notes', []) for sid in note.get('source_ids', []))
    sources = {s['id']: s for s in (kb or {}).get('sources', [])}
    if not used:
        return []
    lines = ['\nSumber pengetahuan:']
    for sid in sorted(used):
        source = sources.get(sid, {})
        verification = source.get('verification_status') or 'belum dicatat'
        lines.append(f"  - {sid} | {source.get('kind') or '-'} | diambil: {source.get('retrieved_at') or '-'} | verifikasi: {verification}")
        lines.append(f"    {source.get('url') or 'Sumber simulasi / tanpa URL.'}")
    return lines


def _registration_lines(results, kb, *, compact=False):
    notes = {(n['destination_id'], n['tariff_id'], n['note']) for r in results for n in r.get('registration_notes', [])}
    if not notes:
        return []
    if compact:
        grouped = {}
        for dest, _, note in notes:
            grouped.setdefault(dest, set()).add(note)
        lines = ['\nCatatan kunjungan dan pemesanan (belum diperiksa otomatis):']
        for dest, texts in sorted(grouped.items()):
            lines.append(f"  - {_name(kb, dest)} [{dest}]:")
            lines.extend(f"    {note}" for note in sorted(texts))
        return lines
    return ['\nCatatan pendaftaran (belum diperiksa otomatis):'] + [
        f"  - {_name(kb, dest)} [{tariff}]: {note}" for dest, tariff, note in sorted(notes)]


def _preference_lines(results, kb):
    notes = set()
    for result in results:
        for note in result.get('preferred_facility_notes', []):
            notes.add((note.get('destination_id'), note.get('facility'), note.get('state')))
    if not notes:
        return []
    lines = ['\nFasilitas diinginkan (tidak menjadi syarat wajib):']
    for dest, facility, state in sorted(notes, key=lambda item: (str(item[0]), str(item[1]))):
        if state is True:
            label = 'tersedia'
        elif state is False:
            label = 'tidak tersedia'
        elif state is None:
            label = 'belum diketahui'
        else:
            label = str(state)
        lines.append(f"  - {_name(kb, dest)} [{dest}] {facility}: {label}")
    return lines


def _warning_lines(report, key='data_warnings', title='Data yang perlu ditinjau:'):
    warnings = report.get(key, [])
    if not warnings:
        return []
    lines = ['\n' + title]
    for warning in warnings:
        lines.extend(_wrap_text('- ' + warning['message']))
    return lines


def _schedule_text(result):
    windows = result.get('windows') or []
    if not windows:
        return 'buka (sesi belum tersedia)'
    parts = [f"{_clock(window['open_min'])}–{_clock(window['close_min'])}" for window in windows[:3]]
    return 'buka ' + ', '.join(parts) + ('…' if len(windows) > 3 else '')


def _missing_groups(results):
    grouped = {}
    for result in results:
        for item in result.get('missing_information', []):
            key = (item.get('reference', '-'), item.get('field', '-'), item.get('reason', '-'))
            grouped.setdefault(key, set()).add(tuple(result.get('route', [result.get('destination_id', '?')])))
    return grouped


def _missing_lines(results, *, title, exclude=()):
    grouped = {key: routes for key, routes in _missing_groups(results).items() if key not in exclude}
    if not grouped:
        return []
    lines = ['\n' + title]
    for (ref, field, reason), routes in sorted(grouped.items()):
        lines.append(f"  - {ref} [{field}]: {reason} ({len(routes)} kandidat)")
    return lines


def _missing_sections(uncertain, infeasible, *, feasible=(), verbose=False):
    """Dahulukan data yang menghalangi kepastian; keputusan tetap dari mesin."""
    lines = _missing_lines(uncertain,
                           title='Informasi yang perlu dilengkapi pada kandidat belum pasti:')
    lines.extend(_missing_lines(feasible,
                               title='Informasi tambahan pada paket layak:'))
    shown = set(_missing_groups(uncertain)) | set(_missing_groups(feasible))
    title = ('Kekurangan data pada kandidat yang sudah gugur:' if verbose or not shown else
             'Kekurangan tambahan pada kandidat yang sudah gugur:')
    lines.extend(_missing_lines(infeasible, title=title, exclude=() if verbose else shown))
    if _missing_groups(infeasible):
        lines.append('Kekurangan data pada kandidat yang sudah gugur tidak mengubah pelanggaran yang terbukti. '
                     + ('Jumlah kandidat dihitung terpisah menurut status.' if verbose else
                        'Kekurangan yang sama tidak diulang; rincian seluruh kandidat ada pada --verbose atau JSON.'))
    return lines


def _failure_lines(groups):
    if not groups:
        return []
    lines = ['\nRingkasan kandidat tidak layak:']
    all_routes, contributions = set(), 0
    for rule, entries in sorted(groups.items()):
        grouped = {}
        for entry in entries:
            key = (entry.get('reason_code'), tuple(entry.get('references', [])))
            grouped.setdefault(key, []).append(entry)
        for (cause, refs), values in grouped.items():
            count = len({tuple(v['route']) for v in values})
            all_routes.update(tuple(v['route']) for v in values)
            contributions += count
            message = {'destination_closed': 'Destinasi tercatat tutup.',
                       'no_fitting_session': 'Kunjungan tidak muat dalam sesi operasional.'}.get(cause)
            message = message or values[0].get('message') or 'Batasan tidak terpenuhi.'
            lines.append(f"  - [{rule}] {message} ({count} kandidat; fakta: {', '.join(refs) or '-'})")
    if contributions > len(all_routes):
        lines.append('Satu kandidat dapat memiliki beberapa pelanggaran; jumlah per alasan dapat tumpang tindih.')
    return lines


def _suggestion_lines(report):
    proposals = (report.get('conflict_summary') or {}).get('proposals', [])
    if not proposals:
        proposals = report.get('suggestions', [])
    grouped = {}
    for proposal in proposals:
        key = (proposal.get('action'), proposal.get('rule_id'), proposal.get('value'),
               proposal.get('message'), proposal.get('status'))
        grouped.setdefault(key, []).append(proposal)
    if not grouped:
        return []
    lines = ['\nLangkah berikutnya / usulan (perubahan perlu dievaluasi ulang):']
    for (_, rule, value, message, _), entries in grouped.items():
        prefix = f'[{rule}] ' if rule else ''
        suffix = f' Nilai usulan: {value}.' if value is not None else ''
        routes = {tuple(e['route']) for e in entries if e.get('route')}
        if routes:
            suffix += f' Berlaku pada {len(routes)} kandidat yang dicatat.'
        lines.append(f"  - {prefix}{message or entries[0]['action']}{suffix}")
    return lines


def present_results(plan_report, kb=None, *, verbose=False, top=3):
    """Ringkasan bawaan; --verbose membuka semua kandidat, aturan, dan sumber."""
    if isinstance(top, bool) or not isinstance(top, int) or top < 1:
        raise ValueError('top harus bilangan bulat minimal 1.')
    ranked = plan_report.get('ranked_feasible', [])
    unranked = plan_report.get('unranked_feasible', [])
    conditional = plan_report.get('conditional_feasible', [])
    uncertain = plan_report.get('uncertain', [])
    infeasible = plan_report.get('infeasible', [])
    results = ranked + unranked + conditional + uncertain + infeasible
    width = min(72, _width())
    lines = ['=' * width,
             f"REKOMENDASI PAKET WISATA — {plan_report.get('request_id')}",
             f"Dataset: {plan_report.get('dataset_kind')} | Status: {plan_report.get('search_status')}",
             '=' * width]
    lines.extend(_request_lines(plan_report))
    lines.extend(_section('RINGKASAN PENCARIAN'))
    lines.append(f"Kandidat   : {plan_report['evaluated_count']}/{plan_report['total_candidates']} "
                 + ('(lengkap)' if plan_report['search_complete'] else '(BELUM LENGKAP)'))
    if plan_report.get('prefiltered_destinations'):
        lines.append(f"Prefilter  : {len(plan_report['prefiltered_destinations'])} destinasi terbukti gagal dilewati: "
                     + ', '.join(plan_report['prefiltered_destinations']) + '.')
    lines.append(f"Hasil      : {len(ranked)+len(unranked)} layak, {len(conditional)} layak bersyarat, "
                 f"{len(uncertain)} belum pasti, {len(infeasible)} tidak layak.")
    if unranked:
        lines.append('Peringkat belum lengkap: sebagian paket layak memiliki skor preferensi null.')
    if ranked:
        lines.extend(_section('PAKET LAYAK — R10: minat → fasilitas → biaya → waktu → rute'))
        lines.append(f"{'No':>2}  {'Urutan':<28}  {'Tiket':>10}  {'Selesai':>7}  {'Skor':>4}")
        lines.append('-' * min(width, 64))
        for index, result in enumerate(ranked[:top], 1):
            lines.append(f"{index:>2}  {_route(result['route']):<28}  "
                         f"{format_rupiah(result['ticket_total_rp']):>10}  "
                         f"{_clock(result['finish_min']):>7}  {result['preference_score']:>4}")
        if len(ranked) > top:
            lines.append(f"{len(ranked)-top} paket layak lain; gunakan --top {len(ranked)} untuk menampilkan semuanya.")
        first = ranked[0]
        lines.extend(_section('PAKET TERATAS'))
        lines.append('Rute        : ' + ' → '.join(_name(kb, d) for d in first['route']))
        matches = next((c.get('matched_categories', []) for c in first['checks'] if c['rule_id'] == 'R10'), [])
        lines.append('Minat       : ' + (', '.join(matches) or '-'))
        if plan_report.get('request', {}).get('preferred_facilities'):
            lines.append(f"Fasilitas   : {first.get('preferred_facility_score')} diinginkan terpenuhi.")
        for visit in first['visits']:
            lines.append(f"  {_name(kb, visit['destination_id'])}: {_clock(visit['start_min'])}–{_clock(visit['end_min'])}; tunggu {visit['wait_min']} menit.")
        lines.append(f"  Tiba titik akhir: {_clock(first['finish_min'])}.")
        reasons = plan_report.get('ranking_explanations', [])[:top]
        if reasons:
            lines.append('Perbandingan:')
            for reason in reasons:
                lines.extend(_wrap_text(f"[R10] {_route(reason['route'])} dibanding {_route(reason['compared_to'])}: {reason['message']}"))
    elif unranked:
        lines.append('Paket layak tersedia, tetapi belum dapat ditentukan peringkatnya.')
    elif conditional:
        lines.append('Paket layak bersyarat tersedia: syarat lain terpenuhi, fasilitas wajib belum diketahui.')
    elif uncertain:
        lines.append('Belum ada paket terbukti layak; lengkapi informasi sebelum menyimpulkan tidak ada solusi.')
    elif plan_report['search_complete']:
        lines.append('Tidak ada paket layak dalam cakupan pencarian lengkap ini.')
    else:
        lines.append('Belum ditemukan paket layak; pencarian belum lengkap.')
    if unranked:
        lines.extend(_section('PAKET LAYAK YANG BELUM DAPAT DIPERINGKAT'))
        lines.extend(f"  - {_route(r['route'])}; skor belum diketahui." for r in unranked)
    if conditional:
        lines.extend(_section('PAKET LAYAK BERSYARAT — fasilitas wajib belum diketahui'))
        lines.append(f"{'No':>2}  {'Urutan':<28}  {'Tiket':>10}  {'Selesai':>7}  {'Skor':>4}")
        lines.append('-' * min(width, 64))
        for index, result in enumerate(conditional[:top], 1):
            score = result.get('preference_score')
            score_text = f"{score:>4}" if score is not None else f"{'-':>4}"
            lines.append(f"{index:>2}  {_route(result['route']):<28}  "
                         f"{format_rupiah(result['ticket_total_rp']):>10}  "
                         f"{_clock(result['finish_min']):>7}  {score_text}")
        if len(conditional) > top:
            lines.append(f"{len(conditional)-top} paket bersyarat lain; gunakan --top {len(conditional)} untuk menampilkan semuanya.")
        if not plan_report.get('conditional_ranking_complete', True):
            lines.append('Sebagian paket bersyarat belum dapat diperingkat karena skor preferensi null.')
    if uncertain:
        lines.extend(_section('Kandidat belum pasti:'))
        lines.extend(f"  - {_route(r['route'])}" for r in uncertain[:top])
        if len(uncertain) > top:
            lines.append(f"  {len(uncertain)-top} kandidat lain; rincian ada pada --verbose atau keluaran JSON.")
    groups = plan_report.get('failure_summary', (plan_report.get('conflict_summary') or {}).get('violated_rules', {}))
    lines.extend(_failure_lines(groups))
    lines.extend(_missing_sections(uncertain, infeasible, feasible=ranked+unranked+conditional, verbose=verbose))
    lines.extend(_suggestion_lines(plan_report))
    lines.extend(_registration_lines(results, kb, compact=not verbose))
    lines.extend(_preference_lines(results, kb))
    lines.extend(_warning_lines(plan_report))
    lines.extend(_warning_lines(plan_report, 'request_warnings', 'Data permintaan yang perlu ditinjau:'))
    if verbose:
        lines.append('\nRINCIAN SELURUH KANDIDAT DAN JEJAK ATURAN:')
        for result in results:
            lines.append('\n' + format_candidate_explanation(result, kb, include_sources=False))
        lines.extend(_source_lines(results, kb))
    else:
        lines.append('\nGunakan --verbose untuk seluruh kandidat, jejak aturan, dan sumber.')
    return '\n'.join(lines)


def present_destination_results(report, kb=None, *, verbose=False):
    mode = report.get('mode', 'auto')
    if mode == 'schedule':
        scope = 'status jadwal buka pada tanggal; durasi kunjungan tidak diwajibkan'
    elif mode == 'visit':
        scope = 'satu kunjungan dalam jendela waktu'
    else:
        scope = 'status jadwal atau kunjungan sesuai ketersediaan durasi'
    width = min(72, _width())
    lines = ['=' * width,
             f"PENYARINGAN DESTINASI — {report['request_id']} ({report.get('dataset_kind')})",
             '=' * width,
             f'Cakupan: {scope}; perjalanan dan susunan paket belum diperiksa.',
             f"Mode filter: {mode}",
             'Kategori filter (salah satu): ' + (', '.join(report['categories']) or 'semua')]
    lines.extend(_request_lines(report))
    matched, conditional, uncertain, infeasible = (
        report.get(key, []) for key in ('matched', 'conditional', 'uncertain', 'infeasible'))
    lines.extend(_section('RINGKASAN'))
    lines.append(f"{'Cocok':<17}: {len(matched)}")
    lines.append(f"{'Layak bersyarat':<17}: {len(conditional)}")
    lines.append(f"{'Belum pasti':<17}: {len(uncertain)}")
    lines.append(f"{'Tidak cocok':<17}: {len(infeasible)}")
    lines.extend(_section('DESTINASI COCOK / BERSYARAT'))
    lines.append(f"{'Destinasi':<38}  {'Tiket':>10}  Jadwal / Kunjungan")
    lines.append('-' * min(width, 64))
    for result in matched + conditional:
        if result.get('mode') == 'schedule':
            schedule = _schedule_text(result)
        else:
            visit = result['visit']
            schedule = f"{_clock(visit['start_min'])}–{_clock(visit['end_min'])}"
        suffix = ' [bersyarat: verifikasi fasilitas]' if result.get('status') == 'layak_bersyarat' else ''
        label = f"{_name(kb,result['destination_id'])} [{result['destination_id']}]"
        lines.append(f"{label:<38}  {format_rupiah(result['ticket_total_rp']):>10}  {schedule}{suffix}")
    results = matched + conditional + uncertain + infeasible
    if uncertain:
        lines.append('Belum pasti: ' + ', '.join(r['destination_id'] for r in uncertain))
    groups = {}
    for result in infeasible:
        for check in result['violations']:
            groups.setdefault(check['rule_id'], []).append({'route': [result['destination_id']],
                'message': check['calculation'], 'reason_code': check.get('reason_code'), 'references': check['references']})
    lines.extend(_failure_lines(groups))
    lines.extend(_missing_sections(uncertain, infeasible, feasible=matched+conditional, verbose=verbose))
    lines.extend(_registration_lines(results, kb, compact=not verbose))
    lines.extend(_preference_lines(results, kb))
    lines.extend(_warning_lines(report))
    lines.extend(_warning_lines(report, 'request_warnings', 'Data permintaan yang perlu ditinjau:'))
    if verbose:
        lines.append('\nJejak aturan per destinasi:')
        for result in results:
            lines.append(f"\n{result['destination_id']}: {result['status']} | mode {result.get('mode')} | "
                         f"jadwal {result.get('schedule_status')}")
            if result.get('windows'):
                lines.append('  ' + _schedule_text(result))
            for check in result['checks']:
                lines.append(f"  [{check['rule_id']}] {check['outcome']}: {check['calculation']} | fakta: {check['references']} | sumber: {check['source_ids']}")
        lines.extend(_source_lines(results, kb))
    else:
        lines.append('\nGunakan --verbose untuk jejak aturan dan sumber.')
    return '\n'.join(lines)
