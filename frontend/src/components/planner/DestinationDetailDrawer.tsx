import {
  AlertTriangle,
  BookOpen,
  Calendar,
  Check,
  Clock,
  CreditCard,
  MapPin,
  Plus,
  Ticket,
  X,
} from 'lucide-react'
import { useEffect, useState } from 'react'
import { useKnowledge } from '../../context/KnowledgeContext'
import { fetchDestinationDetail } from '../../lib/api'
import { formatMinutes, formatRupiah } from '../../lib/format'
import { getCategoryLabel, getPaymentLabel, getVisitorCategoryLabel } from '../../lib/rulesMeta'
import type { DestinationDetailResponse, ScheduleRecord } from '../../types/kb'
import { FacilityBadge } from '../knowledge/FacilityBadge'
import { PermanentlyClosedBadge, SettingBadge } from '../layout/StatusPill'

interface DestinationDetailDrawerProps {
  destId: string | null
  onClose: () => void
  onAddToPlan?: (destId: string) => void
  isInPlan?: boolean
  showTechnicalIds?: boolean
}

function groupSchedules(schedules: ScheduleRecord[]) {
  const dated: Record<string, ScheduleRecord[]> = {}
  const weekly: Record<string, ScheduleRecord[]> = {}
  for (const s of schedules ?? []) {
    if (s.date) {
      dated[s.date] = dated[s.date] || []
      dated[s.date].push(s)
    } else {
      const key = s.day_of_week ? s.day_of_week : 'Setiap Hari'
      weekly[key] = weekly[key] || []
      weekly[key].push(s)
    }
  }
  return { dated, weekly }
}

