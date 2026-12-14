import L from 'leaflet'
import { Info, MapPin } from 'lucide-react'
import { useEffect, useRef } from 'react'
import { useKnowledge } from '../../context/KnowledgeContext'
import type { CandidateResult } from '../../types/response'

interface CatalogPin {
  destinationId: string
  status?: 'layak' | 'layak_bersyarat' | 'belum_dapat_dipastikan' | 'tidak_layak' | 'closed'
}

interface SurabayaRouteMapProps {
  candidate?: CandidateResult | null
  startLocationId?: string
  endLocationId?: string
  catalogPins?: CatalogPin[]
  selectedDestinationId?: string | null
  onSelectDestination?: (destId: string) => void
  heightClass?: string
}

const SURABAYA_CENTER: [number, number] = [-7.2575, 112.7521]

function makeNumberedIcon(label: string, bgColor: string, size = 30) {
  return L.divIcon({
    className: 'kb-map-marker',
    html: `<div style="width:${size}px;height:${size}px;border-radius:9999px;background:${bgColor};color:#fff;font-weight:700;font-size:12px;display:flex;align-items:center;justify-content:center;border:2.5px solid #fff;box-shadow:0 3px 10px rgba(15,23,42,0.3);font-family:'Plus Jakarta Sans',sans-serif;">${label}</div>`,
    iconSize: [size, size],
    iconAnchor: [size / 2, size / 2],
  })
}

const PIN_COLORS: Record<string, string> = {
  layak: '#059669',
  layak_bersyarat: '#D97706',
  belum_dapat_dipastikan: '#475569',
  tidak_layak: '#DC2626',
  closed: '#334155',
  default: '#0F766E',
}

