import {
  Building2,
  Check,
  ChevronDown,
  Link2,
  LocateFixed,
  MapPin,
  Navigation,
  Search,
  Unlink2,
  X,
} from 'lucide-react'
import { useEffect, useMemo, useRef, useState } from 'react'
import { useKnowledge } from '../../context/KnowledgeContext'
import type { LocationRecord } from '../../types/kb'

interface LocationHubPickerProps {
  startLocationId: string
  endLocationId: string
  onChangeStart: (locId: string) => void
  onChangeEnd: (locId: string) => void
  onChangeBoth: (startId: string, endId: string) => void
}

function haversineKm(lat1: number, lon1: number, lat2: number, lon2: number): number {
  const R = 6371
  const toRad = (deg: number) => (deg * Math.PI) / 180
  const dLat = toRad(lat2 - lat1)
  const dLon = toRad(lon2 - lon1)
  const a =
    Math.sin(dLat / 2) ** 2 +
    Math.cos(toRad(lat1)) * Math.cos(toRad(lat2)) * Math.sin(dLon / 2) ** 2
  return 2 * R * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a))
}

export function LocationHubPicker({
  startLocationId,
  endLocationId,
  onChangeStart,
  onChangeEnd,
  onChangeBoth,
}: LocationHubPickerProps) {
  const { hubLocations, locationsById } = useKnowledge()
  const [sameReturn, setSameReturn] = useState(startLocationId === endLocationId)
  const [openBox, setOpenBox] = useState<'start' | 'end' | null>(null)
  const [query, setQuery] = useState('')
  const [geoState, setGeoState] = useState<'idle' | 'requesting' | 'granted' | 'denied' | 'unsupported'>('idle')
  const [userCoords, setUserCoords] = useState<{ lat: number; lng: number } | null>(null)
  const wrapperRef = useRef<HTMLDivElement | null>(null)

  // Keep sameReturn synchronized when external preset updates start/end differently
  useEffect(() => {
    if (startLocationId !== endLocationId && sameReturn) {
      setSameReturn(false)
    }
  }, [startLocationId, endLocationId, sameReturn])

  // Check existing browser permission state silently if supported
  useEffect(() => {
    if (typeof navigator === 'undefined' || !('geolocation' in navigator)) {
      setGeoState('unsupported')
      return
    }
    if ('permissions' in navigator && navigator.permissions?.query) {
      navigator.permissions
        .query({ name: 'geolocation' as PermissionName })
        .then((status) => {
          if (status.state === 'granted') {
            navigator.geolocation.getCurrentPosition(
              (pos) => {
                setUserCoords({ lat: pos.coords.latitude, lng: pos.coords.longitude })
                setGeoState('granted')
              },
              () => {},
              { timeout: 8000 },
            )
          }
        })
        .catch(() => {})
    }
  }, [])

  // Close dropdown on outside click
  useEffect(() => {
    if (!openBox) return
    const onMouseDown = (e: MouseEvent) => {
      if (wrapperRef.current && !wrapperRef.current.contains(e.target as Node)) {
        setOpenBox(null)
        setQuery('')
      }
    }
    document.addEventListener('mousedown', onMouseDown)
    return () => document.removeEventListener('mousedown', onMouseDown)
  }, [openBox])

  const requestUserLocation = () => {
    if (typeof navigator === 'undefined' || !('geolocation' in navigator)) {
      setGeoState('unsupported')
      return
    }
    setGeoState('requesting')
    navigator.geolocation.getCurrentPosition(
      (pos) => {
        const coords = { lat: pos.coords.latitude, lng: pos.coords.longitude }
        setUserCoords(coords)
        setGeoState('granted')
      },
      () => {
        setGeoState('denied')
      },
      { enableHighAccuracy: false, timeout: 10000, maximumAge: 120000 },
    )
  }

  const hubsWithDistance = useMemo(() => {
    return hubLocations.map((loc) => {
      let distKm: number | null = null
      if (userCoords && loc.latitude != null && loc.longitude != null) {
        distKm = haversineKm(userCoords.lat, userCoords.lng, loc.latitude, loc.longitude)
      }
      return { ...loc, distKm }
    })
  }, [hubLocations, userCoords])

  const nearestHubs = useMemo(() => {
    if (!userCoords) return []
    return [...hubsWithDistance]
      .filter((h) => h.distKm !== null)
      .sort((a, b) => (a.distKm ?? 999) - (b.distKm ?? 999))
      .slice(0, 3)
  }, [hubsWithDistance, userCoords])

  const filteredHubs = useMemo(() => {
    const q = query.trim().toLowerCase()
    const list = hubsWithDistance.filter((h) => {
      if (!q) return true
      return (
        h.name.toLowerCase().includes(q) ||
        (h.hub_category || '').toLowerCase().includes(q) ||
        (h.area || '').toLowerCase().includes(q)
      )
    })
    if (userCoords) {
      return [...list].sort((a, b) => (a.distKm ?? 999) - (b.distKm ?? 999))
    }
    return list
  }, [hubsWithDistance, query, userCoords])

  const startHub: LocationRecord | undefined = locationsById[startLocationId] ?? hubLocations[0]
  const endHub: LocationRecord | undefined = locationsById[endLocationId] ?? hubLocations[0]

  const handleToggleSame = () => {
    const nextSame = !sameReturn
    setSameReturn(nextSame)
    if (nextSame) {
      onChangeBoth(startLocationId, startLocationId)
      if (openBox === 'end') setOpenBox(null)
    } else {
      // Open end picker immediately so tourist can easily pick a different return point
      setOpenBox('end')
      setQuery('')
    }
  }

  const selectHub = (target: 'start' | 'end', locId: string) => {
    if (target === 'start') {
      if (sameReturn) {
        onChangeBoth(locId, locId)
      } else {
        onChangeStart(locId)
      }
    } else {
      onChangeEnd(locId)
    }
    setOpenBox(null)
    setQuery('')
  }

  return (
    <div ref={wrapperRef} className="space-y-2.5 min-w-0">
      {/* Start + Center Link Toggle + End Row (Zero horizontal overflow via minmax(0,1fr) + min-w-0!) */}
      <div className="relative grid grid-cols-1 sm:grid-cols-[minmax(0,1fr)_auto_minmax(0,1fr)] items-end gap-2 min-w-0">
        {/* START LOCATION BOX */}
        <div className="relative min-w-0">
          <label className="block text-xs font-bold text-slate-700 mb-1.5">
            Lokasi Berangkat
          </label>
          <button
            type="button"
            onClick={() => {
              setOpenBox(openBox === 'start' ? null : 'start')
              setQuery('')
            }}
            className={`w-full min-w-0 min-h-[48px] px-3 py-2 rounded-2xl border text-left flex items-center justify-between gap-2 bg-white transition-all cursor-pointer overflow-hidden ${
              openBox === 'start'
                ? 'border-[#0F766E] ring-2 ring-teal-500/20'
                : 'border-slate-300 hover:border-[#0F766E]'
            }`}
          >
            <div className="flex items-center gap-2 min-w-0 flex-1">
              <MapPin className="w-4 h-4 text-[#0F766E] shrink-0" aria-hidden="true" />
              <div className="min-w-0 flex-1">
                <div className="text-sm font-semibold text-ink truncate">
                  {startHub?.name ?? 'Pilih lokasi berangkat'}
                </div>
                {startHub?.area && (
                  <div className="text-[11px] text-slate-500 truncate">
                    {startHub.hub_category ? `${startHub.hub_category} • ` : ''}
                    {startHub.area}
                  </div>
                )}
              </div>
            </div>
            <ChevronDown className="w-4 h-4 text-slate-400 shrink-0" aria-hidden="true" />
          </button>
        </div>

        {/* CENTER SAME / DIFFERENT LINK BUTTON (Screenshot 174449) */}
        <div className="flex sm:flex-col items-center justify-center self-center sm:self-end sm:pb-0.5 gap-1 shrink-0">
          <button
            type="button"
            onClick={handleToggleSame}
            aria-pressed={sameReturn}
            title={
              sameReturn
                ? 'Lokasi pulang sama dengan lokasi berangkat — klik untuk memilih lokasi pulang berbeda'
                : 'Lokasi pulang berbeda — klik untuk menyamakan dengan lokasi berangkat'
            }
            className={`min-h-[42px] min-w-[42px] px-3 sm:px-0 sm:w-10 sm:h-10 rounded-full border-2 flex items-center justify-center gap-1.5 transition-all cursor-pointer shadow-sm ${
              sameReturn
                ? 'bg-[#0F766E] border-[#0F766E] text-white hover:bg-[#115E59]'
                : 'bg-white border-slate-300 text-slate-700 hover:border-[#0F766E] hover:text-[#0F766E]'
            }`}
          >
            {sameReturn ? (
              <Link2 className="w-4 h-4 shrink-0" aria-hidden="true" />
            ) : (
              <Unlink2 className="w-4 h-4 shrink-0" aria-hidden="true" />
            )}
            <span className="text-xs font-bold sm:hidden">
              {sameReturn ? 'Lokasi Pulang Sama' : 'Lokasi Pulang Berbeda'}
            </span>
          </button>
          <span className="hidden sm:block text-[10px] font-semibold text-slate-500 text-center leading-tight whitespace-nowrap">
            {sameReturn ? 'Pulang sama' : 'Pulang beda'}
          </span>
        </div>

        {/* END LOCATION BOX */}
        <div className="relative min-w-0">
          <label className="block text-xs font-bold text-slate-700 mb-1.5">
            Lokasi Pulang
          </label>
          <button
            type="button"
            onClick={() => {
              if (sameReturn) {
                setSameReturn(false)
              }
              setOpenBox(openBox === 'end' ? null : 'end')
              setQuery('')
            }}
            className={`w-full min-w-0 min-h-[48px] px-3 py-2 rounded-2xl border text-left flex items-center justify-between gap-2 transition-all cursor-pointer overflow-hidden ${
              sameReturn
                ? 'border-teal-200 bg-teal-50/40 hover:border-[#0F766E]'
                : openBox === 'end'
                  ? 'border-[#0F766E] ring-2 ring-teal-500/20 bg-white'
                  : 'border-slate-300 bg-white hover:border-[#0F766E]'
            }`}
          >
            <div className="flex items-center gap-2 min-w-0 flex-1">
              <MapPin
                className={`w-4 h-4 shrink-0 ${sameReturn ? 'text-teal-600' : 'text-slate-600'}`}
                aria-hidden="true"
              />
              <div className="min-w-0 flex-1">
                <div className="text-sm font-semibold text-ink truncate">
                  {endHub?.name ?? 'Pilih lokasi pulang'}
                </div>
                <div className="text-[11px] text-slate-500 truncate">
                  {sameReturn
                    ? 'Sama dengan berangkat (klik ubah)'
                    : `${endHub?.hub_category ? `${endHub.hub_category} • ` : ''}${endHub?.area || 'Surabaya'}`}
                </div>
              </div>
            </div>
            <ChevronDown className="w-4 h-4 text-slate-400 shrink-0" aria-hidden="true" />
          </button>
        </div>

        {/* FULL-WIDTH GEOLOCATION BANNER OR NEAREST HUB CHIPS (Never squished into col 1!) */}
        {geoState !== 'granted' && geoState !== 'unsupported' && (
          <div className="sm:col-span-3 rounded-xl border border-amber-200 bg-[#FFFBEB] px-3 py-2 flex flex-wrap items-center justify-between gap-2 text-[11px]">
            <span className="text-[#92400E] flex items-center gap-1.5 leading-snug">
              <LocateFixed className="w-3.5 h-3.5 text-[#D97706] shrink-0" aria-hidden="true" />
              {geoState === 'denied'
                ? 'Akses lokasi ditolak. Anda tetap bisa mencari & memilih lokasi secara manual.'
                : 'Izinkan akses lokasi agar kami dapat menyarankan titik berangkat terdekat dari posisi Anda.'}
            </span>
            {geoState !== 'denied' && (
              <button
                type="button"
                disabled={geoState === 'requesting'}
                onClick={requestUserLocation}
                className="px-2.5 py-1 rounded-lg bg-[#0F766E] text-white font-semibold hover:bg-[#115E59] disabled:opacity-60 transition-colors cursor-pointer shrink-0"
              >
                {geoState === 'requesting' ? 'Mencari posisi…' : 'Izinkan Lokasi'}
              </button>
            )}
          </div>
        )}

        {geoState === 'granted' && nearestHubs.length > 0 && (
          <div className="sm:col-span-3 flex flex-wrap items-center gap-1.5 pt-0.5">
            <span className="inline-flex items-center gap-1 text-[11px] font-semibold text-[#047857] shrink-0">
              <Navigation className="w-3 h-3" aria-hidden="true" />
              Terdekat:
            </span>
            {nearestHubs.map((hub) => {
              const active = hub.id === startLocationId
              return (
                <button
                  key={hub.id}
                  type="button"
                  onClick={() => selectHub('start', hub.id)}
                  className={`px-2.5 py-1 rounded-full text-[11px] font-semibold border transition-colors cursor-pointer max-w-full truncate ${
                    active
                      ? 'bg-[#0F766E] text-white border-[#0F766E]'
                      : 'bg-emerald-50 text-[#047857] border-emerald-200 hover:border-[#0F766E]'
                  }`}
                >
                  {hub.name.split(' (')[0]}
                  {hub.distKm !== null ? ` (${hub.distKm.toFixed(1)} km)` : ''}
                </button>
              )
            })}
          </div>
        )}

        {/* SHARED SEARCHABLE PROMPT DROPDOWN */}
        {openBox && (
          <div className="sm:col-span-3 mt-1 rounded-2xl border border-slate-200 bg-white shadow-floating overflow-hidden z-30">
            <div className="p-3 border-b border-slate-200 bg-slate-50 space-y-2.5">
              <div className="flex items-center justify-between gap-2">
                <span className="text-xs font-bold text-ink">
                  {openBox === 'start'
                    ? 'Pilih Titik Berangkat di Surabaya'
                    : 'Pilih Titik Pulang di Surabaya'}
                </span>
                <button
                  type="button"
                  onClick={() => {
                    setOpenBox(null)
                    setQuery('')
                  }}
                  aria-label="Tutup daftar lokasi"
                  className="p-1 rounded-lg text-slate-500 hover:bg-slate-200 cursor-pointer"
                >
                  <X className="w-4 h-4" />
                </button>
              </div>

              <div className="relative">
                <Search className="w-4 h-4 text-slate-400 absolute left-3 top-1/2 -translate-y-1/2" />
                <input
                  type="text"
                  autoFocus
                  value={query}
                  onChange={(e) => setQuery(e.target.value)}
                  placeholder="Ketik nama hotel, kampus, stasiun, mal, atau jalan (mis. ITS, Gubeng, Majapahit, Juanda)…"
                  className="w-full min-h-[42px] rounded-xl border border-slate-300 bg-white pl-9 pr-3 text-sm text-ink"
                />
              </div>

              {openBox === 'start' && geoState !== 'granted' && geoState !== 'unsupported' && (
                <div className="rounded-xl border border-amber-200 bg-[#FFFBEB] px-3 py-2 flex flex-wrap items-center justify-between gap-2 text-xs">
                  <span className="text-[#92400E] flex items-center gap-1.5">
                    <LocateFixed className="w-4 h-4 text-[#D97706] shrink-0" />
                    {geoState === 'denied'
                      ? 'Izin lokasi belum aktif — silakan ketik atau pilih titik terdekat secara manual.'
                      : 'Aktifkan izin lokasi browser agar kami otomatis menyarankan titik keberangkatan terdekat.'}
                  </span>
                  {geoState !== 'denied' && (
                    <button
                      type="button"
                      disabled={geoState === 'requesting'}
                      onClick={requestUserLocation}
                      className="px-3 py-1.5 rounded-lg bg-[#0F766E] text-white font-semibold hover:bg-[#115E59] cursor-pointer shrink-0"
                    >
                      {geoState === 'requesting' ? 'Mendeteksi…' : 'Izinkan Akses Lokasi'}
                    </button>
                  )}
                </div>
              )}
            </div>

            <div className="max-h-72 overflow-y-auto divide-y divide-slate-100">
              {filteredHubs.length === 0 ? (
                <div className="p-4 text-center text-xs text-slate-500">
                  Tidak ada lokasi yang cocok dengan "{query}". Coba kata kunci lain seperti Hotel, Stasiun, atau ITS.
                </div>
              ) : (
                filteredHubs.map((hub) => {
                  const selectedId = openBox === 'start' ? startLocationId : endLocationId
                  const isSelected = hub.id === selectedId
                  return (
                    <button
                      key={hub.id}
                      type="button"
                      onClick={() => selectHub(openBox, hub.id)}
                      className={`w-full px-4 py-3 text-left flex items-center justify-between gap-3 transition-colors cursor-pointer ${
                        isSelected ? 'bg-teal-50/70' : 'hover:bg-slate-50'
                      }`}
                    >
                      <div className="flex items-start gap-2.5 min-w-0">
                        <Building2
                          className={`w-4 h-4 mt-0.5 shrink-0 ${
                            isSelected ? 'text-[#0F766E]' : 'text-slate-400'
                          }`}
                        />
                        <div className="min-w-0">
                          <div className="text-sm font-semibold text-ink truncate">{hub.name}</div>
                          <div className="text-xs text-slate-500 flex flex-wrap items-center gap-2">
                            {hub.hub_category && <span>{hub.hub_category}</span>}
                            {hub.area && <span>• {hub.area}</span>}
                            {hub.distKm !== null && (
                              <span className="font-semibold text-[#047857] tabular-nums">
                                • {hub.distKm.toFixed(1)} km dari Anda
                              </span>
                            )}
                          </div>
                        </div>
                      </div>
                      {isSelected && <Check className="w-4 h-4 text-[#0F766E] shrink-0" />}
                    </button>
                  )
                })
              )}
            </div>
          </div>
        )}
      </div>
    </div>
  )
}
