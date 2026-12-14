import {
  AlertTriangle,
  Ban,
  Building2,
  CheckCircle2,
  Clock,
  Layers,
  Sun,
  XCircle,
} from 'lucide-react'
import type { CandidateStatus } from '../../types/response'

interface StatusPillProps {
  status: CandidateStatus
  size?: 'sm' | 'md'
}

const STATUS_CONFIG: Record<
  CandidateStatus,
  { label: string; classes: string; Icon: typeof CheckCircle2 }
> = {
  layak: {
    label: 'Layak',
    classes: 'bg-[#ECFDF5] text-[#047857] border-[#A7F3D0]',
    Icon: CheckCircle2,
  },
  layak_bersyarat: {
    label: 'Layak Bersyarat',
    classes: 'bg-[#FFFBEB] text-[#B45309] border-[#FDE68A]',
    Icon: AlertTriangle,
  },
  belum_dapat_dipastikan: {
    label: 'Belum Pasti',
    classes: 'bg-[#F1F5F9] text-[#334155] border-[#CBD5E1]',
    Icon: Clock,
  },
  tidak_layak: {
    label: 'Tidak Layak',
    classes: 'bg-[#FEF2F2] text-[#B91C1C] border-[#FECACA]',
    Icon: XCircle,
  },
}

export function StatusPill({ status, size = 'sm' }: StatusPillProps) {
  const cfg = STATUS_CONFIG[status] ?? STATUS_CONFIG.belum_dapat_dipastikan
  const Icon = cfg.Icon
  const sizing = size === 'md' ? 'px-3 py-1.5 text-xs gap-1.5' : 'px-2.5 py-1 text-xs gap-1'
  return (
    <span
      className={`inline-flex items-center font-semibold rounded-full border whitespace-nowrap ${sizing} ${cfg.classes}`}
    >
      <Icon className={size === 'md' ? 'w-3.5 h-3.5 shrink-0' : 'w-3 h-3 shrink-0'} aria-hidden="true" />
      <span>{cfg.label}</span>
    </span>
  )
}

export function PermanentlyClosedBadge() {
  return (
    <span className="inline-flex items-center gap-1 px-2.5 py-1 text-xs font-semibold rounded-full bg-[#334155] text-white whitespace-nowrap">
      <Ban className="w-3 h-3 shrink-0" aria-hidden="true" />
      <span>Tutup Permanen</span>
    </span>
  )
}

export function SettingBadge({ setting }: { setting: 'indoor' | 'outdoor' | 'mixed' | null }) {
  if (setting === 'indoor') {
    return (
      <span className="inline-flex items-center gap-1 px-2 py-0.5 text-[11px] font-medium rounded-full bg-teal-50 text-[#0F766E] border border-teal-200">
        <Building2 className="w-3 h-3" aria-hidden="true" />
        Indoor
      </span>
    )
  }
  if (setting === 'outdoor') {
    return (
      <span className="inline-flex items-center gap-1 px-2 py-0.5 text-[11px] font-medium rounded-full bg-sky-50 text-sky-700 border border-sky-200">
        <Sun className="w-3 h-3" aria-hidden="true" />
        Outdoor
      </span>
    )
  }
  if (setting === 'mixed') {
    return (
      <span className="inline-flex items-center gap-1 px-2 py-0.5 text-[11px] font-medium rounded-full bg-slate-100 text-slate-700 border border-slate-200">
        <Layers className="w-3 h-3" aria-hidden="true" />
        Campuran
      </span>
    )
  }
  return (
    <span className="inline-flex items-center gap-1 px-2 py-0.5 text-[11px] font-medium rounded-full bg-amber-50 text-[#B45309] border border-amber-200">
      Area Belum Diketahui
    </span>
  )
}
