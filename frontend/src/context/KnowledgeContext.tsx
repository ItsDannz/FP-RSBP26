import React, { createContext, useContext, useEffect, useMemo, useState } from 'react'
import { fetchKBMetadata, fetchPresets } from '../lib/api'
import type {
  DestinationSummary,
  KBMetadataResponse,
  LocationRecord,
  SourceRecord,
} from '../types/kb'
import type { PresetItem } from '../types/request'

interface KnowledgeContextValue {
  metadata: KBMetadataResponse | null
  presets: PresetItem[]
  loading: boolean
  error: string | null
  destinationsById: Record<string, DestinationSummary>
  locationsById: Record<string, LocationRecord>
  hubLocations: LocationRecord[]
  sourcesById: Record<string, SourceRecord>
  openSourcesModal: (title: string, sourceIds: string[]) => void
  modalState: { open: boolean; title: string; sourceIds: string[] }
  closeSourcesModal: () => void
  reload: () => void
}

const KnowledgeContext = createContext<KnowledgeContextValue | null>(null)

export function KnowledgeProvider({ children }: { children: React.ReactNode }) {
  const [metadata, setMetadata] = useState<KBMetadataResponse | null>(null)
  const [presets, setPresets] = useState<PresetItem[]>([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState<string | null>(null)
  const [reloadTick, setReloadTick] = useState(0)
  const [modalState, setModalState] = useState<{
    open: boolean
    title: string
    sourceIds: string[]
  }>({ open: false, title: '', sourceIds: [] })

  useEffect(() => {
    let cancelled = false
    setLoading(true)
    setError(null)
    Promise.all([fetchKBMetadata(), fetchPresets()])
      .then(([meta, presetList]) => {
        if (cancelled) return
        setMetadata(meta)
        setPresets(presetList)
      })
      .catch((err: unknown) => {
        if (cancelled) return
        setError(err instanceof Error ? err.message : 'Gagal memuat metadata basis pengetahuan.')
      })
      .finally(() => {
        if (!cancelled) setLoading(false)
      })
    return () => {
      cancelled = true
    }
  }, [reloadTick])

  const destinationsById = useMemo(() => {
    const map: Record<string, DestinationSummary> = {}
    for (const d of metadata?.destinations ?? []) {
      map[d.id] = d
    }
    return map
  }, [metadata])

  const locationsById = useMemo(() => {
    const map: Record<string, LocationRecord> = {}
    for (const l of metadata?.locations ?? []) {
      map[l.id] = l
    }
    return map
  }, [metadata])

  const sourcesById = useMemo<Record<string, SourceRecord>>(
    () => metadata?.sources ?? {},
    [metadata],
  )

  const hubLocations = useMemo<LocationRecord[]>(
    () => metadata?.hub_locations ?? (metadata?.locations ?? []).filter((l) => l.is_hub),
    [metadata],
  )

  const value = useMemo<KnowledgeContextValue>(
    () => ({
      metadata,
      presets,
      loading,
      error,
      destinationsById,
      locationsById,
      hubLocations,
      sourcesById,
      openSourcesModal: (title, sourceIds) =>
        setModalState({
          open: true,
          title,
          sourceIds: Array.from(new Set(sourceIds.filter(Boolean))),
        }),
      modalState,
      closeSourcesModal: () => setModalState((prev) => ({ ...prev, open: false })),
      reload: () => setReloadTick((n) => n + 1),
    }),
    [metadata, presets, loading, error, destinationsById, locationsById, hubLocations, sourcesById, modalState],
  )

  return <KnowledgeContext.Provider value={value}>{children}</KnowledgeContext.Provider>
}

export function useKnowledge(): KnowledgeContextValue {
  const ctx = useContext(KnowledgeContext)
  if (!ctx) {
    throw new Error('useKnowledge must be used within KnowledgeProvider')
  }
  return ctx
}
