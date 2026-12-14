import { AlertTriangle, ExternalLink } from 'lucide-react'
import { useKnowledge } from '../../context/KnowledgeContext'
import type { RegistrationNoteItem } from '../../types/response'

interface RegistrationNotesBannerProps {
  notes?: RegistrationNoteItem[]
  compact?: boolean
}

export function RegistrationNotesBanner({
  notes = [],
  compact = false,
}: RegistrationNotesBannerProps) {
  const { destinationsById, openSourcesModal } = useKnowledge()

  // Deduplicate by destination_id + note
  const uniqueNotes: RegistrationNoteItem[] = []
  const seen = new Set<string>()
  for (const n of notes) {
    const key = `${n.destination_id}::${n.note}`
    if (!seen.has(key)) {
      seen.add(key)
      uniqueNotes.push(n)
    }
  }

  if (uniqueNotes.length === 0) return null

  return (
    <div
      className={`rounded-xl border border-amber-200 bg-[#FFFBEB] ${
        compact ? 'p-3' : 'p-4'
      }`}
    >
      <div className="flex items-center gap-1.5 text-xs font-bold text-[#92400E] mb-1.5">
        <AlertTriangle className="w-3.5 h-3.5 text-[#D97706] shrink-0" aria-hidden="true" />
        <span>Catatan Kunjungan & Pemesanan (Belum Diperiksa Otomatis)</span>
      </div>
      <ul className="space-y-1.5">
        {uniqueNotes.map((item, idx) => {
          const destName = destinationsById[item.destination_id]?.name ?? item.destination_id
          return (
            <li
              key={`${item.destination_id}-${idx}`}
              className="text-xs text-amber-950/90 leading-relaxed flex flex-wrap items-baseline justify-between gap-2"
            >
              <span>
                <strong className="font-semibold text-amber-950">{destName}:</strong> {item.note}
              </span>
              {item.source_ids && item.source_ids.length > 0 && (
                <button
                  type="button"
                  onClick={(e) => {
                    e.stopPropagation()
                    openSourcesModal(`Sumber Catatan — ${destName}`, item.source_ids || [])
                  }}
                  className="inline-flex items-center gap-1 text-[11px] font-semibold text-[#0F766E] hover:underline cursor-pointer shrink-0"
                >
                  <ExternalLink className="w-3 h-3" />
                  Sumber ({item.source_ids.length})
                </button>
              )}
            </li>
          )
        })}
      </ul>
    </div>
  )
}
