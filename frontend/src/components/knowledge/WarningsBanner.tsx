import { AlertCircle, ChevronDown, ChevronUp, Info } from 'lucide-react'
import { useState } from 'react'
import type { WarningItem } from '../../types/kb'

interface WarningsBannerProps {
  dataWarnings?: WarningItem[]
  requestWarnings?: WarningItem[]
  technical?: boolean
}

export function WarningsBanner({
  dataWarnings = [],
  requestWarnings = [],
  technical = false,
}: WarningsBannerProps) {
  const [expanded, setExpanded] = useState(false)
  const total = dataWarnings.length + requestWarnings.length
  if (total === 0) return null

  const humanizeWarning = (w: WarningItem): string => {
    if (technical) return `[${w.code}] ${w.message}`
    if (w.code === 'unverified_access_points') {
      return 'Estimasi waktu tempuh dihitung dari koordinat area utama masing-masing destinasi; lokasi gerbang parkir bisa sedikit berbeda.'
    }
    if (w.code === 'unknown_facilities') {
      return 'Sebagian destinasi belum memiliki data lengkap untuk semua jenis fasilitas. Destinasi yang fasilitasnya belum terkonfirmasi ditandai secara jelas agar bisa Anda cek sebelum berangkat.'
    }
    if (w.code === 'outside_verified_period') {
      return 'Tanggal yang Anda pilih memakai jadwal rutin mingguan; pastikan jam buka khusus hari libur sebelum berangkat.'
    }
    if (w.code === 'missing_visit_durations') {
      return 'Sebagian tempat wisata (seperti tur bus/perahu) memiliki durasi kunjungan yang perlu dikonfirmasi langsung.'
    }
    return w.message
  }

  return (
    <div className="rounded-xl border border-amber-200 bg-[#FFFBEB] px-4 py-2.5 text-sm">
      <button
        type="button"
        onClick={() => setExpanded((v) => !v)}
        className="w-full flex items-center justify-between gap-3 text-left cursor-pointer"
      >
        <div className="flex items-center gap-2 min-w-0">
          <Info className="w-4 h-4 text-[#B45309] shrink-0" aria-hidden="true" />
          <span className="text-xs font-semibold text-[#92400E]">
            {technical
              ? `Peringatan Data & Permintaan (${total})`
              : `Info Tambahan Sebelum Berangkat (${total} catatan)`}
          </span>
        </div>
        <span className="inline-flex items-center gap-1 text-xs font-semibold text-[#B45309] shrink-0">
          {expanded ? 'Tutup' : 'Baca'}
          {expanded ? <ChevronUp className="w-4 h-4" /> : <ChevronDown className="w-4 h-4" />}
        </span>
      </button>

      {expanded && (
        <div className="mt-2.5 pt-2.5 border-t border-amber-200/80 space-y-2 text-xs text-amber-950">
          {requestWarnings.map((w, idx) => (
            <div key={`req-${w.code}-${idx}`} className="flex items-start gap-2">
              <AlertCircle className="w-3.5 h-3.5 text-[#D97706] mt-0.5 shrink-0" />
              <span>{humanizeWarning(w)}</span>
            </div>
          ))}
          {dataWarnings.map((w, idx) => (
            <div key={`data-${w.code}-${idx}`} className="flex items-start gap-2">
              <Info className="w-3.5 h-3.5 text-[#B45309] mt-0.5 shrink-0" />
              <span>{humanizeWarning(w)}</span>
            </div>
          ))}
        </div>
      )}
    </div>
  )
}
