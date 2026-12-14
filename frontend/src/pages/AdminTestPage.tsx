import {
  Ban,
  BookOpen,
  CheckCircle2,
  Database,
  ExternalLink,
  Filter,
  Play,
  RefreshCw,
  Scale,
  Search,
  ShieldCheck,
  Terminal,
} from 'lucide-react'
import { useEffect, useMemo, useState } from 'react'
import { FacilityBadge } from '../components/knowledge/FacilityBadge'
import { RuleExplanationBox } from '../components/knowledge/RuleExplanationBox'
import { WarningsBanner } from '../components/knowledge/WarningsBanner'
import { StatusPill } from '../components/layout/StatusPill'
import { useKnowledge } from '../context/KnowledgeContext'
import {
  type AdminCQRunRow,
  postAdminRunAllCQ,
  postFilterDestinations,
  postPlan,
} from '../lib/api'
import { formatMinutes, formatRupiah } from '../lib/format'
import { RULES_DOCS, SOURCE_KIND_LABELS } from '../lib/rulesMeta'
import type { PresetItem } from '../types/request'
import type { FilterDestinationsResponse, PlanReportResponse } from '../types/response'

interface AdminTestPageProps {
  onInspectDestination: (destId: string) => void
}

type AdminTab = 'cq_suite' | 'inspector' | 'kb_audit'

