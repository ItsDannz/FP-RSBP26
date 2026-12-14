import { AlertOctagon, ArrowRight, RefreshCw, Wrench } from 'lucide-react'
import { formatMinutes, formatRupiah } from '../../lib/format'
import type { RequestPayload } from '../../types/request'
import type { FailureGroupRow, MissingGroupRow, SuggestionGroupRow } from '../../types/response'

interface ConflictProposalPanelProps {
  failures: FailureGroupRow[]
  missingUncertain: MissingGroupRow[]
  suggestions: SuggestionGroupRow[]
  currentRequest: RequestPayload
  onApplyProposal: (patched: RequestPayload, note: string) => void
  loading?: boolean
}

export function ConflictProposalPanel({
  failures,
  missingUncertain,
  suggestions,
  currentRequest,
  onApplyProposal,
  loading = false,
}: ConflictProposalPanelProps) {
  function buildActionForSuggestion(
    sug: SuggestionGroupRow,
  ): { label: string; apply: () => void } | null {
    const val = typeof sug.value === 'number' ? sug.value : null
    if (sug.rule_id === 'R03' && val !== null && val > currentRequest.budget_total_tickets_rp) {
      return {
        label: `Sesuaikan anggaran ke ${formatRupiah(val)} & Cari Ulang`,
        apply: () =>
          onApplyProposal(
            { ...currentRequest, budget_total_tickets_rp: val },
            `Anggaran disesuaikan ke ${formatRupiah(val)} dan rencana dievaluasi ulang.`,
          ),
      }
    }
    if (sug.rule_id === 'R06' && val !== null && val > currentRequest.deadline_min && val <= 1439) {
      return {
        label: `Mundurkan jam pulang ke ${formatMinutes(val)} WIB & Cari Ulang`,
        apply: () =>
          onApplyProposal(
            { ...currentRequest, deadline_min: val },
            `Batas pulang dimundurkan ke ${formatMinutes(val)} WIB.`,
          ),
      }
    }
    if (sug.rule_id === 'R08' && currentRequest.avoid_outdoor_when_raining) {
      return {
        label: 'Sertakan tempat outdoor juga & Cari Ulang',
        apply: () =>
          onApplyProposal(
            { ...currentRequest, avoid_outdoor_when_raining: false },
            'Pencarian diperluas untuk menyertakan tempat outdoor.',
          ),
      }
    }
    if (sug.rule_id === 'R04') {
      return {
        label: 'Coba hari Selasa (banyak museum buka) & Cari Ulang',
        apply: () =>
          onApplyProposal(
            { ...currentRequest, date: '2026-12-08' },
            'Tanggal dicoba pada hari Selasa agar museum & tempat wisata buka.',
          ),
      }
    }
    if (sug.rule_id === 'R07' && currentRequest.required_facilities.length > 0) {
      return {
        label: 'Jadikan fasilitas wajib sebagai opsional & Cari Ulang',
        apply: () =>
          onApplyProposal(
            {
              ...currentRequest,
              preferred_facilities: Array.from(
                new Set([
                  ...(currentRequest.preferred_facilities ?? []),
                  ...currentRequest.required_facilities,
                ]),
              ),
              required_facilities: [],
            },
            'Fasilitas wajib diubah menjadi preferensi tambahan agar lebih banyak pilihan cocok.',
          ),
      }
    }
    return null
  }

  return (
    <section className="rounded-2xl border border-red-200 bg-white shadow-card overflow-hidden">
      <div className="px-5 py-4 bg-[#FEF2F2] border-b border-red-200 flex items-start gap-3">
        <AlertOctagon className="w-5 h-5 text-[#DC2626] mt-0.5 shrink-0" aria-hidden="true" />
        <div>
          <h3 className="text-sm font-bold text-[#991B1B]">
            Belum Ditemukan Rencana yang Cocok dengan Semua Syarat
          </h3>
          <p className="text-xs text-red-900/80 mt-0.5">
            Kami tidak mengubah pilihan Anda secara otomatis. Lihat penyebab utamanya di bawah, lalu pilih saran penyesuaian yang Anda inginkan.
          </p>
        </div>
      </div>

      <div className="p-5 grid gap-5 lg:grid-cols-2">
        <div className="space-y-2.5">
          <h4 className="text-xs font-bold uppercase tracking-wider text-slate-600">
            Mengapa Rencana Belum Cocok?
          </h4>
          {failures.length === 0 ? (
            <p className="text-xs text-slate-600">
              Tidak ada bentrok aturan, namun beberapa destinasi belum memiliki data jadwal/tarif lengkap untuk tanggal tersebut.
            </p>
          ) : (
            <ul className="space-y-2">
              {failures.slice(0, 5).map((f, i) => (
                <li
                  key={`${f.rule_id}-${i}`}
                  className="rounded-xl border border-slate-200 bg-slate-50 px-3.5 py-2.5 text-xs flex items-start justify-between gap-2"
                >
                  <span className="text-slate-800">{f.message}</span>
                  <span className="font-semibold text-slate-500 tabular-nums shrink-0">
                    {f.candidate_count} opsi
                  </span>
                </li>
              ))}
            </ul>
          )}

          {missingUncertain.length > 0 && (
            <p className="text-xs text-[#92400E] bg-[#FFFBEB] border border-amber-200 rounded-xl p-3">
              Ada {missingUncertain.length} detail data (seperti jadwal sesi khusus) yang masih perlu konfirmasi pada sebagian tempat.
            </p>
          )}
        </div>

        <div className="space-y-2.5">
          <h4 className="text-xs font-bold uppercase tracking-wider text-[#0F766E] flex items-center gap-1.5">
            <Wrench className="w-3.5 h-3.5" aria-hidden="true" />
            <span>Saran Penyesuaian (Klik untuk Coba)</span>
          </h4>
          {suggestions.length === 0 ? (
            <p className="text-xs text-slate-600">
              Coba longgarkan batas jam pulang, tambahkan anggaran, atau ubah hari kunjungan di formulir atas.
            </p>
          ) : (
            <div className="space-y-2.5">
              {suggestions.slice(0, 4).map((sug, i) => {
                const actionBtn = buildActionForSuggestion(sug)
                return (
                  <div
                    key={`${sug.action}-${i}`}
                    className="rounded-xl border border-teal-200 bg-teal-50/50 p-3.5 space-y-2"
                  >
                    <p className="text-xs text-slate-800 leading-relaxed">
                      {sug.message || 'Coba sesuaikan jadwal, anggaran, atau pilihan destinasi Anda.'}
                    </p>
                    {actionBtn && (
                      <button
                        type="button"
                        disabled={loading}
                        onClick={actionBtn.apply}
                        className="min-h-[40px] inline-flex items-center gap-1.5 px-3.5 py-2 rounded-xl bg-[#0F766E] text-white text-xs font-semibold hover:bg-[#115E59] disabled:opacity-60 transition-colors cursor-pointer"
                      >
                        {loading ? (
                          <RefreshCw className="w-3.5 h-3.5 animate-spin" />
                        ) : (
                          <ArrowRight className="w-3.5 h-3.5" />
                        )}
                        <span>{actionBtn.label}</span>
                      </button>
                    )}
                  </div>
                )
              })}
            </div>
          )}
        </div>
      </div>
    </section>
  )
}
