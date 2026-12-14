import {
  AlertTriangle,
  ArrowRight,
  Award,
  Car,
  Clock,
  Download,
  Eye,
  Loader2,
  MapPin,
  Sparkles,
} from 'lucide-react'
import { useState } from 'react'
import { useKnowledge } from '../../context/KnowledgeContext'
import { downloadItineraryPdf } from '../../lib/api'
import { formatMinutes, formatRupiah } from '../../lib/format'
import { getCategoryLabel, getFacilityLabel } from '../../lib/rulesMeta'
import type { RequestPayload } from '../../types/request'
import type { CandidateResult, RankingExplanation } from '../../types/response'
import { RegistrationNotesBanner } from '../knowledge/RegistrationNotesBanner'
import { RuleExplanationBox } from '../knowledge/RuleExplanationBox'
import { StatusPill } from '../layout/StatusPill'

interface PackageCardProps {
  candidate: CandidateResult
  request: RequestPayload
  rank?: number | null
  isSelected: boolean
  onSelect: () => void
  onInspectDestination: (destId: string) => void
  rankingExplanations?: RankingExplanation[]
}

export function PackageCard({
  candidate,
  request,
  rank,
  isSelected,
  onSelect,
  onInspectDestination,
  rankingExplanations = [],
}: PackageCardProps) {
  const { destinationsById } = useKnowledge()
  const [pdfLoading, setPdfLoading] = useState(false)

  const totalTravelMin = candidate.legs.reduce(
    (acc, leg) => (typeof leg.duration_min === 'number' ? acc + leg.duration_min : acc),
    0,
  )
  const hasUnknownLeg = candidate.legs.some((leg) => leg.duration_min === null)

  const uniqueCategories = Array.from(
    new Set(candidate.route.flatMap((id) => destinationsById[id]?.categories ?? [])),
  )

  const conditionalMissingFacilities =
    candidate.status === 'layak_bersyarat'
      ? candidate.missing_information.map((m) => {
          const ref = m.reference || ''
          const did = ref.split('.')[0]
          const dName = destinationsById[did]?.name ?? 'Destinasi'
          const fLabel = m.field ? getFacilityLabel(m.field) : 'Fasilitas'
          return `${dName}: ${fLabel}`
        })
      : []

  const myExplanations = rankingExplanations.filter(
    (e) => e.route.join('>') === candidate.route.join('>'),
  )

  return (
    <article
      onClick={onSelect}
      className={`rounded-2xl border bg-white p-4 sm:p-5 transition-all cursor-pointer ${
        isSelected
          ? 'border-[#0F766E] ring-2 ring-teal-500/20 shadow-floating'
          : 'border-slate-200 hover:border-teal-300 shadow-card'
      }`}
    >
      {/* Top Bar */}
      <div className="flex flex-wrap items-start justify-between gap-3">
        <div className="min-w-0 flex-1">
          <div className="flex flex-wrap items-center gap-2 mb-1.5">
            {typeof rank === 'number' && (
              <span className="inline-flex items-center gap-1 px-2.5 py-0.5 rounded-full bg-slate-900 text-white text-xs font-bold tabular-nums">
                <Award className="w-3 h-3 text-teal-300" aria-hidden="true" />
                Pilihan #{rank}
              </span>
            )}
            <StatusPill status={candidate.status} />
            <span className="inline-flex items-center gap-1 px-2 py-0.5 rounded-full bg-slate-100 text-slate-700 text-[11px] font-bold tabular-nums">
              <MapPin className="w-3 h-3 text-[#0F766E]" aria-hidden="true" />
              {candidate.route.length} Destinasi
            </span>
            {candidate.preference_score !== null && candidate.preference_score > 0 && (
              <span className="inline-flex items-center gap-1 px-2 py-0.5 rounded-full bg-teal-50 text-[#0F766E] border border-teal-200 text-[11px] font-semibold tabular-nums">
                <Sparkles className="w-3 h-3" aria-hidden="true" />
                Cocok {candidate.preference_score} Minat
              </span>
            )}
            {candidate.preferred_facility_score !== null && candidate.preferred_facility_score > 0 && (
              <span className="px-2 py-0.5 rounded-full bg-emerald-50 text-[#047857] border border-emerald-200 text-[11px] font-semibold tabular-nums">
                +{candidate.preferred_facility_score} Fasilitas Tambahan
              </span>
            )}
          </div>

          {/* Route Sequence */}
          <h3 className="text-sm sm:text-base font-bold text-ink flex flex-wrap items-center gap-1.5 leading-snug">
            {candidate.route.map((destId, idx) => (
              <span key={`${destId}-${idx}`} className="inline-flex items-center gap-1.5">
                <button
                  type="button"
                  onClick={(e) => {
                    e.stopPropagation()
                    onInspectDestination(destId)
                  }}
                  className="hover:text-[#0F766E] hover:underline text-left cursor-pointer"
                >
                  {destinationsById[destId]?.name ?? 'Destinasi'}
                </button>
                {idx < candidate.route.length - 1 && (
                  <ArrowRight className="w-4 h-4 text-slate-400 shrink-0" aria-hidden="true" />
                )}
              </span>
            ))}
          </h3>

          <div className="mt-1.5 flex flex-wrap items-center gap-1.5">
            {uniqueCategories.map((cat) => (
              <span
                key={cat}
                className="px-2 py-0.5 rounded-md bg-slate-100 text-slate-700 text-[11px] font-medium"
              >
                {getCategoryLabel(cat)}
              </span>
            ))}
          </div>
        </div>

        {/* Right Price & Finish Box */}
        <div className="text-left sm:text-right shrink-0">
          <div className="text-[11px] font-medium text-slate-500">Total Tiket Masuk</div>
          <div className="text-lg font-extrabold text-ink tabular-nums">
            {formatRupiah(candidate.ticket_total_rp, { zeroAsFree: true })}
          </div>
          <div className="mt-1 flex sm:justify-end items-center gap-2 text-xs text-slate-600 tabular-nums">
            <span className="inline-flex items-center gap-1">
              <Clock className="w-3.5 h-3.5 text-[#0F766E]" aria-hidden="true" />
              Selesai {formatMinutes(candidate.finish_min)} WIB
            </span>
          </div>
        </div>
      </div>

      {/* Horizontal Trip Segment Strip */}
      <div className="mt-3.5 pt-3 border-t border-slate-100 flex flex-wrap items-center justify-between gap-2 text-xs text-slate-600">
        <div className="flex flex-wrap items-center gap-x-4 gap-y-1 tabular-nums">
          {candidate.visits.map((v, i) => (
            <span key={`${v.destination_id}-${i}`} className="inline-flex items-center gap-1">
              <span className="w-4 h-4 rounded-full bg-teal-50 text-[#0F766E] font-bold text-[10px] inline-flex items-center justify-center border border-teal-200">
                {i + 1}
              </span>
              <span className="font-medium text-ink">
                {formatMinutes(v.start_min)}–{formatMinutes(v.end_min)}
              </span>
              {typeof v.wait_min === 'number' && v.wait_min > 0 && (
                <span className="text-[11px] text-[#B45309]">(tunggu {v.wait_min} mnt)</span>
              )}
            </span>
          ))}
          <span className="inline-flex items-center gap-1 text-slate-500">
            <Car className="w-3.5 h-3.5 text-slate-400" aria-hidden="true" />
            {hasUnknownLeg ? 'Waktu tempuh sebagian belum tersedia' : `Total jalan ${totalTravelMin} mnt`}
          </span>
        </div>

        <div className="flex items-center gap-2 shrink-0">
          <button
            type="button"
            disabled={pdfLoading}
            onClick={(e) => {
              e.stopPropagation()
              setPdfLoading(true)
              void downloadItineraryPdf(request, candidate, rank).finally(() => setPdfLoading(false))
            }}
            className="inline-flex items-center gap-1 px-2.5 py-1 rounded-lg border border-slate-300 bg-white text-[11px] font-semibold text-slate-700 hover:border-[#0F766E] hover:text-[#0F766E] disabled:opacity-50 transition-colors cursor-pointer"
          >
            {pdfLoading ? (
              <Loader2 className="w-3 h-3 animate-spin" aria-hidden="true" />
            ) : (
              <Download className="w-3 h-3" aria-hidden="true" />
            )}
            <span>PDF</span>
          </button>
          <span className="inline-flex items-center gap-1 text-xs font-semibold text-[#0F766E]">
            <Eye className="w-3.5 h-3.5" aria-hidden="true" />
            {isSelected ? 'Ditampilkan' : 'Lihat Peta'}
          </span>
        </div>
      </div>

      {/* Conditional Feasible Banner */}
      {conditionalMissingFacilities.length > 0 && (
        <div className="mt-3 rounded-xl border border-amber-200 bg-[#FFFBEB] px-3 py-2 text-xs text-amber-950 flex items-start gap-2">
          <AlertTriangle className="w-4 h-4 text-[#D97706] mt-0.5 shrink-0" aria-hidden="true" />
          <div>
            <strong className="font-semibold">Perlu dicek lagi sebelum berangkat:</strong>{' '}
            {conditionalMissingFacilities.join(' • ')} (belum ada info pasti)
          </div>
        </div>
      )}

      {/* Friendly Ranking Explanation Callout */}
      {myExplanations.length > 0 && (
        <div className="mt-3 rounded-xl border border-teal-200/80 bg-teal-50/50 px-3 py-2 text-xs text-teal-950">
          <strong className="font-semibold text-[#0F766E]">Mengapa jadi pilihan #{rank}?</strong>{' '}
          {myExplanations[0].message.replace(
            'urutan ID menjadi pemecah seri',
            'urutan abjad menjadi pemecah seri',
          )}
        </div>
      )}

      {/* Registration Notes */}
      {candidate.registration_notes && candidate.registration_notes.length > 0 && (
        <div className="mt-3">
          <RegistrationNotesBanner notes={candidate.registration_notes} compact />
        </div>
      )}

      {/* Collapsible Rule Trace Accordion — explicitly kept by user request! */}
      <div className="mt-3">
        <RuleExplanationBox
          title="Jejak Penalaran Aturan Paket"
          checks={candidate.checks}
          violations={candidate.violations}
          missingInformation={candidate.missing_information}
          rankingExplanations={myExplanations}
        />
      </div>
    </article>
  )
}
