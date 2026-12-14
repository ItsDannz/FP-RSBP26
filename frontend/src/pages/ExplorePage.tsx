import {
  Check,
  Clock,
  Compass,
  Grid,
  Map as MapIcon,
  MapPin,
  Plus,
  Search,
  Ticket,
  Utensils,
} from 'lucide-react'
import { useEffect, useMemo, useState } from 'react'
import { FacilityBadge } from '../components/knowledge/FacilityBadge'
import {
  PermanentlyClosedBadge,
  SettingBadge,
} from '../components/layout/StatusPill'
import { SurabayaRouteMap } from '../components/map/SurabayaRouteMap'
import { useKnowledge } from '../context/KnowledgeContext'
import { postFilterDestinations } from '../lib/api'
import { formatTariffRange } from '../lib/format'
import { getCategoryLabel, getFacilityLabel } from '../lib/rulesMeta'
import type { RequestPayload } from '../types/request'
import type { FilterDestinationItem } from '../types/response'

interface ExplorePageProps {
  request: RequestPayload
  mustIncludeIds: string[]
  onToggleWishDestination: (destId: string) => void
  onInspectDestination: (destId: string) => void
}

const CATEGORY_ACCENT: Record<string, string> = {
  budaya: 'from-teal-600 to-teal-800',
  edukasi: 'from-sky-600 to-teal-700',
  alam: 'from-emerald-600 to-teal-700',
  rekreasi: 'from-cyan-600 to-teal-700',
  keluarga: 'from-teal-500 to-emerald-700',
  kuliner: 'from-amber-600 to-orange-700',
  olahraga: 'from-slate-600 to-teal-700',
}

