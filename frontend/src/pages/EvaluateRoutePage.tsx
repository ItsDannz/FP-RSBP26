import {
  ArrowDown,
  ArrowRight,
  ArrowUp,
  CheckCircle2,
  CloudRain,
  Plus,
  RefreshCw,
  Route as RouteIcon,
  Sun,
  Trash2,
} from 'lucide-react'
import { useState } from 'react'
import { RegistrationNotesBanner } from '../components/knowledge/RegistrationNotesBanner'
import { RuleExplanationBox } from '../components/knowledge/RuleExplanationBox'
import { WarningsBanner } from '../components/knowledge/WarningsBanner'
import { PermanentlyClosedBadge, StatusPill } from '../components/layout/StatusPill'
import { SurabayaRouteMap } from '../components/map/SurabayaRouteMap'
import { ItineraryTimeline } from '../components/planner/ItineraryTimeline'
import { LocationHubPicker } from '../components/planner/LocationHubPicker'
import { useKnowledge } from '../context/KnowledgeContext'
import { postEvaluateRoute } from '../lib/api'
import { formatMinutes, formatRupiah, minutesToTimeInput, timeInputToMinutes } from '../lib/format'
import { getFacilityLabel } from '../lib/rulesMeta'
import type { RequestPayload } from '../types/request'
import type { EvaluateRouteResponse } from '../types/response'

interface EvaluateRoutePageProps {
  request: RequestPayload
  onRequestChange: (next: RequestPayload) => void
  onInspectDestination: (destId: string) => void
}

function toggleItem(list: string[], item: string): string[] {
  return list.includes(item) ? list.filter((x) => x !== item) : [...list, item]
}

