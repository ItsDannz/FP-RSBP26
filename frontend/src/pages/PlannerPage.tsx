import {
  AlertTriangle,
  Calendar,
  CheckCircle2,
  ChevronDown,
  ChevronLeft,
  ChevronRight,
  ChevronUp,
  Clock,
  CloudRain,
  Compass,
  CreditCard,
  HeartHandshake,
  Map as MapIcon,
  MapPin,
  Plus,
  RefreshCw,
  RotateCcw,
  Search,
  ShieldCheck,
  SlidersHorizontal,
  Sparkles,
  Sun,
  Trash2,
  Users,
  XCircle,
} from 'lucide-react'
import { useEffect, useMemo, useRef, useState } from 'react'
import { ConflictProposalPanel } from '../components/knowledge/ConflictProposalPanel'
import { WarningsBanner } from '../components/knowledge/WarningsBanner'
import { SurabayaRouteMap } from '../components/map/SurabayaRouteMap'
import { ItineraryTimeline } from '../components/planner/ItineraryTimeline'
import { LocationHubPicker } from '../components/planner/LocationHubPicker'
import { OptionalDestinationPicker } from '../components/planner/OptionalDestinationPicker'
import { PackageCard } from '../components/planner/PackageCard'
import { useKnowledge } from '../context/KnowledgeContext'
import { postPlan } from '../lib/api'
import { minutesToTimeInput, timeInputToMinutes } from '../lib/format'
import {
  getCategoryLabel,
  getFacilityLabel,
  getPaymentLabel,
  getVisitorCategoryLabel,
} from '../lib/rulesMeta'
import type { RequestPayload } from '../types/request'
import type { CandidateResult, PlanReportResponse } from '../types/response'

interface PlannerPageProps {
  request: RequestPayload
  onRequestChange: (next: RequestPayload) => void
  mustIncludeIds: string[]
  onMustIncludeChange: (ids: string[]) => void
  onResetRequest: () => void
  onInspectDestination: (destId: string) => void
}

type ResultTab = 'layak' | 'layak_bersyarat' | 'belum_dapat_dipastikan' | 'tidak_layak'

const PAGE_SIZE = 6

function toggleItem(list: string[], item: string): string[] {
  return list.includes(item) ? list.filter((x) => x !== item) : [...list, item]
}