export function ExplorePage({
  request,
  mustIncludeIds,
  onToggleWishDestination,
  onInspectDestination,
}: ExplorePageProps) {
  const { metadata } = useKnowledge()
  const scheduleWindow = metadata?.metadata?.schedule_window
  const clampDate = (value: string) => {
    if (scheduleWindow?.from && scheduleWindow?.to &&
        (value < scheduleWindow.from || value > scheduleWindow.to)) {
      return scheduleWindow.from
    }
    return value
  }
  const [searchQuery, setSearchQuery] = useState('')
  const [activeCategory, setActiveCategory] = useState<string>('all')
  const [settingFilter, setSettingFilter] = useState<'all' | 'indoor' | 'outdoor' | 'mixed'>('all')
  const [facilityFilter, setFacilityFilter] = useState<string>('all')
  const [freeOnly, setFreeOnly] = useState(false)
  const [hideClosed, setHideClosed] = useState(true)
  const [checkDate, setCheckDate] = useState<string>(() => clampDate(request.date))
  const [viewMode, setViewMode] = useState<'grid' | 'map'>('grid')
  const [openStatusByDest, setOpenStatusByDest] = useState<Record<string, FilterDestinationItem>>({})

  useEffect(() => {
    if (!metadata) return
    setCheckDate((prev) => clampDate(prev))
  }, [metadata])

  // Quietly verify real open/closed status for the selected date via SWI-Prolog (schedule mode)
  useEffect(() => {
    if (!metadata) return
    let cancelled = false
    const lightReq: RequestPayload = {
      ...request,
      date: checkDate,
      required_facilities: [],
      required_categories: [],
      budget_total_tickets_rp: 10000000,
      max_ticket_per_person_rp: null,
      max_total_per_person_rp: null,
      weather: 'cerah',
      avoid_outdoor_when_raining: false,
    }
    postFilterDestinations(lightReq, [], 'schedule')
      .then((res) => {
        if (cancelled) return
        const map: Record<string, FilterDestinationItem> = {}
        for (const row of [...res.matched, ...res.conditional, ...res.uncertain, ...res.infeasible]) {
          map[row.destination_id] = row
        }
        setOpenStatusByDest(map)
      })
      .catch(() => {})
    return () => {
      cancelled = true
    }
  }, [checkDate, metadata])

  const filteredDestinations = useMemo(() => {
    if (!metadata) return []
    const q = searchQuery.trim().toLowerCase()
    return metadata.destinations
      .filter((d) => {
        if (hideClosed && d.permanently_closed) return false
        if (activeCategory !== 'all' && !d.categories.includes(activeCategory)) return false
        if (settingFilter !== 'all' && d.setting !== settingFilter) return false
        if (facilityFilter !== 'all' && d.facilities[facilityFilter] !== true) return false
        if (freeOnly && d.tariff_summary.min_rp !== 0) return false
        if (
          q &&
          !d.name.toLowerCase().includes(q) &&
          !(d.address || '').toLowerCase().includes(q)
        ) {
          return false
        }
        return true
      })
      .sort((a, b) => {
        if (a.permanently_closed !== b.permanently_closed) {
          return a.permanently_closed ? 1 : -1
        }
        return a.name.localeCompare(b.name, 'id')
      })
  }, [metadata, hideClosed, activeCategory, settingFilter, facilityFilter, freeOnly, searchQuery])

  const mapPins = useMemo(
    () =>
      filteredDestinations.map((d) => ({
        destinationId: d.id,
        status: d.permanently_closed
          ? ('closed' as const)
          : openStatusByDest[d.id]?.status,
      })),
    [filteredDestinations, openStatusByDest],
  )

  if (!metadata) return null

  return (
    <div className="space-y-5">
      {/* Clean Simple Explorer Header (Fixes Screenshot 151211!) */}
      <section className="rounded-3xl border border-slate-200 bg-white p-5 sm:p-6 shadow-card space-y-4">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <div>
            <h1 className="text-xl sm:text-2xl font-extrabold text-ink">
              Jelajah Wisata Surabaya
            </h1>
            <p className="text-xs sm:text-sm text-slate-600 mt-0.5">
              Temukan tempat wisata, taman kota, museum, dan kuliner khas Surabaya. Klik kartu untuk melihat info lengkap atau tambahkan ke rencana liburan Anda.
            </p>
          </div>

          {/* Simple Grid vs Map Switch */}
          <div className="inline-flex rounded-xl border border-slate-200 bg-slate-100 p-1 text-xs font-bold">
            <button
              type="button"
              onClick={() => setViewMode('grid')}
              className={`min-h-[36px] inline-flex items-center gap-1.5 px-3.5 py-1.5 rounded-lg transition-colors cursor-pointer ${
                viewMode === 'grid' ? 'bg-[#0F766E] text-white shadow-sm' : 'text-slate-700'
              }`}
            >
              <Grid className="w-3.5 h-3.5" />
              Daftar ({filteredDestinations.length})
            </button>
            <button
              type="button"
              onClick={() => setViewMode('map')}
              className={`min-h-[36px] inline-flex items-center gap-1.5 px-3.5 py-1.5 rounded-lg transition-colors cursor-pointer ${
                viewMode === 'map' ? 'bg-[#0F766E] text-white shadow-sm' : 'text-slate-700'
              }`}
            >
              <MapIcon className="w-3.5 h-3.5" />
              Peta
            </button>
          </div>
        </div>

        {/* Search + Quick Filters */}
        <div className="grid grid-cols-1 md:grid-cols-12 gap-3">
          <div className="md:col-span-5 relative">
            <Search className="w-4 h-4 text-slate-400 absolute left-3.5 top-1/2 -translate-y-1/2" />
            <input
              type="text"
              value={searchQuery}
              onChange={(e) => setSearchQuery(e.target.value)}
              placeholder="Cari nama tempat wisata atau jalan di Surabaya…"
              aria-label="Cari tempat wisata"
              className="w-full min-h-[44px] rounded-xl border border-slate-300 pl-10 pr-3 text-sm text-ink"
            />
          </div>

          <div className="md:col-span-2">
            <input
              type="date"
              aria-label="Cek jadwal buka pada tanggal"
              value={checkDate}
              min={scheduleWindow?.from}
              max={scheduleWindow?.to}
              title={scheduleWindow?.from && scheduleWindow?.to
                ? `Jadwal tersedia ${scheduleWindow.from} sampai ${scheduleWindow.to}`
                : undefined}
              onChange={(e) => setCheckDate(e.target.value)}
              className="w-full min-h-[44px] rounded-xl border border-slate-300 px-3 text-xs font-medium text-ink bg-white"
            />
          </div>

          <div className="md:col-span-2">
            <select
              aria-label="Filter area indoor/outdoor"
              value={settingFilter}
              onChange={(e) => setSettingFilter(e.target.value as typeof settingFilter)}
              className="w-full min-h-[44px] rounded-xl border border-slate-300 px-3 text-xs font-medium text-ink bg-white"
            >
              <option value="all">Semua Area</option>
              <option value="indoor">Indoor</option>
              <option value="outdoor">Outdoor</option>
              <option value="mixed">Campuran</option>
            </select>
          </div>

          <div className="md:col-span-3">
            <select
              aria-label="Filter fasilitas tersedia"
              value={facilityFilter}
              onChange={(e) => setFacilityFilter(e.target.value)}
              className="w-full min-h-[44px] rounded-xl border border-slate-300 px-3 text-xs font-medium text-ink bg-white"
            >
              <option value="all">Semua Fasilitas</option>
              {metadata.taxonomies.primary_facilities.map((fk) => (
                <option key={fk} value={fk}>
                  Tersedia {getFacilityLabel(fk)}
                </option>
              ))}
            </select>
          </div>
        </div>

        {/* Category Pills + Clean Toggles */}
        <div className="flex flex-wrap items-center justify-between gap-3 pt-1">
          <div className="flex flex-wrap gap-1.5">
            <button
              type="button"
              onClick={() => setActiveCategory('all')}
              className={`px-3.5 py-1.5 rounded-full text-xs font-bold border transition-colors cursor-pointer ${
                activeCategory === 'all'
                  ? 'bg-[#0F766E] text-white border-[#0F766E]'
                  : 'bg-white text-slate-700 border-slate-300 hover:border-[#0F766E]'
              }`}
            >
              Semua Wisata
            </button>
            {metadata.taxonomies.categories.map((cat) => (
              <button
                key={cat}
                type="button"
                onClick={() => setActiveCategory(cat)}
                className={`px-3.5 py-1.5 rounded-full text-xs font-bold border transition-colors cursor-pointer ${
                  activeCategory === cat
                    ? 'bg-[#0F766E] text-white border-[#0F766E]'
                    : 'bg-white text-slate-700 border-slate-300 hover:border-[#0F766E]'
                }`}
              >
                {getCategoryLabel(cat)}
              </button>
            ))}
          </div>

          <div className="flex flex-wrap items-center gap-4 text-xs text-slate-700">
            <label className="inline-flex items-center gap-1.5 cursor-pointer">
              <input
                type="checkbox"
                checked={freeOnly}
                onChange={(e) => setFreeOnly(e.target.checked)}
                className="rounded border-slate-300 accent-[#0F766E] w-4 h-4"
              />
              <span>Tiket gratis saja</span>
            </label>
            <label className="inline-flex items-center gap-1.5 cursor-pointer">
              <input
                type="checkbox"
                checked={hideClosed}
                onChange={(e) => setHideClosed(e.target.checked)}
                className="rounded border-slate-300 accent-[#0F766E] w-4 h-4"
              />
              <span>Sembunyikan tutup permanen</span>
            </label>
          </div>
        </div>
      </section>

      {/* Map View Mode */}
      {viewMode === 'map' && (
        <SurabayaRouteMap
          catalogPins={mapPins}
          onSelectDestination={onInspectDestination}
          heightClass="h-[520px]"
        />
      )}

      {/* Clean Visual Destination Grid (besdestination.jpg inspired) */}
      {viewMode === 'grid' && (
        <>
          {filteredDestinations.length === 0 ? (
            <div className="rounded-2xl border border-slate-200 bg-white p-10 text-center space-y-2 shadow-card">
              <Compass className="w-8 h-8 text-slate-400 mx-auto" />
              <h2 className="text-sm font-bold text-ink">Tidak ada tempat yang cocok</h2>
              <p className="text-xs text-slate-600">
                Coba ubah kata kunci pencarian atau pilih kategori lain.
              </p>
            </div>
          ) : (
            <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5">
              {filteredDestinations.map((dest) => {
                const isCulinary = dest.categories.includes('kuliner') && dest.tariff_summary.min_rp === 0
                const primaryCat = dest.categories[0] || 'budaya'
                const accent = CATEGORY_ACCENT[primaryCat] ?? 'from-teal-600 to-teal-800'
                const inPlan = mustIncludeIds.includes(dest.id)
                const openInfo = openStatusByDest[dest.id]
                const isClosedOnDate =
                  !dest.permanently_closed &&
                  openInfo?.violations?.some((v) => v.reason_code === 'destination_closed')

                return (
                  <article
                    key={dest.id}
                    onClick={() => onInspectDestination(dest.id)}
                    className={`rounded-2xl border bg-white overflow-hidden shadow-card hover:shadow-floating hover:border-[#0F766E] transition-all flex flex-col justify-between cursor-pointer ${
                      dest.permanently_closed ? 'border-slate-300 opacity-85' : 'border-slate-200'
                    }`}
                  >
                    <div>
                      {/* Clean Visual Category Header Strip */}
                      <div
                        className={`h-24 bg-gradient-to-br ${
                          dest.permanently_closed ? 'from-slate-600 to-slate-800' : accent
                        } p-4 flex flex-col justify-between relative`}
                      >
                        <div className="flex items-center justify-between gap-2">
                          {dest.permanently_closed ? (
                            <PermanentlyClosedBadge />
                          ) : isClosedOnDate ? (
                            <span className="px-2.5 py-0.5 rounded-full bg-red-600 text-white text-[11px] font-bold">
                              Tutup di tanggal ini
                            </span>
                          ) : (
                            <span className="px-2.5 py-0.5 rounded-full bg-white/95 text-[#047857] text-[11px] font-bold">
                              Buka
                            </span>
                          )}
                          <SettingBadge setting={dest.setting} />
                        </div>

                        <div className="flex items-center justify-between text-white">
                          <span className="text-[11px] font-semibold text-white/90">
                            {dest.categories.slice(0, 2).map(getCategoryLabel).join(' • ')}
                          </span>
                          {isCulinary ? (
                            <Utensils className="w-4 h-4 text-white/80" aria-hidden="true" />
                          ) : (
                            <Ticket className="w-4 h-4 text-white/80" aria-hidden="true" />
                          )}
                        </div>
                      </div>

                      {/* Card Body */}
                      <div className="p-4 space-y-3">
                        <div>
                          <h2 className="text-base font-bold text-ink leading-snug line-clamp-2">
                            {dest.name}
                          </h2>
                          {dest.address && (
                            <p className="mt-1 text-xs text-slate-600 line-clamp-2 flex items-start gap-1">
                              <MapPin className="w-3.5 h-3.5 text-slate-400 mt-0.5 shrink-0" />
                              <span>{dest.address}</span>
                            </p>
                          )}
                        </div>

                        {/* Tri-State Facilities Mini Pills */}
                        <div className="flex flex-wrap gap-1.5">
                          {(['ramah_anak', 'tempat_ibadah', 'akses_kursi_roda'] as const).map((fk) => (
                            <FacilityBadge
                              key={fk}
                              facilityKey={fk}
                              state={dest.facilities[fk]}
                              compact
                            />
                          ))}
                        </div>

                        {isCulinary && (
                          <p className="text-[11px] text-[#92400E] bg-[#FFFBEB] border border-amber-200 rounded-lg px-2.5 py-1.5">
                            Masuk gratis; biaya makan/minum dibayar terpisah.
                          </p>
                        )}
                      </div>
                    </div>

                    {/* Card Footer */}
                    <div className="px-4 py-3 border-t border-slate-100 bg-slate-50/70 flex items-center justify-between gap-2">
                      <div>
                        <div className="text-sm font-extrabold text-[#0F766E] tabular-nums">
                          {formatTariffRange(
                            dest.tariff_summary.min_rp,
                            dest.tariff_summary.max_rp,
                            dest.tariff_summary.has_null_tariff,
                          )}
                        </div>
                        {dest.default_duration_min !== null && (
                          <div className="text-[11px] text-slate-500 inline-flex items-center gap-1 tabular-nums">
                            <Clock className="w-3 h-3" />
                            <span>±{dest.default_duration_min} menit</span>
                          </div>
                        )}
                      </div>

                      {!dest.permanently_closed && (
                        <button
                          type="button"
                          onClick={(e) => {
                            e.stopPropagation()
                            onToggleWishDestination(dest.id)
                          }}
                          className={`min-h-[38px] inline-flex items-center gap-1 px-3 py-1.5 rounded-xl text-xs font-bold transition-colors cursor-pointer shrink-0 ${
                            inPlan
                              ? 'bg-emerald-50 text-[#047857] border border-emerald-300'
                              : 'bg-[#0F766E] text-white hover:bg-[#115E59]'
                          }`}
                        >
                          {inPlan ? <Check className="w-3.5 h-3.5" /> : <Plus className="w-3.5 h-3.5" />}
                          <span>{inPlan ? 'Dipilih' : 'Tambah ke Rencana'}</span>
                        </button>
                      )}
                    </div>
                  </article>
                )
              })}
            </div>
          )}
        </>
      )}
    </div>
  )
}