export function EvaluateRoutePage({
  request,
  onRequestChange,
  onInspectDestination,
}: EvaluateRoutePageProps) {
  const { metadata, destinationsById } = useKnowledge()
  const [route, setRoute] = useState<string[]>(['DEST038', 'DEST064'])
  const [pickerDestId, setPickerDestId] = useState<string>('DEST004')
  const [evaluation, setEvaluation] = useState<EvaluateRouteResponse | null>(null)
  const [loading, setLoading] = useState(false)
  const [error, setError] = useState<string | null>(null)

  if (!metadata) return null

  const scheduleWindow = metadata.metadata.schedule_window
  const availableToAdd = metadata.destinations.filter((d) => !route.includes(d.id))

  const handleAddDest = () => {
    if (route.length >= 12 || !pickerDestId || route.includes(pickerDestId)) return
    const nextRoute = [...route, pickerDestId]
    setRoute(nextRoute)
    const nextCandidate = metadata.destinations.find(
      (d) => !d.permanently_closed && !nextRoute.includes(d.id),
    )
    if (nextCandidate) setPickerDestId(nextCandidate.id)
  }

  const handleRemoveDest = (idx: number) => {
    setRoute(route.filter((_, i) => i !== idx))
  }

  const moveDest = (idx: number, delta: -1 | 1) => {
    const target = idx + delta
    if (target < 0 || target >= route.length) return
    const copy = [...route]
    ;[copy[idx], copy[target]] = [copy[target], copy[idx]]
    setRoute(copy)
  }

  const runAudit = async () => {
    if (route.length < 2 || route.length > 12) {
      setError('Pilih antara 2 sampai 12 tempat wisata berbeda untuk diperiksa.')
      return
    }
    setLoading(true)
    setError(null)
    try {
      const alignedReq: RequestPayload = {
        ...request,
        destination_count: route.length,
        maximize_destinations: false,
      }
      onRequestChange(alignedReq)
      const res = await postEvaluateRoute(alignedReq, route)
      setEvaluation(res)
    } catch (err: unknown) {
      setError(err instanceof Error ? err.message : 'Gagal memeriksa rute pilihan Anda.')
    } finally {
      setLoading(false)
    }
  }

  return (
    <div className="space-y-6">
      {/* Friendly Header */}
      <section className="rounded-3xl border border-slate-200 bg-white p-5 sm:p-6 shadow-card">
        <div className="flex items-start gap-3">
          <span className="w-10 h-10 rounded-xl bg-teal-50 border border-teal-200 text-[#0F766E] flex items-center justify-center shrink-0">
            <RouteIcon className="w-5 h-5" />
          </span>
          <div>
            <h1 className="text-xl sm:text-2xl font-extrabold text-ink">
              Cek Rute Pilihan Anda Sendiri
            </h1>
            <p className="text-xs sm:text-sm text-slate-600 mt-1">
              Sudah punya daftar 2 hingga 12 tempat yang ingin dikunjungi di Surabaya? Susun urutannya di sini untuk mengecek apakah jam buka, waktu perjalanan, anggaran tiket, dan fasilitasnya saling cocok.
            </p>
          </div>
        </div>
      </section>

      <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
        {/* Left: Simple Route Builder & Trip Settings */}
        <div className="lg:col-span-5 space-y-4 min-w-0">
          <div className="rounded-2xl border border-slate-200 bg-white p-5 shadow-card space-y-5 min-w-0">
            <LocationHubPicker
              startLocationId={request.start_location_id}
              endLocationId={request.end_location_id}
              onChangeStart={(locId) => onRequestChange({ ...request, start_location_id: locId })}
              onChangeEnd={(locId) => onRequestChange({ ...request, end_location_id: locId })}
              onChangeBoth={(sId, eId) =>
                onRequestChange({ ...request, start_location_id: sId, end_location_id: eId })
              }
            />

            {/* Ordered Route List */}
            <div className="space-y-2.5 pt-2 border-t border-slate-100">
              <div className="flex items-center justify-between">
                <h2 className="text-xs font-bold text-slate-700 uppercase tracking-wider">
                  Urutan Tempat Tujuan ({route.length}/12)
                </h2>
                <span className="text-[11px] text-slate-500">Geser urutan dengan tombol panah</span>
              </div>

              <ol className="space-y-2">
                {route.map((destId, idx) => {
                  const dest = destinationsById[destId]
                  return (
                    <li
                      key={destId}
                      className="rounded-xl border border-slate-200 bg-slate-50/70 px-3 py-2.5 flex items-center justify-between gap-2"
                    >
                      <div className="flex items-center gap-2.5 min-w-0">
                        <span className="w-6 h-6 rounded-full bg-[#0F766E] text-white text-xs font-bold flex items-center justify-center shrink-0">
                          {idx + 1}
                        </span>
                        <div className="min-w-0">
                          <button
                            type="button"
                            onClick={() => onInspectDestination(destId)}
                            className="text-xs font-bold text-ink hover:text-[#0F766E] truncate block text-left cursor-pointer"
                          >
                            {dest?.name ?? 'Destinasi'}
                          </button>
                          {dest?.permanently_closed && (
                            <div className="mt-1">
                              <PermanentlyClosedBadge />
                            </div>
                          )}
                        </div>
                      </div>

                      <div className="flex items-center gap-1 shrink-0">
                        <button
                          type="button"
                          disabled={idx === 0}
                          onClick={() => moveDest(idx, -1)}
                          aria-label="Naikkan urutan"
                          className="min-h-[34px] min-w-[34px] inline-flex items-center justify-center rounded-lg border border-slate-200 bg-white text-slate-600 hover:text-ink disabled:opacity-35 cursor-pointer"
                        >
                          <ArrowUp className="w-3.5 h-3.5" />
                        </button>
                        <button
                          type="button"
                          disabled={idx === route.length - 1}
                          onClick={() => moveDest(idx, 1)}
                          aria-label="Turunkan urutan"
                          className="min-h-[34px] min-w-[34px] inline-flex items-center justify-center rounded-lg border border-slate-200 bg-white text-slate-600 hover:text-ink disabled:opacity-35 cursor-pointer"
                        >
                          <ArrowDown className="w-3.5 h-3.5" />
                        </button>
                        <button
                          type="button"
                          onClick={() => handleRemoveDest(idx)}
                          aria-label="Hapus tempat"
                          className="min-h-[34px] min-w-[34px] inline-flex items-center justify-center rounded-lg border border-slate-200 bg-white text-slate-500 hover:text-[#DC2626] hover:border-red-200 cursor-pointer"
                        >
                          <Trash2 className="w-3.5 h-3.5" />
                        </button>
                      </div>
                    </li>
                  )
                })}
              </ol>

              {route.length < 12 && (
                <div className="flex items-end gap-2 pt-1">
                  <div className="flex-1 min-w-0">
                    <label htmlFor="eval-add" className="block text-xs font-semibold text-slate-700 mb-1">
                      Tambah Tempat Wisata
                    </label>
                    <select
                      id="eval-add"
                      value={pickerDestId}
                      onChange={(e) => setPickerDestId(e.target.value)}
                      className="w-full min-h-[42px] rounded-xl border border-slate-300 px-3 text-xs text-ink bg-white"
                    >
                      {availableToAdd.map((d) => (
                        <option key={d.id} value={d.id}>
                          {d.name}
                          {d.permanently_closed ? ' (Tutup Permanen)' : ''}
                        </option>
                      ))}
                    </select>
                  </div>
                  <button
                    type="button"
                    onClick={handleAddDest}
                    className="min-h-[42px] inline-flex items-center gap-1 px-3.5 py-2 rounded-xl border border-[#0F766E] bg-teal-50 text-[#0F766E] text-xs font-bold hover:bg-[#0F766E] hover:text-white transition-colors cursor-pointer shrink-0"
                  >
                    <Plus className="w-4 h-4" />
                    Tambah
                  </button>
                </div>
              )}
            </div>

            {/* Compact Trip Settings */}
            <div className="pt-3 border-t border-slate-100 space-y-3">
              <div className="grid grid-cols-3 gap-2">
                <div>
                  <label htmlFor="ev-date" className="block text-[11px] font-bold text-slate-700 mb-1">
                    Tanggal
                  </label>
                  <input
                    id="ev-date"
                    type="date"
                    value={request.date}
                    min={scheduleWindow?.from}
                    max={scheduleWindow?.to}
                    title={scheduleWindow?.from && scheduleWindow?.to
                      ? `Jadwal tersedia ${scheduleWindow.from} sampai ${scheduleWindow.to}`
                      : undefined}
                    onChange={(e) => onRequestChange({ ...request, date: e.target.value })}
                    className="w-full min-h-[40px] rounded-xl border border-slate-300 px-2 text-xs"
                  />
                </div>
                <div>
                  <label htmlFor="ev-dep" className="block text-[11px] font-bold text-slate-700 mb-1">
                    Berangkat
                  </label>
                  <input
                    id="ev-dep"
                    type="time"
                    value={minutesToTimeInput(request.departure_min)}
                    onChange={(e) =>
                      onRequestChange({ ...request, departure_min: timeInputToMinutes(e.target.value) })
                    }
                    className="w-full min-h-[40px] rounded-xl border border-slate-300 px-2 text-xs tabular-nums"
                  />
                </div>
                <div>
                  <label htmlFor="ev-dead" className="block text-[11px] font-bold text-slate-700 mb-1">
                    Pulang
                  </label>
                  <input
                    id="ev-dead"
                    type="time"
                    value={minutesToTimeInput(request.deadline_min)}
                    onChange={(e) =>
                      onRequestChange({ ...request, deadline_min: timeInputToMinutes(e.target.value) })
                    }
                    className="w-full min-h-[40px] rounded-xl border border-slate-300 px-2 text-xs tabular-nums"
                  />
                </div>
              </div>

              <div className="grid grid-cols-2 gap-2.5">
                <div>
                  <label htmlFor="ev-budget" className="block text-[11px] font-bold text-slate-700 mb-1">
                    Anggaran Tiket (Rp)
                  </label>
                  <input
                    id="ev-budget"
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
                    className="w-full min-h-[40px] rounded-xl border border-slate-300 px-3 text-xs font-bold tabular-nums"
                  />
                </div>
                <div>
                  <span className="block text-[11px] font-bold text-slate-700 mb-1">Cuaca</span>
                  <div className="grid grid-cols-2 gap-1">
                    <button
                      type="button"
                      onClick={() =>
                        onRequestChange({ ...request, weather: 'cerah', avoid_outdoor_when_raining: false })
                      }
                      className={`min-h-[40px] inline-flex items-center justify-center gap-1 rounded-xl border text-xs font-semibold cursor-pointer ${
                        request.weather !== 'hujan'
                          ? 'bg-teal-50 border-[#0F766E] text-[#0F766E]'
                          : 'bg-white border-slate-300 text-slate-700'
                      }`}
                    >
                      <Sun className="w-3.5 h-3.5" />
                      Cerah
                    </button>
                    <button
                      type="button"
                      onClick={() =>
                        onRequestChange({ ...request, weather: 'hujan', avoid_outdoor_when_raining: true })
                      }
                      className={`min-h-[40px] inline-flex items-center justify-center gap-1 rounded-xl border text-xs font-semibold cursor-pointer ${
                        request.weather === 'hujan'
                          ? 'bg-sky-50 border-sky-600 text-sky-800'
                          : 'bg-white border-slate-300 text-slate-700'
                      }`}
                    >
                      <CloudRain className="w-3.5 h-3.5" />
                      Hujan
                    </button>
                  </div>
                </div>
              </div>

              <div>
                <span className="block text-[11px] font-bold text-slate-700 mb-1.5">
                  Fasilitas Wajib (Opsional)
                </span>
                <div className="flex flex-wrap gap-1.5">
                  {metadata.taxonomies.primary_facilities.map((fac) => {
                    const active = request.required_facilities.includes(fac)
                    return (
                      <button
                        key={fac}
                        type="button"
                        onClick={() =>
                          onRequestChange({
                            ...request,
                            required_facilities: toggleItem(request.required_facilities, fac),
                          })
                        }
                        className={`px-2.5 py-1 rounded-full text-xs font-semibold border cursor-pointer ${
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
            </div>

            <button
              type="button"
              disabled={loading || route.length < 2}
              onClick={() => void runAudit()}
              className="w-full min-h-[46px] inline-flex items-center justify-center gap-2 px-4 py-2.5 rounded-xl bg-[#0F766E] text-white text-sm font-bold hover:bg-[#115E59] disabled:opacity-60 transition-colors cursor-pointer"
            >
              {loading ? <RefreshCw className="w-4 h-4 animate-spin" /> : <CheckCircle2 className="w-4 h-4" />}
              <span>{loading ? 'Memeriksa Rute…' : 'Periksa Kelayakan Rute Ini'}</span>
            </button>
          </div>
        </div>

        {/* Right: Clean Audit Result + Sticky Map & Timeline */}
        <div className="lg:col-span-7 space-y-4">
          {error && (
            <div className="rounded-xl border border-red-200 bg-[#FEF2F2] p-4 text-sm text-[#B91C1C]">
              {error}
            </div>
          )}

          {!evaluation && !loading && (
            <div className="rounded-2xl border border-slate-200 bg-white p-10 text-center space-y-3 shadow-card">
              <div className="w-12 h-12 rounded-2xl bg-teal-50 border border-teal-200 text-[#0F766E] mx-auto flex items-center justify-center">
                <RouteIcon className="w-6 h-6" />
              </div>
              <h2 className="text-base font-bold text-ink">Siap Memeriksa Rute Pilihan Anda</h2>
              <p className="text-sm text-slate-600 max-w-md mx-auto">
                Susun 2 hingga 12 tempat wisata di panel kiri lalu klik tombol di bawah untuk melihat jadwal kunjungan, estimasi perjalanan, peta rute, dan unduh kartu perjalanan PDF.
              </p>
              <button
                type="button"
                disabled={route.length < 2}
                onClick={() => void runAudit()}
                className="min-h-[44px] inline-flex items-center gap-2 px-5 py-2.5 rounded-xl bg-[#0F766E] text-white text-sm font-bold hover:bg-[#115E59] cursor-pointer"
              >
                <span>Periksa Sekarang</span>
                <ArrowRight className="w-4 h-4" />
              </button>
            </div>
          )}

          {evaluation && !loading && (
            <>
              <div className="rounded-2xl border border-slate-200 bg-white p-5 shadow-card space-y-4">
                <div className="flex flex-wrap items-center justify-between gap-3">
                  <div>
                    <div className="text-xs font-semibold text-slate-500">Hasil Pemeriksaan Rute</div>
                    <h2 className="text-lg font-extrabold text-ink mt-0.5">
                      {evaluation.result.route
                        .map((id) => destinationsById[id]?.name ?? 'Destinasi')
                        .join(' → ')}
                    </h2>
                  </div>
                  <StatusPill status={evaluation.result.status} size="md" />
                </div>

                <div className="grid grid-cols-2 sm:grid-cols-4 gap-3">
                  <div className="rounded-xl bg-slate-50 border border-slate-200 p-3">
                    <div className="text-[11px] text-slate-500">Total Tiket</div>
                    <div className="text-base font-extrabold text-ink tabular-nums mt-0.5">
                      {formatRupiah(evaluation.result.ticket_total_rp, { zeroAsFree: true })}
                    </div>
                  </div>
                  <div className="rounded-xl bg-slate-50 border border-slate-200 p-3">
                    <div className="text-[11px] text-slate-500">Perkiraan Selesai</div>
                    <div className="text-base font-extrabold text-ink tabular-nums mt-0.5">
                      {formatMinutes(evaluation.result.finish_min)} WIB
                    </div>
                  </div>
                  <div className="rounded-xl bg-slate-50 border border-slate-200 p-3">
                    <div className="text-[11px] text-slate-500">Kendala Ditemukan</div>
                    <div className="text-base font-extrabold text-[#DC2626] tabular-nums mt-0.5">
                      {evaluation.result.violations.length}
                    </div>
                  </div>
                  <div className="rounded-xl bg-slate-50 border border-slate-200 p-3">
                    <div className="text-[11px] text-slate-500">Info Perlu Dicek</div>
                    <div className="text-base font-extrabold text-[#D97706] tabular-nums mt-0.5">
                      {evaluation.result.missing_information.length}
                    </div>
                  </div>
                </div>

                <WarningsBanner
                  dataWarnings={evaluation.data_warnings}
                  requestWarnings={evaluation.request_warnings}
                />

                <RegistrationNotesBanner notes={evaluation.result.registration_notes} />

                <RuleExplanationBox
                  title="Jejak Penalaran Aturan pada Rute Ini"
                  checks={evaluation.result.checks}
                  violations={evaluation.result.violations}
                  missingInformation={evaluation.result.missing_information}
                  defaultOpen={evaluation.result.status !== 'layak'}
                />
              </div>

              <div className="grid grid-cols-1 xl:grid-cols-2 gap-4">
                <SurabayaRouteMap
                  candidate={evaluation.result}
                  startLocationId={evaluation.request.start_location_id}
                  endLocationId={evaluation.request.end_location_id}
                  onSelectDestination={onInspectDestination}
                  heightClass="h-80"
                />
                <ItineraryTimeline
                  candidate={evaluation.result}
                  request={evaluation.request}
                  departureMin={evaluation.request.departure_min}
                  startLocationId={evaluation.request.start_location_id}
                  endLocationId={evaluation.request.end_location_id}
                  onInspectDestination={onInspectDestination}
                />
              </div>
            </>
          )}
        </div>
      </div>
    </div>
  )
}