export function PlannerPage({
  request,
  onRequestChange,
  mustIncludeIds,
  onMustIncludeChange,
  onResetRequest,
  onInspectDestination,
}: PlannerPageProps) {
  const { metadata } = useKnowledge()
  const scheduleWindow = metadata?.metadata?.schedule_window
  const [report, setReport] = useState<PlanReportResponse | null>(null)
  const [loading, setLoading] = useState(false)
  const [error, setError] = useState<string | null>(null)
  const [notice, setNotice] = useState<string | null>(null)
  const [activeTab, setActiveTab] = useState<ResultTab>('layak')
  const [currentPage, setCurrentPage] = useState(1)
  const [selectedRouteKey, setSelectedRouteKey] = useState<string | null>(null)
  const [advancedOpen, setAdvancedOpen] = useState(false)
  const [mobileView, setMobileView] = useState<'list' | 'map'>('list')
  const [maxCandidates, setMaxCandidates] = useState<number | null>(null)
  const resultsRef = useRef<HTMLDivElement | null>(null)

  // Keep destination_count >= mustIncludeIds.length automatically
  useEffect(() => {
    if (
      !request.maximize_destinations &&
      mustIncludeIds.length > request.destination_count &&
      mustIncludeIds.length <= 12
    ) {
      onRequestChange({
        ...request,
        destination_count: Math.min(6, mustIncludeIds.length),
        maximize_destinations: mustIncludeIds.length > 6 ? true : request.maximize_destinations,
      })
    }
  }, [mustIncludeIds.length, request, onRequestChange])

  const executePlan = async (
    reqToRun: RequestPayload,
    mustIds: string[],
    maxCand: number | null,
    infoNote?: string,
  ) => {
    setLoading(true)
    setError(null)
    setNotice(infoNote ?? null)
    try {
      const effectiveMax =
        reqToRun.destination_count >= 3 || reqToRun.maximize_destinations
          ? (maxCand ?? 200)
          : maxCand
      const res = await postPlan(reqToRun, {
        must_include_destinations: mustIds,
        max_candidates: effectiveMax,
      })
      setReport(res)
      setCurrentPage(1)

      if (res.counts.ranked_feasible + res.counts.unranked_feasible > 0) {
        setActiveTab('layak')
        const first = res.ranked_feasible[0] ?? res.unranked_feasible[0]
        setSelectedRouteKey(first ? first.route.join('>') : null)
      } else if (res.counts.conditional_feasible > 0) {
        setActiveTab('layak_bersyarat')
        setSelectedRouteKey(res.conditional_feasible[0]?.route.join('>') ?? null)
      } else if (res.counts.uncertain > 0) {
        setActiveTab('belum_dapat_dipastikan')
        setSelectedRouteKey(res.uncertain[0]?.route.join('>') ?? null)
      } else {
        setActiveTab('tidak_layak')
        setSelectedRouteKey(res.infeasible[0]?.route.join('>') ?? null)
      }

      setTimeout(() => {
        resultsRef.current?.scrollIntoView({ behavior: 'smooth', block: 'start' })
      }, 80)
    } catch (err: unknown) {
      setError(err instanceof Error ? err.message : 'Gagal menyusun rencana wisata.')
    } finally {
      setLoading(false)
    }
  }

  const activeList = useMemo<CandidateResult[]>(() => {
    if (!report) return []
    if (activeTab === 'layak') return [...report.ranked_feasible, ...report.unranked_feasible]
    if (activeTab === 'layak_bersyarat') return report.conditional_feasible
    if (activeTab === 'belum_dapat_dipastikan') return report.uncertain
    return report.infeasible
  }, [report, activeTab])

  const totalPages = Math.max(1, Math.ceil(activeList.length / PAGE_SIZE))
  const paginatedList = useMemo(() => {
    const start = (currentPage - 1) * PAGE_SIZE
    return activeList.slice(start, start + PAGE_SIZE)
  }, [activeList, currentPage])

  const selectedCandidate = useMemo<CandidateResult | null>(() => {
    if (!report) return null
    const all = [
      ...report.ranked_feasible,
      ...report.unranked_feasible,
      ...report.conditional_feasible,
      ...report.uncertain,
      ...report.infeasible,
    ]
    if (selectedRouteKey) {
      const found = all.find((c) => c.route.join('>') === selectedRouteKey)
      if (found) return found
    }
    return activeList[0] ?? all[0] ?? null
  }, [report, selectedRouteKey, activeList])

  if (!metadata) return null

  const timeInvalid = request.deadline_min < request.departure_min
  const totalVisitors = request.visitor_counts.reduce((sum, v) => sum + (v.count || 0), 0)

  const updateVisitorCount = (idx: number, patch: Partial<RequestPayload['visitor_counts'][0]>) => {
    const next = request.visitor_counts.map((vc, i) => (i === idx ? { ...vc, ...patch } : vc))
    onRequestChange({ ...request, visitor_counts: next })
  }

  const addVisitorGroup = () => {
    const used = new Set(request.visitor_counts.map((v) => v.visitor_category))
    const candidate =
      metadata.taxonomies.visitor_categories.find((c) => !used.has(c)) ?? 'wni_umum'
    if (used.has(candidate)) return
    const defaultMapping: Record<string, string> = {}
    for (const d of metadata.destinations) {
      if (d.tariff_summary.visitor_categories.includes(candidate)) {
        defaultMapping[d.id] = candidate
      } else if (d.tariff_summary.visitor_categories.includes('wni_umum')) {
        defaultMapping[d.id] = 'wni_umum'
      } else if (d.tariff_summary.visitor_categories.includes('umum')) {
        defaultMapping[d.id] = 'umum'
      }
    }
    onRequestChange({
      ...request,
      visitor_counts: [
        ...request.visitor_counts,
        {
          visitor_category: candidate,
          count: 1,
          tariff_categories: defaultMapping,
          condition_evidence: {},
        },
      ],
    })
  }

  const removeVisitorGroup = (idx: number) => {
    if (request.visitor_counts.length <= 1) return
    onRequestChange({
      ...request,
      visitor_counts: request.visitor_counts.filter((_, i) => i !== idx),
    })
  }

  const noFeasibleFound =
    report !== null &&
    report.counts.ranked_feasible === 0 &&
    report.counts.unranked_feasible === 0 &&
    report.counts.conditional_feasible === 0

  return (
    <div className="space-y-6">
      {/* CONSUMER PROMOTIONAL HERO (Screenshot 151142 Reimagined!) */}
      <section className="rounded-3xl bg-gradient-to-br from-[#0F766E] via-[#115E59] to-[#0F172A] text-white p-6 sm:p-8 shadow-floating relative overflow-hidden">
        <div className="max-w-3xl relative z-10">
          <div className="inline-flex items-center gap-1.5 px-3 py-1 rounded-full bg-white/15 border border-white/25 text-xs font-semibold text-teal-50 mb-3">
            <Sparkles className="w-3.5 h-3.5" aria-hidden="true" />
            <span>Panduan &amp; Perencana Liburan Resmi Kota Surabaya</span>
          </div>
          <h1 className="text-2xl sm:text-4xl font-extrabold tracking-tight leading-tight">
            Rencanakan Liburan Seru di Surabaya Tanpa Ribet
          </h1>
          <p className="mt-2.5 text-sm sm:text-base text-teal-50/90 leading-relaxed max-w-2xl">
            Cukup pilih titik berangkat, jam luang, anggaran, dan gaya liburan Anda. Kami bantu susun rute tempat wisata &amp; kuliner terbaik lengkap dengan jadwal kunjungan, estimasi biaya, dan peta siap jalan.
          </p>
        </div>

        {/* 4 Consumer-Friendly Value Pillars */}
        <div className="mt-6 grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-3 relative z-10">
          {[
            {
              Icon: Compass,
              title: `${metadata.counts.destinations} Destinasi Pilihan`,
              desc: 'Museum sejarah, pantai, taman kota, kampung wisata, hingga kuliner khas.',
            },
            {
              Icon: ShieldCheck,
              title: 'Harga & Jam Buka Asli',
              desc: 'Dicek langsung dari sumber terpercaya agar liburan bebas zonk.',
            },
            {
              Icon: MapPin,
              title: 'Rute Efisien & Hemat Waktu',
              desc: 'Waktu tempuh mobil nyata antar lokasi supaya tidak habis waktu di jalan.',
            },
            {
              Icon: HeartHandshake,
              title: 'Info Fasilitas Apa Adanya',
              desc: 'Jelas soal ramah anak, tempat ibadah, dan akses kursi roda tanpa klaim palsu.',
            },
          ].map(({ Icon, title, desc }) => (
            <div
              key={title}
              className="rounded-2xl bg-white/10 backdrop-blur-sm border border-white/15 px-4 py-3.5 flex items-start gap-3"
            >
              <span className="w-9 h-9 rounded-xl bg-white/15 flex items-center justify-center shrink-0">
                <Icon className="w-4 h-4 text-teal-200" aria-hidden="true" />
              </span>
              <div className="min-w-0">
                <div className="text-xs font-bold text-white">{title}</div>
                <div className="text-[11px] text-teal-100/90 mt-0.5 leading-snug">{desc}</div>
              </div>
            </div>
          ))}
        </div>
      </section>

      {/* SIMPLE 3-STEP ONBOARDING GUIDE */}
      <section className="grid grid-cols-1 md:grid-cols-3 gap-3">
        {[
          {
            step: '1',
            title: 'Tentukan Lokasi & Jadwal',
            desc: 'Pilih tempat berangkat (bisa deteksi posisi terdekat), tanggal, dan jam liburan Anda.',
          },
          {
            step: '2',
            title: 'Atur Jumlah Tempat & Minat',
            desc: 'Pilih 2 hingga 6 tempat atau mode 6+ (sebanyak mungkin), aktifkan maksimalkan jadwal, dan tambahkan tempat favorit Anda.',
          },
          {
            step: '3',
            title: 'Pilih Rute & Lihat Peta',
            desc: 'Bandingkan rekomendasi paling pas, lihat jadwal kunjungan & peta langsung di sebelah kanan.',
          },
        ].map((item) => (
          <div
            key={item.step}
            className="rounded-2xl border border-slate-200 bg-white px-4 py-3 flex items-start gap-3 shadow-card"
          >
            <span className="w-7 h-7 rounded-full bg-teal-50 border border-teal-200 text-[#0F766E] text-xs font-extrabold flex items-center justify-center shrink-0">
              {item.step}
            </span>
            <div>
              <div className="text-xs font-bold text-ink">{item.title}</div>
              <p className="text-[11px] text-slate-600 mt-0.5 leading-relaxed">{item.desc}</p>
            </div>
          </div>
        ))}
      </section>

      {/* FLOATING TOP PLANNER FORM (Wanderly + Triprise Clean Card) */}
      <form
        onSubmit={(e) => {
          e.preventDefault()
          if (!timeInvalid && totalVisitors >= 1) {
            void executePlan(request, mustIncludeIds, maxCandidates)
          }
        }}
        className="rounded-3xl border border-slate-200 bg-white p-5 sm:p-6 shadow-floating space-y-5"
      >
        {/* Row 1: Location Hub Picker (Start + Same/Diff Toggle + End + Geolocation) */}
        <LocationHubPicker
          startLocationId={request.start_location_id}
          endLocationId={request.end_location_id}
          onChangeStart={(locId) => onRequestChange({ ...request, start_location_id: locId })}
          onChangeEnd={(locId) => onRequestChange({ ...request, end_location_id: locId })}
          onChangeBoth={(sId, eId) =>
            onRequestChange({ ...request, start_location_id: sId, end_location_id: eId })
          }
        />

        {/* Row 2: Core Trip Inputs */}
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-12 gap-3 items-end">
          <div className="lg:col-span-2">
            <label htmlFor="plan-date" className="block text-xs font-bold text-slate-700 mb-1.5">
              Tanggal Liburan
            </label>
            <input
              id="plan-date"
              type="date"
              value={request.date}
              min={scheduleWindow?.from}
              max={scheduleWindow?.to}
              title={scheduleWindow?.from && scheduleWindow?.to
                ? `Jadwal tersedia ${scheduleWindow.from} sampai ${scheduleWindow.to}`
                : undefined}
              onChange={(e) => onRequestChange({ ...request, date: e.target.value })}
              className="w-full min-h-[44px] rounded-xl border border-slate-300 px-3 text-sm text-ink bg-white"
              required
            />
            {scheduleWindow?.from && scheduleWindow?.to && (
              <p className="mt-1 text-[10px] text-slate-500">
                Jadwal {scheduleWindow.from}–{scheduleWindow.to}
              </p>
            )}
          </div>

          <div className="lg:col-span-2">
            <label htmlFor="plan-dep" className="block text-xs font-bold text-slate-700 mb-1.5">
              Jam Berangkat
            </label>
            <input
              id="plan-dep"
              type="time"
              value={minutesToTimeInput(request.departure_min)}
              onChange={(e) =>
                onRequestChange({ ...request, departure_min: timeInputToMinutes(e.target.value) })
              }
              className="w-full min-h-[44px] rounded-xl border border-slate-300 px-3 text-sm text-ink tabular-nums"
              required
            />
          </div>

          <div className="lg:col-span-2">
            <label htmlFor="plan-dead" className="block text-xs font-bold text-slate-700 mb-1.5">
              Batas Jam Pulang
            </label>
            <input
              id="plan-dead"
              type="time"
              value={minutesToTimeInput(request.deadline_min)}
              onChange={(e) =>
                onRequestChange({ ...request, deadline_min: timeInputToMinutes(e.target.value) })
              }
              className={`w-full min-h-[44px] rounded-xl border px-3 text-sm text-ink tabular-nums ${
                timeInvalid ? 'border-[#DC2626] bg-red-50' : 'border-slate-300'
              }`}
              required
            />
          </div>

          <div className="lg:col-span-3">
            <label className="block text-xs font-bold text-slate-700 mb-1.5">
              Jumlah Tempat Tujuan
            </label>
            <div className="grid grid-cols-6 gap-1 p-1 rounded-xl bg-slate-100 border border-slate-200">
              {[2, 3, 4, 5, 6].map((n) => {
                const disabled = n < mustIncludeIds.length
                const active = !request.maximize_destinations && request.destination_count === n
                return (
                  <button
                    key={n}
                    type="button"
                    disabled={disabled}
                    onClick={() => {
                      onRequestChange({
                        ...request,
                        destination_count: n,
                        maximize_destinations: false,
                      })
                      setMaxCandidates(n >= 3 ? 200 : null)
                    }}
                    className={`min-h-[36px] rounded-lg text-xs font-bold transition-all cursor-pointer disabled:opacity-40 disabled:cursor-not-allowed ${
                      active
                        ? 'bg-[#0F766E] text-white shadow-sm'
                        : 'text-slate-700 hover:bg-white'
                    }`}
                  >
                    {n}
                  </button>
                )
              })}
              <button
                type="button"
                onClick={() => {
                  onRequestChange({
                    ...request,
                    destination_count: 6,
                    maximize_destinations: true,
                  })
                  setMaxCandidates(200)
                }}
                title="Cari paket dengan destinasi terbanyak (6 sampai 12 tempat) yang tetap muat dalam jadwal Anda"
                className={`min-h-[36px] rounded-lg text-xs font-extrabold transition-all cursor-pointer ${
                  request.maximize_destinations
                    ? 'bg-[#0F766E] text-white shadow-sm'
                    : 'text-[#0F766E] hover:bg-white'
                }`}
              >
                6+
              </button>
            </div>
          </div>

          <div className="lg:col-span-3">
            <label htmlFor="plan-budget" className="block text-xs font-bold text-slate-700 mb-1.5">
              Anggaran Total Tiket (Rp)
            </label>
            <input
              id="plan-budget"
              type="number"
              min={0}
              step={5000}
              value={request.budget_total_tickets_rp}
              onChange={(e) =>
                onRequestChange({
                  ...request,
                  budget_total_tickets_rp: Math.max(0, Number(e.target.value) || 0),
                })
              }
              className="w-full min-h-[44px] rounded-xl border border-slate-300 px-3 text-sm font-bold text-ink tabular-nums"
              required
            />
          </div>
        </div>

        {timeInvalid && (
          <p className="text-xs font-semibold text-[#B91C1C]">
            Batas jam pulang harus lebih lambat dari jam berangkat.
          </p>
        )}

        {/* Row 3: Optional Schedule Maximization Toggle + Mode 6+ Info */}
        <div className="grid grid-cols-1 lg:grid-cols-2 gap-3 items-stretch">
          <label
            className={`rounded-2xl border px-4 py-3 flex items-start gap-3 transition-all cursor-pointer ${
              request.maximize_schedule
                ? 'border-[#0F766E] bg-teal-50/60 ring-1 ring-teal-500/20'
                : 'border-slate-200 bg-slate-50/70 hover:border-teal-300'
            }`}
          >
            <input
              type="checkbox"
              checked={Boolean(request.maximize_schedule)}
              onChange={(e) =>
                onRequestChange({ ...request, maximize_schedule: e.target.checked })
              }
              className="mt-0.5 rounded border-slate-300 accent-[#0F766E] w-4 h-4 shrink-0"
            />
            <div className="min-w-0">
              <div className="text-xs font-bold text-ink flex items-center gap-1.5">
                <Clock className="w-3.5 h-3.5 text-[#0F766E] shrink-0" aria-hidden="true" />
                <span>Maksimalkan Jadwal Perjalanan</span>
              </div>
              <p className="text-[11px] text-slate-600 mt-0.5 leading-relaxed">
                Prioritaskan rencana yang memanfaatkan waktu hingga mendekati jam pulang, bukan yang selesai terlalu cepat.
              </p>
            </div>
          </label>

          {request.maximize_destinations ? (
            <div className="rounded-2xl border border-teal-200 bg-teal-50/60 px-4 py-3 flex items-start gap-2.5 text-xs text-teal-950">
              <Sparkles className="w-4 h-4 text-[#0F766E] mt-0.5 shrink-0" aria-hidden="true" />
              <div>
                <div className="font-bold text-[#0F766E]">Mode 6+ Destinasi Aktif</div>
                <p className="text-[11px] text-teal-900/90 mt-0.5 leading-relaxed">
                  Paket dengan jumlah destinasi terbanyak (mulai dari 6 hingga 12 tempat) yang tetap muat dari jam berangkat sampai jam pulang akan diutamakan.
                </p>
              </div>
            </div>
          ) : (
            <div className="rounded-2xl border border-slate-200 bg-slate-50/50 px-4 py-3 flex items-center justify-between gap-2 text-xs text-slate-600">
              <span className="text-[11px] leading-relaxed">
                Ingin mengunjungi tempat sebanyak mungkin dalam satu hari? Pilih tombol <strong className="text-[#0F766E]">6+</strong> di atas.
              </span>
            </div>
          )}
        </div>

        {/* Row 4: Optional Desired Destinations Picker */}
        <OptionalDestinationPicker
          selectedIds={mustIncludeIds}
          maxAllowed={request.maximize_destinations ? 12 : request.destination_count}
          onChange={onMustIncludeChange}
        />

        {/* Row 4: Quick Interest Pills + Expand Advanced Preferences + Primary CTA */}
        <div className="pt-3 border-t border-slate-100 flex flex-wrap items-center justify-between gap-3">
          <div className="flex flex-wrap items-center gap-2">
            <button
              type="button"
              onClick={() => setAdvancedOpen((v) => !v)}
              className="min-h-[42px] inline-flex items-center gap-2 px-4 py-2 rounded-xl border border-slate-300 bg-slate-50 hover:border-[#0F766E] text-xs font-bold text-ink transition-colors cursor-pointer"
            >
              <SlidersHorizontal className="w-4 h-4 text-[#0F766E]" />
              <span>
                Rombongan ({totalVisitors} org), Minat, Fasilitas &amp; Cuaca
              </span>
              {advancedOpen ? <ChevronUp className="w-4 h-4" /> : <ChevronDown className="w-4 h-4" />}
            </button>

            <button
              type="button"
              onClick={() => {
                onResetRequest()
                onMustIncludeChange([])
                setMaxCandidates(null)
              }}
              className="min-h-[42px] inline-flex items-center gap-1.5 px-3 py-2 rounded-xl text-xs font-semibold text-slate-600 hover:text-ink hover:bg-slate-100 cursor-pointer"
            >
              <RotateCcw className="w-3.5 h-3.5" />
              <span>Atur Ulang</span>
            </button>
          </div>

          <button
            type="submit"
            disabled={loading || timeInvalid || totalVisitors < 1}
            className="w-full sm:w-auto min-h-[46px] inline-flex items-center justify-center gap-2 px-7 py-2.5 rounded-xl bg-[#0F766E] text-white text-sm font-bold hover:bg-[#115E59] disabled:opacity-60 transition-colors shadow-sm cursor-pointer"
          >
            {loading ? (
              <RefreshCw className="w-4 h-4 animate-spin" />
            ) : (
              <Search className="w-4 h-4" />
            )}
            <span>{loading ? 'Sedang Menyusun Rencana…' : 'Buat Rencana Wisata'}</span>
          </button>
        </div>

        {/* Collapsible Clean Consumer Preferences */}
        {advancedOpen && (
          <div className="pt-4 border-t border-slate-200 grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5">
            {/* Group & Payment */}
            <div className="space-y-3">
              <div className="flex items-center justify-between">
                <span className="inline-flex items-center gap-1.5 text-xs font-bold text-ink">
                  <Users className="w-4 h-4 text-[#0F766E]" />
                  Jumlah Rombongan
                </span>
                <button
                  type="button"
                  onClick={addVisitorGroup}
                  className="inline-flex items-center gap-1 text-xs font-semibold text-[#0F766E] hover:underline cursor-pointer"
                >
                  <Plus className="w-3.5 h-3.5" />
                  Tambah
                </button>
              </div>

              <div className="space-y-2">
                {request.visitor_counts.map((vc, idx) => (
                  <div key={`${vc.visitor_category}-${idx}`} className="flex items-center gap-2">
                    <select
                      aria-label={`Kategori wisatawan ${idx + 1}`}
                      value={vc.visitor_category}
                      onChange={(e) => updateVisitorCount(idx, { visitor_category: e.target.value })}
                      className="flex-1 min-h-[40px] rounded-xl border border-slate-300 px-2.5 text-xs text-ink bg-white"
                    >
                      {metadata.taxonomies.visitor_categories.map((cat) => (
                        <option key={cat} value={cat}>
                          {getVisitorCategoryLabel(cat)}
                        </option>
                      ))}
                    </select>
                    <input
                      aria-label="Jumlah orang"
                      type="number"
                      min={0}
                      max={50}
                      value={vc.count}
                      onChange={(e) =>
                        updateVisitorCount(idx, { count: Math.max(0, Number(e.target.value)) })
                      }
                      className="w-16 min-h-[40px] rounded-xl border border-slate-300 px-2 text-sm text-center font-bold tabular-nums"
                    />
                    {request.visitor_counts.length > 1 && (
                      <button
                        type="button"
                        onClick={() => removeVisitorGroup(idx)}
                        aria-label="Hapus kategori"
                        className="min-h-[40px] min-w-[36px] inline-flex items-center justify-center rounded-xl text-slate-400 hover:text-[#DC2626] hover:bg-red-50 cursor-pointer"
                      >
                        <Trash2 className="w-4 h-4" />
                      </button>
                    )}
                  </div>
                ))}
              </div>

              <div className="grid grid-cols-2 gap-2">
                <div>
                  <label htmlFor="adv-max-travel" className="block text-[11px] font-semibold text-slate-600 mb-1">
                    Maks. Jarak Antar Tempat (mnt)
                  </label>
                  <input
                    id="adv-max-travel"
                    type="number"
                    min={0}
                    placeholder="Bebas"
                    value={request.max_interdestination_travel_min ?? ''}
                    onChange={(e) =>
                      onRequestChange({
                        ...request,
                        max_interdestination_travel_min:
                          e.target.value === '' ? null : Math.max(0, Number(e.target.value)),
                      })
                    }
                    className="w-full min-h-[38px] rounded-xl border border-slate-300 px-2.5 text-xs tabular-nums"
                  />
                </div>
                <div>
                  <label htmlFor="adv-max-dur" className="block text-[11px] font-semibold text-slate-600 mb-1">
                    Maks. Lama / Tempat (mnt)
                  </label>
                  <input
                    id="adv-max-dur"
                    type="number"
                    min={0}
                    placeholder="Bebas"
                    value={request.max_visit_duration_min ?? ''}
                    onChange={(e) =>
                      onRequestChange({
                        ...request,
                        max_visit_duration_min:
                          e.target.value === '' ? null : Math.max(0, Number(e.target.value)),
                      })
                    }
                    className="w-full min-h-[38px] rounded-xl border border-slate-300 px-2.5 text-xs tabular-nums"
                  />
                </div>
              </div>

              <div>
                <span className="inline-flex items-center gap-1.5 text-xs font-bold text-ink mb-1.5">
                  <CreditCard className="w-3.5 h-3.5 text-[#0F766E]" />
                  Metode Pembayaran Anda
                </span>
                <div className="flex flex-wrap gap-1.5">
                  {metadata.taxonomies.payment_methods.map((pm) => {
                    const active = request.available_payment_methods.includes(pm)
                    return (
                      <button
                        key={pm}
                        type="button"
                        onClick={() =>
                          onRequestChange({
                            ...request,
                            available_payment_methods: toggleItem(request.available_payment_methods, pm),
                          })
                        }
                        className={`px-2.5 py-1.5 rounded-full text-xs font-semibold border cursor-pointer ${
                          active
                            ? 'bg-[#0F766E] text-white border-[#0F766E]'
                            : 'bg-white text-slate-700 border-slate-300 hover:border-[#0F766E]'
                        }`}
                      >
                        {getPaymentLabel(pm)}
                      </button>
                    )
                  })}
                </div>
              </div>
            </div>

            {/* Categories & Weather */}
            <div className="space-y-3">
              <div>
                <span className="block text-xs font-bold text-ink mb-1.5">
                  Minat Wisata Anda (Diprioritaskan)
                </span>
                <div className="flex flex-wrap gap-1.5">
                  {metadata.taxonomies.categories.map((cat) => {
                    const active = request.preferred_categories.includes(cat)
                    return (
                      <button
                        key={cat}
                        type="button"
                        onClick={() =>
                          onRequestChange({
                            ...request,
                            preferred_categories: toggleItem(request.preferred_categories, cat),
                          })
                        }
                        className={`px-2.5 py-1.5 rounded-full text-xs font-semibold border cursor-pointer ${
                          active
                            ? 'bg-teal-50 text-[#0F766E] border-[#0F766E]'
                            : 'bg-white text-slate-600 border-slate-300'
                        }`}
                      >
                        {getCategoryLabel(cat)}
                      </button>
                    )
                  })}
                </div>
              </div>

              <div>
                <span className="block text-xs font-bold text-ink mb-1.5">
                  Kategori yang Wajib Ada di Paket
                </span>
                <div className="flex flex-wrap gap-1.5">
                  {metadata.taxonomies.categories.map((cat) => {
                    const active = request.required_categories.includes(cat)
                    return (
                      <button
                        key={cat}
                        type="button"
                        onClick={() =>
                          onRequestChange({
                            ...request,
                            required_categories: toggleItem(request.required_categories, cat),
                          })
                        }
                        className={`px-2.5 py-1.5 rounded-full text-xs font-semibold border cursor-pointer ${
                          active
                            ? 'bg-slate-900 text-white border-slate-900'
                            : 'bg-white text-slate-600 border-slate-300'
                        }`}
                      >
                        {getCategoryLabel(cat)}
                      </button>
                    )
                  })}
                </div>
                <label className="mt-2 flex items-center gap-2 text-xs text-slate-700 cursor-pointer">
                  <input
                    type="checkbox"
                    checked={request.distinct_category_assignment}
                    onChange={(e) =>
                      onRequestChange({ ...request, distinct_category_assignment: e.target.checked })
                    }
                    className="rounded border-slate-300 accent-[#0F766E] w-4 h-4"
                  />
                  <span>Setiap tempat mewakili tema wisata yang berbeda</span>
                </label>
              </div>

              <div className="space-y-2">
                <span className="block text-xs font-bold text-ink">Perkiraan Cuaca</span>
                <div className="grid grid-cols-2 gap-2">
                  <button
                    type="button"
                    onClick={() =>
                      onRequestChange({
                        ...request,
                        weather: 'cerah',
                        avoid_outdoor_when_raining: false,
                      })
                    }
                    className={`min-h-[38px] inline-flex items-center justify-center gap-1.5 rounded-xl border text-xs font-semibold cursor-pointer ${
                      request.weather !== 'hujan'
                        ? 'bg-teal-50 border-[#0F766E] text-[#0F766E]'
                        : 'bg-white border-slate-300 text-slate-700'
                    }`}
                  >
                    <Sun className="w-4 h-4" />
                    Cerah
                  </button>
                  <button
                    type="button"
                    onClick={() =>
                      onRequestChange({
                        ...request,
                        weather: 'hujan',
                        avoid_outdoor_when_raining: true,
                      })
                    }
                    className={`min-h-[38px] inline-flex items-center justify-center gap-1.5 rounded-xl border text-xs font-semibold cursor-pointer ${
                      request.weather === 'hujan'
                        ? 'bg-sky-50 border-sky-600 text-sky-800'
                        : 'bg-white border-slate-300 text-slate-700'
                    }`}
                  >
                    <CloudRain className="w-4 h-4" />
                    Hujan (Cari Indoor)
                  </button>
                </div>
              </div>
            </div>

            {/* Facilities */}
            <div className="space-y-3">
              <div>
                <span className="block text-xs font-bold text-ink mb-1">Fasilitas Wajib Tersedia</span>
                <p className="text-[11px] text-slate-500 mb-1.5">
                  Hanya tampilkan tempat yang menyediakan fasilitas ini (jika infonya belum pasti, ditandai Bersyarat).
                </p>
                <div className="flex flex-wrap gap-1.5">
                  {metadata.taxonomies.primary_facilities.map((fac) => {
                    const active = request.required_facilities.includes(fac)
                    return (
                      <button
                        key={fac}
                        type="button"
                        onClick={() => {
                          const nextReq = toggleItem(request.required_facilities, fac)
                          const nextPref = (request.preferred_facilities ?? []).filter(
                            (f) => !nextReq.includes(f),
                          )
                          onRequestChange({
                            ...request,
                            required_facilities: nextReq,
                            preferred_facilities: nextPref,
                          })
                        }}
                        className={`px-2.5 py-1.5 rounded-full text-xs font-semibold border cursor-pointer ${
                          active
                            ? 'bg-[#0F766E] text-white border-[#0F766E]'
                            : 'bg-white text-slate-700 border-slate-300'
                        }`}
                      >
                        {getFacilityLabel(fac)}
                      </button>
                    )
                  })}
                </div>
              </div>

              <div>
                <span className="block text-xs font-bold text-ink mb-1">Fasilitas Tambahan (Opsional)</span>
                <p className="text-[11px] text-slate-500 mb-1.5">
                  Tidak menggugurkan tempat, hanya membantu menaikkan urutan rekomendasi.
                </p>
                <div className="flex flex-wrap gap-1.5">
                  {metadata.taxonomies.primary_facilities.map((fac) => {
                    const isReq = request.required_facilities.includes(fac)
                    const active = (request.preferred_facilities ?? []).includes(fac)
                    return (
                      <button
                        key={fac}
                        type="button"
                        disabled={isReq}
                        onClick={() =>
                          onRequestChange({
                            ...request,
                            preferred_facilities: toggleItem(request.preferred_facilities ?? [], fac),
                          })
                        }
                        className={`px-2.5 py-1.5 rounded-full text-xs font-semibold border cursor-pointer disabled:opacity-40 ${
                          active
                            ? 'bg-emerald-50 text-[#047857] border-emerald-400'
                            : 'bg-white text-slate-700 border-slate-300'
                        }`}
                      >
                        {getFacilityLabel(fac)}
                      </button>
                    )
                  })}
                </div>
              </div>
            </div>
          </div>
        )}
      </form>

      {/* RESULTS AREA: SIDE-BY-SIDE ON ALL LAPTOPS (lg: 1024px+) WITH PAGINATION! */}
      <div ref={resultsRef} className="space-y-4">
        {notice && (
          <div className="rounded-xl border border-teal-200 bg-teal-50 px-4 py-3 text-xs font-semibold text-[#0F766E]">
            {notice}
          </div>
        )}

        {error && (
          <div className="rounded-xl border border-red-200 bg-[#FEF2F2] px-4 py-3.5 text-sm text-[#B91C1C]">
            <strong className="font-bold">Mohon Periksa Input:</strong> {error}
          </div>
        )}

        {loading && (
          <div className="rounded-2xl border border-slate-200 bg-white p-8 flex items-center justify-center gap-3 text-sm font-semibold text-[#0F766E] shadow-card">
            <RefreshCw className="w-5 h-5 animate-spin" />
            <span>Mencari kombinasi rute terbaik di Surabaya untuk Anda…</span>
          </div>
        )}

        {!loading && report && (
          <>
            {/* Mobile View Toggle (Daftar vs Peta & Jadwal) */}
            <div className="flex items-center justify-between gap-2 lg:hidden">
              <span className="text-xs font-bold text-slate-600">
                {report.counts.ranked_feasible + report.counts.unranked_feasible} paket cocok
              </span>
              <div className="inline-flex rounded-xl border border-slate-300 bg-white p-1 text-xs font-semibold">
                <button
                  type="button"
                  onClick={() => setMobileView('list')}
                  className={`px-3 py-1.5 rounded-lg cursor-pointer ${
                    mobileView === 'list' ? 'bg-[#0F766E] text-white' : 'text-slate-600'
                  }`}
                >
                  Daftar Paket
                </button>
                <button
                  type="button"
                  onClick={() => setMobileView('map')}
                  className={`inline-flex items-center gap-1 px-3 py-1.5 rounded-lg cursor-pointer ${
                    mobileView === 'map' ? 'bg-[#0F766E] text-white' : 'text-slate-600'
                  }`}
                >
                  <MapIcon className="w-3.5 h-3.5" />
                  Peta &amp; Jadwal
                </button>
              </div>
            </div>

            {noFeasibleFound && (
              <ConflictProposalPanel
                failures={
                  report.conflict_summary?.violated_rules_grouped ?? report.failure_summary_grouped
                }
                missingUncertain={report.missing_information_summary.uncertain}
                suggestions={
                  report.conflict_summary?.proposals_grouped ?? report.suggestions_grouped
                }
                currentRequest={request}
                loading={loading}
                onApplyProposal={(patched, note) => {
                  onRequestChange(patched)
                  void executePlan(patched, mustIncludeIds, maxCandidates, note)
                }}
              />
            )}

            {/* CLEAN 2-COLUMN SPLIT VIEW STARTING AT lg (1024px) */}
            <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
              {/* LEFT: Status Tabs + Paginated Package List (Always compact!) */}
              <div
                className={`lg:col-span-6 space-y-4 ${
                  mobileView === 'map' ? 'hidden lg:block' : 'block'
                }`}
              >
                <WarningsBanner
                  dataWarnings={report.data_warnings}
                  requestWarnings={report.request_warnings}
                />

                {!report.search_complete && (
                  <div className="rounded-xl border border-teal-200 bg-teal-50/60 px-4 py-2.5 text-xs text-teal-950 flex flex-wrap items-center justify-between gap-2">
                    <span>
                      Menampilkan sampel terbaik dari ribuan kemungkinan rute {request.destination_count} destinasi.
                    </span>
                    <button
                      type="button"
                      onClick={() => {
                        const nextMax = Math.min(800, (maxCandidates ?? 200) + 250)
                        setMaxCandidates(nextMax)
                        void executePlan(
                          request,
                          mustIncludeIds,
                          nextMax,
                          `Menampilkan lebih banyak alternatif rute (${nextMax} kombinasi diperiksa).`,
                        )
                      }}
                      className="px-3 py-1.5 rounded-lg bg-[#0F766E] text-white font-semibold hover:bg-[#115E59] cursor-pointer shrink-0"
                    >
                      Cari Lebih Banyak Alternatif
                    </button>
                  </div>
                )}

                {/* 4 Decision Status Tabs */}
                <div className="grid grid-cols-2 sm:grid-cols-4 gap-2" role="tablist">
                  {(
                    [
                      {
                        id: 'layak' as const,
                        label: 'Layak',
                        count: report.counts.ranked_feasible + report.counts.unranked_feasible,
                        Icon: CheckCircle2,
                        activeCls: 'bg-[#059669] text-white border-[#059669]',
                      },
                      {
                        id: 'layak_bersyarat' as const,
                        label: 'Bersyarat',
                        count: report.counts.conditional_feasible,
                        Icon: AlertTriangle,
                        activeCls: 'bg-[#D97706] text-white border-[#D97706]',
                      },
                      {
                        id: 'belum_dapat_dipastikan' as const,
                        label: 'Belum Pasti',
                        count: report.counts.uncertain,
                        Icon: Clock,
                        activeCls: 'bg-[#475569] text-white border-[#475569]',
                      },
                      {
                        id: 'tidak_layak' as const,
                        label: 'Tidak Cocok',
                        count: report.counts.infeasible,
                        Icon: XCircle,
                        activeCls: 'bg-[#DC2626] text-white border-[#DC2626]',
                      },
                    ] as const
                  ).map(({ id, label, count, Icon, activeCls }) => {
                    const active = activeTab === id
                    return (
                      <button
                        key={id}
                        role="tab"
                        type="button"
                        aria-selected={active}
                        onClick={() => {
                          setActiveTab(id)
                          setCurrentPage(1)
                        }}
                        className={`min-h-[44px] px-2.5 py-2 rounded-xl border text-xs font-bold flex items-center justify-between gap-1 transition-all cursor-pointer ${
                          active
                            ? `${activeCls} shadow-sm`
                            : 'bg-white text-slate-700 border-slate-200 hover:border-slate-300'
                        }`}
                      >
                        <span className="inline-flex items-center gap-1 truncate">
                          <Icon className="w-3.5 h-3.5 shrink-0" />
                          <span className="truncate">{label}</span>
                        </span>
                        <span
                          className={`px-1.5 py-0.5 rounded-full text-[11px] tabular-nums ${
                            active ? 'bg-white/20 text-white' : 'bg-slate-100 text-slate-700'
                          }`}
                        >
                          {count}
                        </span>
                      </button>
                    )
                  })}
                </div>

                {/* Paginated Cards */}
                {paginatedList.length === 0 ? (
                  <div className="rounded-2xl border border-slate-200 bg-white p-6 text-center text-sm text-slate-600">
                    Tidak ada paket pada kelompok ini.
                  </div>
                ) : (
                  <div className="space-y-3">
                    {paginatedList.map((cand, idx) => {
                      const globalRank =
                        activeTab === 'layak' || activeTab === 'layak_bersyarat'
                          ? (currentPage - 1) * PAGE_SIZE + idx + 1
                          : null
                      return (
                        <PackageCard
                          key={cand.route.join('>')}
                          candidate={cand}
                          request={report.request}
                          rank={globalRank}
                          isSelected={selectedCandidate?.route.join('>') === cand.route.join('>')}
                          onSelect={() => {
                            setSelectedRouteKey(cand.route.join('>'))
                            if (window.innerWidth < 1024) setMobileView('map')
                          }}
                          onInspectDestination={onInspectDestination}
                          rankingExplanations={
                            activeTab === 'layak'
                              ? report.ranking_explanations
                              : activeTab === 'layak_bersyarat'
                                ? report.conditional_ranking_explanations
                                : []
                          }
                        />
                      )
                    })}

                    {/* Clean Pagination Controls (Never infinite scroll wall!) */}
                    {totalPages > 1 && (
                      <div className="flex items-center justify-between gap-3 pt-2">
                        <button
                          type="button"
                          disabled={currentPage <= 1}
                          onClick={() => setCurrentPage((p) => Math.max(1, p - 1))}
                          className="min-h-[40px] inline-flex items-center gap-1 px-3.5 py-2 rounded-xl border border-slate-300 bg-white text-xs font-semibold text-ink hover:border-[#0F766E] disabled:opacity-40 cursor-pointer"
                        >
                          <ChevronLeft className="w-4 h-4" />
                          Sebelumnya
                        </button>
                        <span className="text-xs font-semibold text-slate-600 tabular-nums">
                          Halaman {currentPage} dari {totalPages}
                        </span>
                        <button
                          type="button"
                          disabled={currentPage >= totalPages}
                          onClick={() => setCurrentPage((p) => Math.min(totalPages, p + 1))}
                          className="min-h-[40px] inline-flex items-center gap-1 px-3.5 py-2 rounded-xl border border-slate-300 bg-white text-xs font-semibold text-ink hover:border-[#0F766E] disabled:opacity-40 cursor-pointer"
                        >
                          Berikutnya
                          <ChevronRight className="w-4 h-4" />
                        </button>
                      </div>
                    )}
                  </div>
                )}
              </div>

              {/* RIGHT: ALWAYS-VISIBLE STICKY MAP + LIVE ITINERARY PREVIEW */}
              <div
                className={`lg:col-span-6 space-y-4 lg:sticky lg:top-20 lg:max-h-[calc(100vh-5.5rem)] lg:overflow-y-auto lg:pr-1 ${
                  mobileView === 'list' ? 'hidden lg:block' : 'block'
                }`}
              >
                <SurabayaRouteMap
                  candidate={selectedCandidate}
                  startLocationId={request.start_location_id}
                  endLocationId={request.end_location_id}
                  onSelectDestination={onInspectDestination}
                  heightClass="h-72"
                />

                {selectedCandidate ? (
                  <ItineraryTimeline
                    candidate={selectedCandidate}
                    request={report.request}
                    packageRank={
                      activeTab === 'layak' || activeTab === 'layak_bersyarat'
                        ? activeList.findIndex(
                            (c) => c.route.join('>') === selectedCandidate.route.join('>'),
                          ) + 1 || null
                        : null
                    }
                    departureMin={report.request.departure_min}
                    startLocationId={report.request.start_location_id}
                    endLocationId={report.request.end_location_id}
                    onInspectDestination={onInspectDestination}
                  />
                ) : (
                  <div className="rounded-2xl border border-slate-200 bg-white p-5 text-xs text-slate-600 shadow-card">
                    Pilih salah satu paket di sebelah kiri untuk melihat peta rute dan jadwal kunjungannya secara langsung.
                  </div>
                )}
              </div>
            </div>
          </>
        )}
      </div>
    </div>
  )
}