export function AdminTestPage({ onInspectDestination }: AdminTestPageProps) {
  const { metadata, presets, destinationsById } = useKnowledge()
  const [activeTab, setActiveTab] = useState<AdminTab>('cq_suite')

  // Tab 1: Batch & single CQ runner
  const [batchResults, setBatchResults] = useState<AdminCQRunRow[]>([])
  const [batchLoading, setBatchLoading] = useState(false)
  const [selectedPreset, setSelectedPreset] = useState<PresetItem | null>(null)
  const [singlePlanResult, setSinglePlanResult] = useState<PlanReportResponse | null>(null)
  const [singleFilterResult, setSingleFilterResult] = useState<FilterDestinationsResponse | null>(null)
  const [singleLoading, setSingleLoading] = useState(false)
  const [singleError, setSingleError] = useState<string | null>(null)

  // Tab 2: Direct Prolog Filter & Candidate Inspector
  const scheduleWindow = metadata?.metadata?.schedule_window
  const [filterMode, setFilterMode] = useState<'schedule' | 'visit' | 'auto'>('schedule')
  const [filterDate, setFilterDate] = useState('2026-12-07')

  useEffect(() => {
    if (!metadata) return
    const window = metadata.metadata.schedule_window
    setFilterDate((prev) => {
      if (!window?.from || !window?.to) return prev
      return prev < window.from || prev > window.to ? window.from : prev
    })
  }, [metadata])
  const [filterCats, setFilterCats] = useState<string[]>(['budaya', 'alam'])
  const [filterFacs, setFilterFacs] = useState<string[]>(['akses_kursi_roda', 'tempat_ibadah'])
  const [inspectorReport, setInspectorReport] = useState<FilterDestinationsResponse | null>(null)
  const [inspectorLoading, setInspectorLoading] = useState(false)

  // Tab 3: Source Directory Search
  const [sourceQuery, setSourceQuery] = useState('')
  const [sourceKind, setSourceKind] = useState('all')

  const sourcesList = useMemo(() => {
    if (!metadata) return []
    const q = sourceQuery.trim().toLowerCase()
    return Object.values(metadata.sources).filter((s) => {
      if (sourceKind !== 'all' && s.kind !== sourceKind) return false
      if (
        q &&
        !s.id.toLowerCase().includes(q) &&
        !(s.notes || '').toLowerCase().includes(q) &&
        !(s.url || '').toLowerCase().includes(q)
      ) {
        return false
      }
      return true
    })
  }, [metadata, sourceQuery, sourceKind])

  if (!metadata) return null

  const handleRunAllCQ = async () => {
    setBatchLoading(true)
    setSingleError(null)
    try {
      const rows = await postAdminRunAllCQ()
      setBatchResults(rows)
    } catch (err: unknown) {
      setSingleError(err instanceof Error ? err.message : 'Gagal menjalankan suite CQ.')
    } finally {
      setBatchLoading(false)
    }
  }

  const handleRunSinglePreset = async (preset: PresetItem) => {
    setSelectedPreset(preset)
    setSingleLoading(true)
    setSingleError(null)
    setSinglePlanResult(null)
    setSingleFilterResult(null)
    try {
      if (preset.recommended_page === 'explore') {
        const res = await postFilterDestinations(
          preset.request,
          preset.filter_categories ?? [],
          preset.filter_mode ?? 'schedule',
        )
        setSingleFilterResult(res)
      } else {
        const res = await postPlan(preset.request, {
          max_candidates: preset.max_candidates ?? null,
        })
        setSinglePlanResult(res)
      }
    } catch (err: unknown) {
      setSingleError(err instanceof Error ? err.message : 'Gagal menjalankan skenario.')
    } finally {
      setSingleLoading(false)
    }
  }

  const handleRunFilterInspector = async () => {
    setInspectorLoading(true)
    setSingleError(null)
    try {
      const req = {
        ...metadata.default_request,
        date: filterDate,
        required_facilities: filterFacs,
      }
      const res = await postFilterDestinations(req, filterCats, filterMode)
      setInspectorReport(res)
    } catch (err: unknown) {
      setSingleError(err instanceof Error ? err.message : 'Gagal menjalankan filter Prolog.')
    } finally {
      setInspectorLoading(false)
    }
  }

  const toggleArr = (arr: string[], val: string) =>
    arr.includes(val) ? arr.filter((x) => x !== val) : [...arr, val]

  return (
    <div className="space-y-6">
      {/* Technical Admin Console Header */}
      <section className="rounded-3xl bg-slate-900 text-white p-6 shadow-floating space-y-4">
        <div className="flex flex-wrap items-start justify-between gap-4">
          <div className="flex items-start gap-3">
            <span className="w-10 h-10 rounded-xl bg-teal-600 text-white flex items-center justify-center shrink-0">
              <Terminal className="w-5 h-5" />
            </span>
            <div>
              <div className="inline-flex items-center gap-1.5 text-[11px] font-mono font-bold text-teal-300 uppercase tracking-wider">
                <ShieldCheck className="w-3.5 h-3.5" />
                Halaman Khusus Admin &amp; Pengujian Sistem SWI-Prolog
              </div>
              <h1 className="text-xl sm:text-2xl font-extrabold mt-0.5">
                Konsol Uji CQ1–CQ8, Inspeksi Kandidat &amp; Audit Basis Pengetahuan
              </h1>
              <p className="text-xs text-slate-300 mt-1 max-w-3xl">
                Seluruh ID teknis (<code className="font-mono text-teal-200">DEST*</code>,{' '}
                <code className="font-mono text-teal-200">LOC*</code>,{' '}
                <code className="font-mono text-teal-200">SCH_*</code>,{' '}
                <code className="font-mono text-teal-200">R01–R12</code>), metrik kelengkapan KB, pengujian batch CQ, dan verifikasi sumber SHA-256 dipusatkan di sini agar antarmuka wisatawan tetap bersih.
              </p>
            </div>
          </div>

          <div className="flex flex-wrap gap-2 text-xs font-mono">
            <span className="px-3 py-1.5 rounded-xl bg-white/10 border border-white/15">
              {metadata.counts.destinations} DEST • {metadata.hub_locations.length} HUB
            </span>
            <span className="px-3 py-1.5 rounded-xl bg-white/10 border border-white/15">
              {metadata.counts.schedules.toLocaleString('id-ID')} SCH • {metadata.counts.tariffs} TAR
            </span>
            <span className="px-3 py-1.5 rounded-xl bg-white/10 border border-white/15">
              {metadata.counts.travel_times.toLocaleString('id-ID')} OSRM • {metadata.counts.sources} SRC
            </span>
          </div>
        </div>

        {/* Admin Sub-Tabs */}
        <div className="flex flex-wrap gap-2 pt-2 border-t border-white/15">
          {[
            { id: 'cq_suite' as const, label: '1. Uji Skenario CQ (CQ1–CQ8)', Icon: Play },
            { id: 'inspector' as const, label: '2. Inspeksi Filter Prolog (schedule vs visit)', Icon: Filter },
            { id: 'kb_audit' as const, label: '3. Audit KB, Aturan R01–R12 & 350 Sumber', Icon: Database },
          ].map(({ id, label, Icon }) => (
            <button
              key={id}
              type="button"
              onClick={() => setActiveTab(id)}
              className={`min-h-[40px] inline-flex items-center gap-2 px-4 py-2 rounded-xl text-xs font-bold transition-colors cursor-pointer ${
                activeTab === id
                  ? 'bg-[#0F766E] text-white'
                  : 'bg-white/10 text-slate-200 hover:bg-white/20'
              }`}
            >
              <Icon className="w-3.5 h-3.5" />
              <span>{label}</span>
            </button>
          ))}
        </div>
      </section>

      {singleError && (
        <div className="rounded-xl border border-red-200 bg-[#FEF2F2] p-4 text-sm text-[#B91C1C]">
          {singleError}
        </div>
      )}

      {/* TAB 1: CQ TEST SUITE */}
      {activeTab === 'cq_suite' && (
        <div className="space-y-6">
          {/* Batch Runner Card */}
          <section className="rounded-2xl border border-slate-200 bg-white p-5 shadow-card space-y-4">
            <div className="flex flex-wrap items-center justify-between gap-3">
              <div>
                <h2 className="text-base font-bold text-ink">
                  Pengujian Otomatis Seluruh Preset CQ pada Data Nyata
                </h2>
                <p className="text-xs text-slate-600">
                  Menjalankan 8 skenario dari <code className="font-mono">examples/manual-cq/*.json</code>, <code className="font-mono">data/permintaan-portal.json</code>, dan <code className="font-mono">data/permintaan-nyata.json</code> langsung melalui SWI-Prolog.
                </p>
              </div>
              <button
                type="button"
                disabled={batchLoading}
                onClick={() => void handleRunAllCQ()}
                className="min-h-[44px] inline-flex items-center gap-2 px-5 py-2.5 rounded-xl bg-[#0F766E] text-white text-xs font-bold hover:bg-[#115E59] disabled:opacity-60 cursor-pointer"
              >
                {batchLoading ? <RefreshCw className="w-4 h-4 animate-spin" /> : <Play className="w-4 h-4" />}
                <span>{batchLoading ? 'Menjalankan 8 Skenario CQ…' : 'Jalankan Semua 8 Skenario CQ'}</span>
              </button>
            </div>

            {batchResults.length > 0 && (
              <div className="overflow-x-auto border border-slate-200 rounded-xl">
                <table className="w-full text-xs text-left">
                  <thead className="bg-slate-50 border-b border-slate-200 text-slate-600 uppercase text-[11px]">
                    <tr>
                      <th className="px-3.5 py-2.5">Kode</th>
                      <th className="px-3.5 py-2.5">Skenario</th>
                      <th className="px-3.5 py-2.5">Status Prolog</th>
                      <th className="px-3.5 py-2.5">Kandidat</th>
                      <th className="px-3.5 py-2.5">Layak / Bersyarat / Belum Pasti / Gugur</th>
                      <th className="px-3.5 py-2.5">Sampel Teratas</th>
                      <th className="px-3.5 py-2.5 text-right">Waktu</th>
                    </tr>
                  </thead>
                  <tbody className="divide-y divide-slate-100 tabular-nums">
                    {batchResults.map((row) => (
                      <tr key={row.id} className="hover:bg-slate-50">
                        <td className="px-3.5 py-2.5 font-mono font-bold text-[#0F766E]">{row.code}</td>
                        <td className="px-3.5 py-2.5 font-semibold text-ink">{row.title}</td>
                        <td className="px-3.5 py-2.5 font-mono text-[11px]">{row.status}</td>
                        <td className="px-3.5 py-2.5 font-mono text-[11px]">
                          {row.evaluated_count}/{row.total_candidates.toLocaleString('id-ID')}
                        </td>
                        <td className="px-3.5 py-2.5 font-mono text-[11px]">
                          {row.kind === 'filter_destinations'
                            ? `${row.counts.matched} / ${row.counts.conditional} / ${row.counts.uncertain} / ${row.counts.infeasible}`
                            : `${row.counts.ranked_feasible} / ${row.counts.conditional_feasible} / ${row.counts.uncertain} / ${row.counts.infeasible}`}
                        </td>
                        <td className="px-3.5 py-2.5 font-mono text-[11px] text-slate-600">
                          {row.top_sample.length > 0 ? row.top_sample.join(' → ') : '—'}
                        </td>
                        <td className="px-3.5 py-2.5 text-right font-mono text-[11px] text-slate-500">
                          {row.duration_ms} ms
                        </td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            )}
          </section>

          {/* Individual Preset Buttons + Detailed Output */}
          <section className="grid grid-cols-1 lg:grid-cols-12 gap-5 items-start">
            <div className="lg:col-span-4 space-y-2">
              <h3 className="text-xs font-bold uppercase tracking-wider text-slate-500 px-1">
                Uji &amp; Inspeksi Skenario Tunggal
              </h3>
              {presets.map((p) => {
                const active = selectedPreset?.id === p.id
                return (
                  <button
                    key={p.id}
                    type="button"
                    onClick={() => void handleRunSinglePreset(p)}
                    className={`w-full rounded-xl border p-3.5 text-left transition-all cursor-pointer ${
                      active
                        ? 'border-[#0F766E] bg-teal-50/70 ring-1 ring-[#0F766E]'
                        : 'border-slate-200 bg-white hover:border-teal-300'
                    }`}
                  >
                    <div className="flex items-center justify-between gap-2">
                      <span className="text-xs font-bold text-ink">{p.title}</span>
                      <span className="font-mono text-[10px] font-bold px-2 py-0.5 rounded-full bg-slate-900 text-white shrink-0">
                        {p.code}
                      </span>
                    </div>
                    <p className="text-[11px] text-slate-600 mt-1">{p.description}</p>
                  </button>
                )
              })}
            </div>

            <div className="lg:col-span-8 space-y-4">
              {singleLoading && (
                <div className="rounded-2xl border border-slate-200 bg-white p-8 flex items-center justify-center gap-2 text-sm font-semibold text-[#0F766E]">
                  <RefreshCw className="w-4 h-4 animate-spin" />
                  <span>Menjalankan skenario {selectedPreset?.code} pada SWI-Prolog…</span>
                </div>
              )}

              {!singleLoading && !singlePlanResult && !singleFilterResult && (
                <div className="rounded-2xl border border-slate-200 bg-white p-8 text-center text-sm text-slate-600">
                  Klik salah satu skenario CQ di kiri untuk memeriksa rincian kandidat, pelanggaran aturan, <code className="font-mono">missing_information</code>, dan <code className="font-mono">suggestions</code> R12.
                </div>
              )}

              {singlePlanResult && !singleLoading && (
                <div className="rounded-2xl border border-slate-200 bg-white p-5 shadow-card space-y-4">
                  <div className="flex flex-wrap items-center justify-between gap-2">
                    <div>
                      <span className="font-mono text-xs font-bold text-[#0F766E]">
                        {singlePlanResult.request_id} • {singlePlanResult.search_status}
                      </span>
                      <h3 className="text-base font-extrabold text-ink">
                        {selectedPreset?.title}
                      </h3>
                    </div>
                    <span className="font-mono text-xs text-slate-600 tabular-nums">
                      {singlePlanResult.evaluated_count}/{singlePlanResult.total_candidates.toLocaleString('id-ID')} ({singlePlanResult.selection_strategy})
                    </span>
                  </div>

                  <div className="grid grid-cols-4 gap-2 text-center font-mono text-xs">
                    <div className="rounded-xl bg-emerald-50 border border-emerald-200 p-2.5">
                      <div className="text-[10px] text-emerald-700">LAYAK</div>
                      <div className="text-lg font-extrabold text-emerald-800">
                        {singlePlanResult.counts.ranked_feasible}
                      </div>
                    </div>
                    <div className="rounded-xl bg-amber-50 border border-amber-200 p-2.5">
                      <div className="text-[10px] text-amber-700">BERSYARAT</div>
                      <div className="text-lg font-extrabold text-amber-800">
                        {singlePlanResult.counts.conditional_feasible}
                      </div>
                    </div>
                    <div className="rounded-xl bg-slate-100 border border-slate-200 p-2.5">
                      <div className="text-[10px] text-slate-600">BELUM PASTI</div>
                      <div className="text-lg font-extrabold text-slate-800">
                        {singlePlanResult.counts.uncertain}
                      </div>
                    </div>
                    <div className="rounded-xl bg-red-50 border border-red-200 p-2.5">
                      <div className="text-[10px] text-red-700">TIDAK LAYAK</div>
                      <div className="text-lg font-extrabold text-red-800">
                        {singlePlanResult.counts.infeasible}
                      </div>
                    </div>
                  </div>

                  <WarningsBanner
                    dataWarnings={singlePlanResult.data_warnings}
                    requestWarnings={singlePlanResult.request_warnings}
                    technical
                  />

                  {/* Top 5 Ranked Feasible Technical Rows */}
                  {singlePlanResult.ranked_feasible.length > 0 && (
                    <div className="space-y-2">
                      <h4 className="text-xs font-bold uppercase text-slate-500">
                        5 Paket Layak Teratas (R10)
                      </h4>
                      {singlePlanResult.ranked_feasible.slice(0, 5).map((c, idx) => (
                        <div
                          key={c.route.join('>')}
                          className="rounded-xl border border-slate-200 p-3 space-y-2 text-xs"
                        >
                          <div className="flex flex-wrap items-center justify-between gap-2">
                            <span className="font-mono font-bold text-ink">
                              #{idx + 1} {c.route.join(' → ')}
                            </span>
                            <span className="font-mono text-[#0F766E] font-bold">
                              {formatRupiah(c.ticket_total_rp)} • selesai {formatMinutes(c.finish_min)} • skor {c.preference_score}
                            </span>
                          </div>
                          <div className="text-[11px] text-slate-600">
                            {c.route.map((id) => destinationsById[id]?.name ?? id).join(' → ')}
                          </div>
                          <RuleExplanationBox
                            checks={c.checks}
                            violations={c.violations}
                            missingInformation={c.missing_information}
                          />
                        </div>
                      ))}
                    </div>
                  )}

                  {/* Grouped Failures & Missing Info */}
                  {singlePlanResult.failure_summary_grouped.length > 0 && (
                    <div className="rounded-xl border border-red-200 bg-red-50/50 p-3.5 space-y-1.5 text-xs">
                      <div className="font-bold text-[#991B1B]">Ringkasan Pelanggaran Teratas:</div>
                      {singlePlanResult.failure_summary_grouped.slice(0, 6).map((f, i) => (
                        <div key={i} className="font-mono text-[11px] text-red-950">
                          [{f.rule_id}] {f.message} ({f.candidate_count} kandidat; ref: {f.references.join(', ')})
                        </div>
                      ))}
                    </div>
                  )}
                </div>
              )}

              {singleFilterResult && !singleLoading && (
                <div className="rounded-2xl border border-slate-200 bg-white p-5 shadow-card space-y-4">
                  <div className="flex items-center justify-between">
                    <h3 className="text-base font-extrabold text-ink">{selectedPreset?.title}</h3>
                    <span className="font-mono text-xs bg-slate-100 px-2.5 py-1 rounded-lg">
                      mode={singleFilterResult.mode} • cats=[{singleFilterResult.categories.join(', ')}]
                    </span>
                  </div>
                  <div className="grid grid-cols-4 gap-2 text-center font-mono text-xs">
                    <div className="rounded-xl bg-emerald-50 border border-emerald-200 p-2.5">
                      <div className="text-[10px] text-emerald-700">MATCHED</div>
                      <div className="text-lg font-extrabold text-emerald-800">{singleFilterResult.counts.matched}</div>
                    </div>
                    <div className="rounded-xl bg-amber-50 border border-amber-200 p-2.5">
                      <div className="text-[10px] text-amber-700">CONDITIONAL</div>
                      <div className="text-lg font-extrabold text-amber-800">{singleFilterResult.counts.conditional}</div>
                    </div>
                    <div className="rounded-xl bg-slate-100 border border-slate-200 p-2.5">
                      <div className="text-[10px] text-slate-600">UNCERTAIN</div>
                      <div className="text-lg font-extrabold text-slate-800">{singleFilterResult.counts.uncertain}</div>
                    </div>
                    <div className="rounded-xl bg-red-50 border border-red-200 p-2.5">
                      <div className="text-[10px] text-red-700">INFEASIBLE</div>
                      <div className="text-lg font-extrabold text-red-800">{singleFilterResult.counts.infeasible}</div>
                    </div>
                  </div>
                  <div className="space-y-2 max-h-96 overflow-y-auto">
                    {[...singleFilterResult.matched, ...singleFilterResult.conditional].map((item) => (
                      <div
                        key={item.destination_id}
                        className="rounded-xl border border-slate-200 p-3 flex items-center justify-between gap-2 text-xs"
                      >
                        <div>
                          <button
                            type="button"
                            onClick={() => onInspectDestination(item.destination_id)}
                            className="font-mono font-bold text-[#0F766E] hover:underline cursor-pointer"
                          >
                            {item.destination_id}
                          </button>{' '}
                          <span className="font-semibold text-ink">
                            {destinationsById[item.destination_id]?.name}
                          </span>
                        </div>
                        <StatusPill status={item.status} />
                      </div>
                    ))}
                  </div>
                </div>
              )}
            </div>
          </section>
        </div>
      )}

      {/* TAB 2: TECHNICAL PROLOG FILTER INSPECTOR */}
      {activeTab === 'inspector' && (
        <section className="rounded-2xl border border-slate-200 bg-white p-5 shadow-card space-y-4">
          <div className="flex flex-wrap items-center justify-between gap-3">
            <div>
              <h2 className="text-base font-bold text-ink">
                Pengujian Langsung <code className="font-mono">--filter-destinations</code> (schedule vs visit)
              </h2>
              <p className="text-xs text-slate-600">
                Uji penyaringan destinasi tunggal dengan kontrol penuh atas mode <code className="font-mono">schedule</code> (CQ1), <code className="font-mono">visit</code> (CQ2), kategori OR, dan fasilitas wajib R07.
              </p>
            </div>
            <button
              type="button"
              disabled={inspectorLoading}
              onClick={() => void handleRunFilterInspector()}
              className="min-h-[42px] inline-flex items-center gap-2 px-4 py-2 rounded-xl bg-[#0F766E] text-white text-xs font-bold hover:bg-[#115E59] cursor-pointer"
            >
              {inspectorLoading ? <RefreshCw className="w-4 h-4 animate-spin" /> : <Play className="w-4 h-4" />}
              <span>Jalankan Query Prolog</span>
            </button>
          </div>

          <div className="grid grid-cols-1 md:grid-cols-3 gap-4 text-xs">
            <div className="space-y-2">
              <label className="block font-bold text-slate-700">Tanggal &amp; Mode</label>
              <input
                type="date"
                value={filterDate}
                min={scheduleWindow?.from}
                max={scheduleWindow?.to}
                onChange={(e) => setFilterDate(e.target.value)}
                className="w-full min-h-[40px] rounded-xl border border-slate-300 px-3"
              />
              <div className="grid grid-cols-3 gap-1 p-1 rounded-xl bg-slate-100 border border-slate-200">
                {(['schedule', 'visit', 'auto'] as const).map((m) => (
                  <button
                    key={m}
                    type="button"
                    onClick={() => setFilterMode(m)}
                    className={`py-1.5 rounded-lg font-mono font-bold cursor-pointer ${
                      filterMode === m ? 'bg-[#0F766E] text-white' : 'text-slate-700'
                    }`}
                  >
                    {m}
                  </button>
                ))}
              </div>
            </div>

            <div>
              <label className="block font-bold text-slate-700 mb-1.5">Kategori Filter (OR)</label>
              <div className="flex flex-wrap gap-1.5">
                {metadata.taxonomies.categories.map((c) => (
                  <button
                    key={c}
                    type="button"
                    onClick={() => setFilterCats(toggleArr(filterCats, c))}
                    className={`px-2.5 py-1 rounded-full font-mono border cursor-pointer ${
                      filterCats.includes(c)
                        ? 'bg-[#0F766E] text-white border-[#0F766E]'
                        : 'bg-white text-slate-700 border-slate-300'
                    }`}
                  >
                    {c}
                  </button>
                ))}
              </div>
            </div>

            <div>
              <label className="block font-bold text-slate-700 mb-1.5">required_facilities (R07)</label>
              <div className="flex flex-wrap gap-1.5">
                {metadata.taxonomies.primary_facilities.map((f) => (
                  <button
                    key={f}
                    type="button"
                    onClick={() => setFilterFacs(toggleArr(filterFacs, f))}
                    className={`px-2.5 py-1 rounded-full font-mono border cursor-pointer ${
                      filterFacs.includes(f)
                        ? 'bg-slate-900 text-white border-slate-900'
                        : 'bg-white text-slate-700 border-slate-300'
                    }`}
                  >
                    {f}
                  </button>
                ))}
              </div>
            </div>
          </div>

          {inspectorReport && (
            <div className="space-y-3 pt-3 border-t border-slate-200">
              <div className="flex flex-wrap gap-2 font-mono text-xs">
                <span className="px-3 py-1 rounded-full bg-emerald-50 text-emerald-800 border border-emerald-200">
                  matched: {inspectorReport.counts.matched}
                </span>
                <span className="px-3 py-1 rounded-full bg-amber-50 text-amber-800 border border-amber-200">
                  conditional: {inspectorReport.counts.conditional}
                </span>
                <span className="px-3 py-1 rounded-full bg-slate-100 text-slate-800 border border-slate-200">
                  uncertain: {inspectorReport.counts.uncertain}
                </span>
                <span className="px-3 py-1 rounded-full bg-red-50 text-red-800 border border-red-200">
                  infeasible: {inspectorReport.counts.infeasible}
                </span>
              </div>

              <div className="max-h-[460px] overflow-y-auto space-y-2">
                {[
                  ...inspectorReport.matched,
                  ...inspectorReport.conditional,
                  ...inspectorReport.uncertain,
                  ...inspectorReport.infeasible.slice(0, 15),
                ].map((row) => (
                  <div key={row.destination_id} className="rounded-xl border border-slate-200 p-3 space-y-2">
                    <div className="flex flex-wrap items-center justify-between gap-2 text-xs">
                      <div className="flex items-center gap-2">
                        <button
                          type="button"
                          onClick={() => onInspectDestination(row.destination_id)}
                          className="font-mono font-bold text-[#0F766E] hover:underline cursor-pointer"
                        >
                          {row.destination_id}
                        </button>
                        <span className="font-semibold text-ink">
                          {destinationsById[row.destination_id]?.name}
                        </span>
                        {row.schedule_id && (
                          <span className="font-mono text-[10px] text-slate-500">{row.schedule_id}</span>
                        )}
                      </div>
                      <StatusPill status={row.status} />
                    </div>
                    <RuleExplanationBox
                      checks={row.checks}
                      violations={row.violations}
                      missingInformation={row.missing_information}
                    />
                  </div>
                ))}
              </div>
            </div>
          )}
        </section>
      )}

      {/* TAB 3: KB COMPLETENESS, FORMAL R01-R12 & 350 PROVENANCE SOURCES */}
      {activeTab === 'kb_audit' && (
        <div className="space-y-6">
          {/* Completeness & Tri-State Cards */}
          <section className="grid grid-cols-1 lg:grid-cols-2 gap-5">
            <div className="rounded-2xl border border-slate-200 bg-white p-5 shadow-card space-y-3">
              <h2 className="text-sm font-bold text-ink flex items-center gap-2">
                <CheckCircle2 className="w-4 h-4 text-[#0F766E]" />
                Metrik Kelengkapan Basis Pengetahuan
              </h2>
              <div className="grid grid-cols-2 gap-2.5 text-xs font-mono">
                <div className="rounded-xl bg-slate-50 border border-slate-200 p-3">
                  <div className="text-slate-500">destinations</div>
                  <div className="text-xl font-extrabold text-ink">{metadata.counts.destinations}</div>
                </div>
                <div className="rounded-xl bg-slate-50 border border-slate-200 p-3">
                  <div className="text-slate-500">locations (hubs)</div>
                  <div className="text-xl font-extrabold text-ink">
                    {metadata.counts.locations} ({metadata.hub_locations.length})
                  </div>
                </div>
                <div className="rounded-xl bg-slate-50 border border-slate-200 p-3">
                  <div className="text-slate-500">schedules / tariffs</div>
                  <div className="text-xl font-extrabold text-ink">
                    {metadata.counts.schedules} / {metadata.counts.tariffs}
                  </div>
                </div>
                <div className="rounded-xl bg-slate-50 border border-slate-200 p-3">
                  <div className="text-slate-500">travel_times (unknown)</div>
                  <div className="text-xl font-extrabold text-[#047857]">
                    {metadata.counts.travel_times} ({metadata.completeness.unknown_travel_time_ids.length})
                  </div>
                </div>
              </div>
              <div className="pt-2 border-t border-slate-100">
                <div className="text-xs font-bold text-slate-700 flex items-center gap-1.5 mb-2">
                  <Ban className="w-3.5 h-3.5" />
                  <span>4 Destinasi Tutup Permanen (windows: [])</span>
                </div>
                <div className="flex flex-wrap gap-1.5">
                  {metadata.permanently_closed_ids.map((id) => (
                    <button
                      key={id}
                      type="button"
                      onClick={() => onInspectDestination(id)}
                      className="px-2.5 py-1 rounded-lg bg-slate-100 hover:bg-slate-200 text-xs font-mono font-semibold text-slate-800 cursor-pointer"
                    >
                      {id}: {destinationsById[id]?.name}
                    </button>
                  ))}
                </div>
              </div>
            </div>

            <div className="rounded-2xl border border-slate-200 bg-white p-5 shadow-card space-y-3">
              <h2 className="text-sm font-bold text-ink flex items-center gap-2">
                <Scale className="w-4 h-4 text-[#0F766E]" />
                Representasi Tri-State &amp; 4 Status Keputusan (R09)
              </h2>
              <div className="flex flex-wrap gap-2">
                <FacilityBadge facilityKey="ramah_anak" state={true} />
                <FacilityBadge facilityKey="akses_kursi_roda" state={false} />
                <FacilityBadge facilityKey="tempat_ibadah" state={null} />
              </div>
              <div className="flex flex-wrap gap-2 pt-1">
                <StatusPill status="layak" />
                <StatusPill status="layak_bersyarat" />
                <StatusPill status="belum_dapat_dipastikan" />
                <StatusPill status="tidak_layak" />
              </div>
              <p className="text-xs text-slate-600 leading-relaxed">
                Atribut fasilitas <code className="font-mono">null</code> tercatat:{' '}
                <strong>{metadata.completeness.unknown_facilities.length}</strong>. Tarif{' '}
                <code className="font-mono">null</code> tercatat:{' '}
                <strong>{metadata.completeness.unknown_tariff_ids.length}</strong>.
              </p>
            </div>
          </section>

          {/* Formal Rules R01-R12 */}
          <section className="rounded-2xl border border-slate-200 bg-white p-5 shadow-card space-y-3">
            <h2 className="text-sm font-bold text-ink flex items-center gap-2">
              <BookOpen className="w-4 h-4 text-[#0F766E]" />
              Spesifikasi Formal Aturan SWI-Prolog (R01–R12)
            </h2>
            <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-3">
              {RULES_DOCS.map((rule) => (
                <article key={rule.id} className="rounded-xl border border-slate-200 bg-slate-50 p-3 space-y-1">
                  <div className="flex items-center justify-between">
                    <span className="font-mono text-xs font-bold px-2 py-0.5 rounded bg-[#0F766E] text-white">
                      {rule.id}
                    </span>
                    <span className="text-[10px] font-semibold uppercase text-slate-500">{rule.category}</span>
                  </div>
                  <h3 className="text-xs font-bold text-ink">{rule.title}</h3>
                  <p className="text-xs text-slate-600 leading-relaxed">{rule.summary}</p>
                </article>
              ))}
            </div>
          </section>

          {/* Searchable 350 Provenance Directory */}
          <section className="rounded-2xl border border-slate-200 bg-white p-5 shadow-card space-y-3">
            <div className="flex flex-wrap items-center justify-between gap-3">
              <h2 className="text-sm font-bold text-ink">
                Direktori Sumber Terarsip SHA-256 ({sourcesList.length} / {metadata.counts.sources})
              </h2>
              <div className="flex flex-wrap items-center gap-2">
                <div className="relative">
                  <Search className="w-3.5 h-3.5 text-slate-400 absolute left-3 top-1/2 -translate-y-1/2" />
                  <input
                    type="text"
                    value={sourceQuery}
                    onChange={(e) => setSourceQuery(e.target.value)}
                    placeholder="Cari SRC ID / URL / catatan…"
                    className="min-h-[38px] rounded-xl border border-slate-300 pl-8 pr-3 text-xs w-56"
                  />
                </div>
                <select
                  value={sourceKind}
                  onChange={(e) => setSourceKind(e.target.value)}
                  className="min-h-[38px] rounded-xl border border-slate-300 px-3 text-xs bg-white"
                >
                  <option value="all">Semua Jenis</option>
                  <option value="resmi">resmi</option>
                  <option value="komunitas">komunitas</option>
                  <option value="estimasi">estimasi</option>
                  <option value="asumsi">asumsi</option>
                </select>
              </div>
            </div>

            <div className="max-h-96 overflow-y-auto divide-y divide-slate-100 border border-slate-200 rounded-xl">
              {sourcesList.slice(0, 80).map((src) => {
                const km = SOURCE_KIND_LABELS[src.kind] ?? {
                  label: src.kind,
                  badgeClass: 'bg-slate-100 text-slate-700 border-slate-200',
                }
                return (
                  <div key={src.id} className="px-4 py-3 flex flex-wrap items-start justify-between gap-2 text-xs">
                    <div className="min-w-0 flex-1 space-y-0.5">
                      <div className="flex flex-wrap items-center gap-2">
                        <span className="font-mono font-bold text-ink">{src.id}</span>
                        <span className={`text-[10px] font-semibold px-2 py-0.5 rounded-full border ${km.badgeClass}`}>
                          {km.label}
                        </span>
                        {src.retrieved_at && <span className="text-[11px] text-slate-500">{src.retrieved_at}</span>}
                      </div>
                      {src.notes && <p className="text-slate-700">{src.notes}</p>}
                      {src.local_file && (
                        <p className="font-mono text-[10px] text-slate-400">
                          data/{src.local_file} {src.sha256 ? `• sha256:${src.sha256.slice(0, 12)}…` : ''}
                        </p>
                      )}
                    </div>
                    {src.url && (
                      <a
                        href={src.url}
                        target="_blank"
                        rel="noopener noreferrer"
                        className="inline-flex items-center gap-1 text-[#0F766E] font-semibold hover:underline shrink-0"
                      >
                        <ExternalLink className="w-3.5 h-3.5" />
                        URL
                      </a>
                    )}
                  </div>
                )
              })}
            </div>
          </section>
        </div>
      )}
    </div>
  )
}