export function SurabayaRouteMap({
  candidate,
  startLocationId = 'LOC001',
  endLocationId = 'LOC001',
  catalogPins,
  selectedDestinationId,
  onSelectDestination,
  heightClass = 'h-64',
}: SurabayaRouteMapProps) {
  const containerRef = useRef<HTMLDivElement | null>(null)
  const mapRef = useRef<L.Map | null>(null)
  const layerRef = useRef<L.LayerGroup | null>(null)
  const { destinationsById, locationsById } = useKnowledge()

  useEffect(() => {
    if (!containerRef.current || mapRef.current) return
    const map = L.map(containerRef.current, {
      center: SURABAYA_CENTER,
      zoom: 12,
      scrollWheelZoom: false,
    })
    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
      attribution: '&copy; OpenStreetMap',
      maxZoom: 18,
    }).addTo(map)
    const group = L.layerGroup().addTo(map)
    mapRef.current = map
    layerRef.current = group

    return () => {
      map.remove()
      mapRef.current = null
      layerRef.current = null
    }
  }, [])

  useEffect(() => {
    const map = mapRef.current
    const group = layerRef.current
    if (!map || !group) return
    group.clearLayers()

    const boundsCoords: Array<[number, number]> = []

    if (candidate && candidate.route.length > 0) {
      const startLoc = locationsById[startLocationId]
      const endLoc = locationsById[endLocationId]
      const routePoints: Array<[number, number]> = []

      if (startLoc?.latitude != null && startLoc?.longitude != null) {
        const pt: [number, number] = [startLoc.latitude, startLoc.longitude]
        routePoints.push(pt)
        boundsCoords.push(pt)
        L.marker(pt, { icon: makeNumberedIcon('A', '#0F172A', 28) })
          .bindPopup(`<strong>Titik Berangkat</strong><br/>${startLoc.name}`)
          .addTo(group)
      }

      candidate.route.forEach((destId, idx) => {
        const dest = destinationsById[destId]
        const loc = dest ? locationsById[dest.location_id] : null
        if (loc?.latitude != null && loc?.longitude != null) {
          const pt: [number, number] = [loc.latitude, loc.longitude]
          routePoints.push(pt)
          boundsCoords.push(pt)
          const color = PIN_COLORS[candidate.status] ?? '#0F766E'
          const marker = L.marker(pt, { icon: makeNumberedIcon(String(idx + 1), color, 32) })
            .bindPopup(
              `<strong>${idx + 1}. ${dest?.name ?? 'Destinasi'}</strong><br/><span style="font-size:11px;color:#475569">${dest?.address ?? ''}</span>`,
            )
            .addTo(group)
          if (onSelectDestination) {
            marker.on('click', () => onSelectDestination(destId))
          }
        }
      })

      if (endLoc?.latitude != null && endLoc?.longitude != null) {
        const pt: [number, number] = [endLoc.latitude, endLoc.longitude]
        routePoints.push(pt)
        boundsCoords.push(pt)
        if (endLocationId !== startLocationId) {
          L.marker(pt, { icon: makeNumberedIcon('P', '#334155', 28) })
            .bindPopup(`<strong>Titik Pulang</strong><br/>${endLoc.name}`)
            .addTo(group)
        }
      }

      if (routePoints.length >= 2) {
        L.polyline(routePoints, {
          color: '#0F766E',
          weight: 4,
          opacity: 0.88,
          dashArray: '8 6',
        }).addTo(group)
      }
    } else if (catalogPins && catalogPins.length > 0) {
      catalogPins.forEach((pin) => {
        const dest = destinationsById[pin.destinationId]
        const loc = dest ? locationsById[dest.location_id] : null
        if (loc?.latitude == null || loc?.longitude == null) return
        const pt: [number, number] = [loc.latitude, loc.longitude]
        boundsCoords.push(pt)
        const isSelected = selectedDestinationId === pin.destinationId
        const color = dest?.permanently_closed
          ? PIN_COLORS.closed
          : PIN_COLORS[pin.status ?? 'default'] ?? PIN_COLORS.default
        const marker = L.circleMarker(pt, {
          radius: isSelected ? 10 : 7,
          fillColor: color,
          color: '#ffffff',
          weight: isSelected ? 3 : 2,
          fillOpacity: 0.92,
        })
          .bindTooltip(dest?.name ?? 'Destinasi', { direction: 'top' })
          .addTo(group)
        if (onSelectDestination) {
          marker.on('click', () => onSelectDestination(pin.destinationId))
        }
      })
    }

    if (boundsCoords.length >= 2) {
      map.fitBounds(L.latLngBounds(boundsCoords), { padding: [32, 32], maxZoom: 14 })
    } else if (boundsCoords.length === 1) {
      map.setView(boundsCoords[0], 14)
    } else {
      map.setView(SURABAYA_CENTER, 12)
    }
  }, [candidate, startLocationId, endLocationId, catalogPins, selectedDestinationId, destinationsById, locationsById, onSelectDestination])

  return (
    <div className="rounded-2xl border border-slate-200 bg-white overflow-hidden shadow-card">
      <div className="px-4 py-2.5 border-b border-slate-200 bg-slate-50 flex items-center justify-between gap-2">
        <div className="inline-flex items-center gap-1.5 text-xs font-bold text-ink">
          <MapPin className="w-4 h-4 text-[#0F766E]" aria-hidden="true" />
          <span>{candidate ? 'Peta Rute Perjalanan' : 'Peta Wisata Surabaya'}</span>
        </div>
        <span className="text-[11px] font-medium text-slate-500">Estimasi Rute Mobil</span>
      </div>

      <div ref={containerRef} className={`w-full ${heightClass} z-0`} />

      <div className="px-3.5 py-2 bg-slate-50 border-t border-slate-200 flex items-start gap-1.5 text-[11px] text-slate-600">
        <Info className="w-3.5 h-3.5 text-[#0F766E] mt-0.5 shrink-0" aria-hidden="true" />
        <span>
          Titik pada peta menandai area utama lokasi; sesuaikan pintu masuk parkir saat tiba di lapangan.
        </span>
      </div>
    </div>
  )
}
