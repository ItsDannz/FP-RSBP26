import { Check, HelpCircle, X } from 'lucide-react'
import { getFacilityLabel } from '../../lib/rulesMeta'
import type { FacilityState } from '../../types/kb'

interface FacilityBadgeProps {
  facilityKey: string
  state: FacilityState | undefined
  compact?: boolean
}

export function FacilityBadge({ facilityKey, state, compact = false }: FacilityBadgeProps) {
  const label = getFacilityLabel(facilityKey)
  const normalized: FacilityState = state === true ? true : state === false ? false : null

  if (normalized === true) {
    return (
      <span
        title={`${label}: Terbukti tersedia pada sumber terverifikasi`}
        className={`inline-flex items-center gap-1 rounded-full border border-emerald-200 bg-[#ECFDF5] text-[#047857] font-medium ${
          compact ? 'px-2 py-0.5 text-[11px]' : 'px-2.5 py-1 text-xs'
        }`}
      >
        <Check className="w-3 h-3 shrink-0" aria-hidden="true" />
        <span>{compact ? label : `${label}: Tersedia`}</span>
      </span>
    )
  }

  if (normalized === false) {
    return (
      <span
        title={`${label}: Terbukti tidak tersedia pada sumber terverifikasi`}
        className={`inline-flex items-center gap-1 rounded-full border border-red-200 bg-[#FEF2F2] text-[#B91C1C] font-medium ${
          compact ? 'px-2 py-0.5 text-[11px]' : 'px-2.5 py-1 text-xs'
        }`}
      >
        <X className="w-3 h-3 shrink-0" aria-hidden="true" />
        <span>{compact ? `${label} (Tidak)` : `${label}: Tidak Ada`}</span>
      </span>
    )
  }

  return (
    <span
      title={`${label}: Belum diketahui — belum ditemukan informasi pasti; tidak diasumsikan tidak tersedia`}
      className={`inline-flex items-center gap-1 rounded-full border border-amber-200 bg-[#FFFBEB] text-[#B45309] font-medium ${
        compact ? 'px-2 py-0.5 text-[11px]' : 'px-2.5 py-1 text-xs'
      }`}
    >
      <HelpCircle className="w-3 h-3 shrink-0" aria-hidden="true" />
      <span>{compact ? `${label} (?)` : `${label}: Belum Diketahui`}</span>
    </span>
  )
}
