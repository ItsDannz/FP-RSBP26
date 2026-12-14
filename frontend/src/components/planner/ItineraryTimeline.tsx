import { Car, Clock, Download, Flag, Loader2, MapPin, Navigation, Ticket } from 'lucide-react'
import { useState } from 'react'
import { useKnowledge } from '../../context/KnowledgeContext'
import { downloadItineraryPdf } from '../../lib/api'
import { formatMinutes, formatRupiah } from '../../lib/format'
import type { RequestPayload } from '../../types/request'
import type { CandidateResult } from '../../types/response'
import { RegistrationNotesBanner } from '../knowledge/RegistrationNotesBanner'
import { StatusPill } from '../layout/StatusPill'

interface ItineraryTimelineProps {
  candidate: CandidateResult
  request: RequestPayload
  packageRank?: number | null
  departureMin: number
  startLocationId: string
  endLocationId: string
  onInspectDestination?: (destId: string) => void
}

export function ItineraryTimeline({
  candidate,
  request,
  packageRank,
  departureMin,
  startLocationId,
  endLocationId,
  onInspectDestination,
}: ItineraryTimelineProps) {
  const { destinationsById, locationsById } = useKnowledge()
  const [downloading, setDownloading] = useState(false)
  const [pdfError, setPdfError] = useState<string | null>(null)
  const startLoc = locationsById[startLocationId]
  const endLoc = locationsById[endLocationId]

  const handleDownloadPdf = async () => {
    setDownloading(true)
    setPdfError(null)
    try {
      await downloadItineraryPdf(request, candidate, packageRank)
    } catch (err: unknown) {
      setPdfError(err instanceof Error ? err.message : 'Gagal mengunduh PDF.')
    } finally {
      setDownloading(false)
    }
  }

  return (
    <div className="rounded-2xl border border-slate-200 bg-white shadow-card overflow-hidden">
      <div className="px-4 py-3 border-b border-slate-200 bg-slate-50 flex flex-wrap items-center justify-between gap-2">
        <div className="min-w-0 flex-1">
          <div className="flex items-center gap-2">
            <h3 className="text-xs font-bold uppercase tracking-wider text-slate-500">
              Ringkasan Jadwal Perjalanan ({candidate.route.length} Destinasi)
            </h3>
            <StatusPill status={candidate.status} />
          </div>
          <p className="text-sm font-bold text-ink mt-0.5 truncate">
            {candidate.route.map((id) => destinationsById[id]?.name ?? 'Destinasi').join(' → ')}
          </p>
        </div>

        <button
          type="button"
          disabled={downloading}
          onClick={() => void handleDownloadPdf()}
          className="min-h-[38px] inline-flex items-center gap-1.5 px-3.5 py-1.5 rounded-xl bg-[#0F766E] text-white text-xs font-bold hover:bg-[#115E59] disabled:opacity-60 transition-colors shadow-sm cursor-pointer shrink-0"
        >
          {downloading ? (
            <Loader2 className="w-3.5 h-3.5 animate-spin" aria-hidden="true" />
          ) : (
            <Download className="w-3.5 h-3.5" aria-hidden="true" />
          )}
          <span>{downloading ? 'Menyiapkan PDF…' : 'Unduh PDF'}</span>
        </button>
      </div>

      {pdfError && (
        <div className="px-4 py-2 bg-[#FEF2F2] border-b border-red-200 text-xs text-[#B91C1C]">
          {pdfError}
        </div>
      )}

      <div className="p-4 space-y-4">
        {/* Clean Tourist Metrics */}
        <div className="grid grid-cols-3 gap-2">
          <div className="rounded-xl bg-slate-50 border border-slate-200 p-2.5">
            <div className="text-[11px] text-slate-500">Total Tiket</div>
            <div className="text-sm font-bold text-ink tabular-nums mt-0.5">
              {formatRupiah(candidate.ticket_total_rp, { zeroAsFree: true })}
            </div>
          </div>
          <div className="rounded-xl bg-slate-50 border border-slate-200 p-2.5">
            <div className="text-[11px] text-slate-500">Perkiraan Selesai</div>
            <div className="text-sm font-bold text-ink tabular-nums mt-0.5">
              {formatMinutes(candidate.finish_min)} WIB
            </div>
          </div>
          <div className="rounded-xl bg-slate-50 border border-slate-200 p-2.5">
            <div className="text-[11px] text-slate-500">Kecocokan Minat</div>
            <div className="text-sm font-bold text-[#0F766E] tabular-nums mt-0.5">
              {candidate.preference_score !== null ? `${candidate.preference_score} kategori` : '—'}
            </div>
          </div>
        </div>

        {/* Vertical Timeline (No Technical IDs) */}
        <ol className="relative border-l-2 border-teal-200 ml-3 space-y-4 pl-5">
          {/* Departure */}
          <li className="relative">
            <span className="absolute -left-[29px] top-0.5 w-4 h-4 rounded-full bg-slate-900 border-2 border-white flex items-center justify-center">
              <Navigation className="w-2.5 h-2.5 text-white" aria-hidden="true" />
            </span>
            <div className="text-xs font-bold text-ink tabular-nums">
              {formatMinutes(departureMin)} WIB — Berangkat
            </div>
            <div className="text-xs text-slate-600">{startLoc?.name ?? 'Titik Berangkat'}</div>
          </li>

          {/* Interleaved Legs + Visits */}
          {candidate.route.map((destId, idx) => {
            const leg = candidate.legs[idx]
            const visit = candidate.visits.find((v) => v.destination_id === destId) ?? candidate.visits[idx]
            const dest = destinationsById[destId]

            return (
              <li key={`${destId}-${idx}`} className="relative space-y-2">
                {leg && (
                  <div className="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-full bg-slate-100 text-[11px] font-medium text-slate-700 tabular-nums">
                    <Car className="w-3 h-3 text-[#0F766E]" aria-hidden="true" />
                    <span>
                      Perjalanan mobil sekitar{' '}
                      {leg.duration_min !== null ? `${leg.duration_min} menit` : 'belum tersedia'}
                    </span>
                  </div>
                )}

                <div className="relative rounded-xl border border-slate-200 bg-slate-50/70 p-3">
                  <span className="absolute -left-[31px] top-3 w-5 h-5 rounded-full bg-[#0F766E] text-white text-[11px] font-bold flex items-center justify-center border-2 border-white">
                    {idx + 1}
                  </span>
                  <div className="flex items-start justify-between gap-2">
                    <button
                      type="button"
                      onClick={() => onInspectDestination?.(destId)}
                      className="text-left text-xs font-bold text-ink hover:text-[#0F766E] hover:underline transition-colors cursor-pointer"
                    >
                      {dest?.name ?? 'Destinasi'}
                    </button>
                    <button
                      type="button"
                      onClick={() => onInspectDestination?.(destId)}
                      className="text-[11px] font-semibold text-[#0F766E] hover:underline shrink-0 cursor-pointer"
                    >
                      Detail
                    </button>
                  </div>

                  {visit ? (
                    <div className="mt-2 flex flex-wrap items-center gap-x-4 gap-y-1 text-[11px] text-slate-600 tabular-nums">
                      <span className="inline-flex items-center gap-1">
                        <Clock className="w-3 h-3 text-[#0F766E]" />
                        Kunjungan:{' '}
                        <strong className="text-ink">
                          {formatMinutes(visit.start_min)}–{formatMinutes(visit.end_min)} WIB
                        </strong>
                      </span>
                      <span className="inline-flex items-center gap-1">
                        <Ticket className="w-3 h-3 text-[#0F766E]" />
                        Tiket:{' '}
                        <strong className="text-ink">
                          {formatRupiah(visit.ticket_subtotal_rp, { zeroAsFree: true })}
                        </strong>
                      </span>
                      {typeof visit.wait_min === 'number' && visit.wait_min > 0 && (
                        <span className="text-[#B45309] font-semibold">
                          Waktu tunggu buka: {visit.wait_min} menit
                        </span>
                      )}
                    </div>
                  ) : (
                    <p className="mt-1 text-[11px] text-slate-500">
                      Jadwal kunjungan tidak cocok dengan jam operasional saat ini.
                    </p>
                  )}
                </div>
              </li>
            )
          })}

          {/* Return leg & arrival */}
          <li className="relative space-y-1.5">
            {candidate.legs[candidate.route.length] && (
              <div className="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-full bg-slate-100 text-[11px] font-medium text-slate-700 tabular-nums">
                <Car className="w-3 h-3 text-[#0F766E]" aria-hidden="true" />
                <span>
                  Perjalanan pulang sekitar{' '}
                  {candidate.legs[candidate.route.length].duration_min !== null
                    ? `${candidate.legs[candidate.route.length].duration_min} menit`
                    : 'belum tersedia'}
                </span>
              </div>
            )}
            <div>
              <span className="absolute -left-[29px] bottom-0.5 w-4 h-4 rounded-full bg-[#059669] border-2 border-white flex items-center justify-center">
                <Flag className="w-2.5 h-2.5 text-white" aria-hidden="true" />
              </span>
              <div className="text-xs font-bold text-ink tabular-nums">
                {formatMinutes(candidate.finish_min)} WIB — Tiba di Titik Pulang
              </div>
              <div className="text-xs text-slate-600 inline-flex items-center gap-1">
                <MapPin className="w-3 h-3 text-slate-400" />
                <span>{endLoc?.name ?? 'Titik Pulang'}</span>
              </div>
            </div>
          </li>
        </ol>

        <RegistrationNotesBanner notes={candidate.registration_notes} compact />
      </div>
    </div>
  )
}