export function DestinationDetailDrawer({
  destId,
  onClose,
  onAddToPlan,
  isInPlan = false,
  showTechnicalIds = false,
}: DestinationDetailDrawerProps) {
  const [detail, setDetail] = useState<DestinationDetailResponse | null>(null)
  const [loading, setLoading] = useState(false)
  const [error, setError] = useState<string | null>(null)
  const { openSourcesModal } = useKnowledge()

  useEffect(() => {
    if (!destId) {
      setDetail(null)
      return
    }
    let cancelled = false
    setLoading(true)
    setError(null)
    fetchDestinationDetail(destId)
      .then((res) => {
        if (!cancelled) setDetail(res)
      })
      .catch((err: unknown) => {
        if (!cancelled) setError(err instanceof Error ? err.message : 'Gagal memuat detail destinasi.')
      })
      .finally(() => {
        if (!cancelled) setLoading(false)
      })
    return () => {
      cancelled = true
    }
  }, [destId])

  useEffect(() => {
    if (!destId) return
    const onKey = (e: KeyboardEvent) => {
      if (e.key === 'Escape') onClose()
    }
    window.addEventListener('keydown', onKey)
    return () => window.removeEventListener('keydown', onKey)
  }, [destId, onClose])

  if (!destId) return null

  const grouped = detail ? groupSchedules(detail.schedules ?? []) : { dated: {}, weekly: {} }
  const tariffs = detail?.tariffs ?? []
  const facilities = detail?.destination?.facilities ?? {}
  const paymentMethods = detail?.destination?.payment_methods ?? []
  const categories = detail?.destination?.categories ?? []
  const sourcesMap = detail?.sources ?? {}

  // Summarize tariffs cleanly for consumers (deduplicate identical visitor_category + amount_rp)
  const uniqueTariffs = showTechnicalIds
    ? tariffs
    : tariffs.filter((t, idx, arr) => {
        const key = `${t.visitor_category}::${t.amount_rp}::${t.day_of_week || 'all'}`
        return (
          arr.findIndex(
            (x) => `${x.visitor_category}::${x.amount_rp}::${x.day_of_week || 'all'}` === key,
          ) === idx
        )
      })

  return (
    <div
      className="fixed inset-0 z-50 flex justify-end bg-slate-900/45 backdrop-blur-[2px]"
      role="dialog"
      aria-modal="true"
      onClick={onClose}
    >
      <aside
        className="w-full max-w-xl bg-white h-full flex flex-col shadow-floating border-l border-slate-200 overflow-hidden"
        onClick={(e) => e.stopPropagation()}
      >
        {/* Header */}
        <div className="px-6 py-4 border-b border-slate-200 bg-slate-50 flex items-start justify-between gap-3">
          <div className="min-w-0">
            <div className="flex flex-wrap items-center gap-2 mb-1">
              {showTechnicalIds && (
                <span className="font-mono text-xs font-bold text-[#0F766E] bg-teal-50 border border-teal-200 px-2 py-0.5 rounded-md">
                  {destId}
                </span>
              )}
              {detail?.destination.permanently_closed && <PermanentlyClosedBadge />}
              {detail && <SettingBadge setting={detail.destination.setting} />}
            </div>
            <h2 className="text-lg font-bold text-ink leading-snug">
              {detail?.destination.name ?? 'Memuat informasi destinasi…'}
            </h2>
          </div>
          <button
            type="button"
            onClick={onClose}
            aria-label="Tutup detail destinasi"
            className="min-h-[40px] min-w-[40px] inline-flex items-center justify-center rounded-xl text-slate-500 hover:bg-slate-200/70 hover:text-slate-900 cursor-pointer"
          >
            <X className="w-5 h-5" />
          </button>
        </div>

        {/* Body */}
        <div className="flex-1 overflow-y-auto p-6 space-y-6">
          {loading && (
            <div className="space-y-3 animate-pulse">
              <div className="h-4 bg-slate-200 rounded w-3/4" />
              <div className="h-20 bg-slate-100 rounded-xl" />
              <div className="h-32 bg-slate-100 rounded-xl" />
            </div>
          )}

          {error && (
            <div className="rounded-xl border border-red-200 bg-[#FEF2F2] p-4 text-sm text-[#B91C1C]">
              {error}
            </div>
          )}

          {detail && !loading && (
            <>
              {/* Address & Categories */}
              <section className="space-y-3">
                <div className="flex items-start gap-2 text-sm text-slate-700">
                  <MapPin className="w-4 h-4 text-[#0F766E] mt-0.5 shrink-0" />
                  <div>
                    <p>{detail.destination.address || 'Alamat belum tersedia.'}</p>
                    {showTechnicalIds && detail.location && (
                      <p className="text-xs font-mono text-slate-500 mt-1">
                        {detail.location.id}: {detail.location.latitude}, {detail.location.longitude}
                      </p>
                    )}
                  </div>
                </div>

                <div className="flex flex-wrap gap-1.5">
                  {categories.map((cat) => (
                    <span
                      key={cat}
                      className="px-2.5 py-1 rounded-full bg-slate-100 text-slate-700 text-xs font-medium"
                    >
                      {getCategoryLabel(cat)}
                    </span>
                  ))}
                  {detail.destination.default_duration_min !== null && (
                    <span className="inline-flex items-center gap-1 px-2.5 py-1 rounded-full bg-teal-50 text-[#0F766E] border border-teal-200 text-xs font-semibold tabular-nums">
                      <Clock className="w-3.5 h-3.5" />
                      Perkiraan kunjungan: {detail.destination.default_duration_min} menit
                    </span>
                  )}
                </div>
              </section>

              {/* Tri-State Facilities */}
              <section className="space-y-2.5">
                <h3 className="text-xs font-bold uppercase tracking-wider text-slate-500">
                  Ketersediaan Fasilitas
                </h3>
                <div className="flex flex-wrap gap-2">
                  {Object.entries(facilities).map(([key, val]) => (
                    <FacilityBadge key={key} facilityKey={key} state={val} />
                  ))}
                </div>
              </section>

              {/* Payment Methods */}
              <section className="space-y-2">
                <h3 className="text-xs font-bold uppercase tracking-wider text-slate-500 flex items-center gap-1.5">
                  <CreditCard className="w-3.5 h-3.5 text-[#0F766E]" />
                  <span>Metode Pembayaran</span>
                </h3>
                <div className="flex flex-wrap items-center gap-2">
                  {paymentMethods.length > 0 ? (
                    paymentMethods.map((pm) => (
                      <span
                        key={pm}
                        className="px-2.5 py-1 rounded-lg bg-slate-100 text-slate-800 text-xs font-semibold"
                      >
                        {getPaymentLabel(pm)}
                      </span>
                    ))
                  ) : (
                    <span className="text-xs text-slate-500">Belum ada info metode pembayaran.</span>
                  )}
                </div>
              </section>

              {/* Tariffs & Registration Notes */}
              <section className="space-y-2.5">
                <h3 className="text-xs font-bold uppercase tracking-wider text-slate-500 flex items-center gap-1.5">
                  <Ticket className="w-3.5 h-3.5 text-[#0F766E]" />
                  <span>Informasi Harga Tiket</span>
                </h3>
                <div className="space-y-2">
                  {uniqueTariffs.map((t) => {
                    const regNotes = t.registration_notes ?? []
                    const srcIds = t.source_ids ?? []
                    return (
                      <div
                        key={t.id}
                        className="rounded-xl border border-slate-200 p-3 text-xs space-y-1.5"
                      >
                        <div className="flex items-center justify-between gap-2">
                          <span className="font-semibold text-ink">
                            {getVisitorCategoryLabel(t.visitor_category)}
                            {t.day_of_week ? ` (${t.day_of_week})` : ''}
                          </span>
                          <span className="font-bold text-sm text-[#0F766E] tabular-nums">
                            {formatRupiah(t.amount_rp, { zeroAsFree: true })}
                          </span>
                        </div>
                        {regNotes.length > 0 && (
                          <div className="rounded-lg bg-[#FFFBEB] border border-amber-200 p-2 text-[11px] text-amber-950 flex items-start gap-1.5">
                            <AlertTriangle className="w-3.5 h-3.5 text-[#D97706] shrink-0 mt-0.5" />
                            <span>{regNotes.join(' ')}</span>
                          </div>
                        )}
                        {srcIds.length > 0 && (
                          <div className="flex justify-end">
                            <button
                              type="button"
                              onClick={() =>
                                openSourcesModal(
                                  `Sumber Harga — ${detail.destination.name}`,
                                  srcIds,
                                )
                              }
                              className="text-[11px] text-[#0F766E] font-semibold hover:underline cursor-pointer"
                            >
                              Lihat sumber harga ({srcIds.length})
                            </button>
                          </div>
                        )}
                      </div>
                    )
                  })}
                </div>
              </section>

              {/* Clean Opening Hours & Visit Slots */}
              <section className="space-y-2.5">
                <h3 className="text-xs font-bold uppercase tracking-wider text-slate-500 flex items-center gap-1.5">
                  <Calendar className="w-3.5 h-3.5 text-[#0F766E]" />
                  <span>Jam Buka &amp; Pilihan Sesi Kunjungan</span>
                </h3>

                {detail.destination.permanently_closed ? (
                  <div className="rounded-xl border border-slate-300 bg-slate-100 p-3.5 text-xs text-slate-700">
                    Destinasi ini terkonfirmasi <strong>tutup permanen</strong>, sehingga tidak memiliki jadwal kunjungan aktif.
                  </div>
                ) : (
                  <div className="space-y-2">
                    {Object.entries(grouped.weekly).map(([day, rows]) => {
                      const isClosed = rows.every((r) => r.status === 'closed')
                      const slots = rows.flatMap((r) =>
                        (r.windows ?? []).map(
                          (w) => `${formatMinutes(w.open_min)}–${formatMinutes(w.close_min)}`,
                        ),
                      )
                      return (
                        <div
                          key={day}
                          className="rounded-xl border border-slate-200 p-3 text-xs flex flex-col gap-1.5"
                        >
                          <div className="flex items-center justify-between">
                            <strong className="capitalize text-ink">{day}</strong>
                            {isClosed ? (
                              <span className="text-[#B91C1C] font-semibold">Tutup</span>
                            ) : (
                              <span className="text-[#047857] font-semibold">
                                {slots.length} sesi tersedia
                              </span>
                            )}
                          </div>
                          {slots.length > 0 && (
                            <div className="flex flex-wrap gap-1.5 tabular-nums">
                              {slots.slice(0, 12).map((sl, i) => (
                                <span
                                  key={`${sl}-${i}`}
                                  className="px-2 py-0.5 rounded-md bg-teal-50 text-[#0F766E] border border-teal-200 text-[11px] font-medium"
                                >
                                  {sl}
                                </span>
                              ))}
                              {slots.length > 12 && (
                                <span className="text-[11px] text-slate-500 self-center">
                                  +{slots.length - 12} sesi lain
                                </span>
                              )}
                            </div>
                          )}
                        </div>
                      )
                    })}

                    {Object.keys(grouped.dated).length > 0 && (
                      <div className="pt-1 space-y-1.5">
                        <div className="text-[11px] font-semibold text-slate-500">
                          Jadwal Tanggal Khusus Portal Resmi:
                        </div>
                        <div className="grid grid-cols-1 sm:grid-cols-2 gap-2">
                          {Object.entries(grouped.dated)
                            .sort(([a], [b]) => a.localeCompare(b))
                            .map(([dt, rows]) => {
                              const st = rows[0]?.status
                              return (
                                <div
                                  key={dt}
                                  className="rounded-lg border border-slate-200 p-2.5 text-xs flex items-center justify-between tabular-nums"
                                >
                                  <span className="font-medium text-ink">{dt}</span>
                                  <span
                                    className={
                                      st === 'open'
                                        ? 'text-[#047857] font-semibold'
                                        : st === 'closed'
                                          ? 'text-[#B91C1C] font-semibold'
                                          : 'text-[#B45309] font-semibold'
                                    }
                                  >
                                    {st === 'open' ? 'Buka' : st === 'closed' ? 'Tutup' : 'Perlu Konfirmasi'}
                                  </span>
                                </div>
                              )
                            })}
                        </div>
                      </div>
                    )}
                  </div>
                )}
              </section>
            </>
          )}
        </div>

        {/* Footer Actions */}
        {detail && (
          <div className="px-6 py-3.5 border-t border-slate-200 bg-slate-50 flex flex-wrap items-center justify-between gap-2">
            <div className="flex items-center gap-2">
              {onAddToPlan && !detail.destination.permanently_closed && (
                <button
                  type="button"
                  onClick={() => onAddToPlan(detail.destination.id)}
                  className={`min-h-[42px] inline-flex items-center gap-1.5 px-4 py-2 rounded-xl text-xs font-bold transition-colors cursor-pointer ${
                    isInPlan
                      ? 'bg-emerald-50 text-[#047857] border border-emerald-300'
                      : 'bg-[#0F766E] text-white hover:bg-[#115E59]'
                  }`}
                >
                  {isInPlan ? <Check className="w-4 h-4" /> : <Plus className="w-4 h-4" />}
                  <span>{isInPlan ? 'Sudah di Rencana Liburan' : 'Tambahkan ke Rencana'}</span>
                </button>
              )}
              <button
                type="button"
                onClick={() =>
                  openSourcesModal(
                    `Sumber Informasi — ${detail.destination.name}`,
                    Object.keys(sourcesMap),
                  )
                }
                className="min-h-[42px] inline-flex items-center gap-1.5 px-3.5 py-2 rounded-xl border border-slate-300 bg-white text-slate-700 hover:border-[#0F766E] hover:text-[#0F766E] text-xs font-semibold cursor-pointer"
              >
                <BookOpen className="w-4 h-4" />
                <span>Sumber ({Object.keys(sourcesMap).length})</span>
              </button>
            </div>
            <button
              type="button"
              onClick={onClose}
              className="min-h-[42px] px-4 py-2 rounded-xl border border-slate-300 bg-white text-slate-700 text-xs font-semibold hover:bg-slate-100 cursor-pointer"
            >
              Tutup
            </button>
          </div>
        )}
      </aside>
    </div>
  )
}
