import { MapPin, Plus, Search, X } from 'lucide-react'
import { useMemo, useState } from 'react'
import { useKnowledge } from '../../context/KnowledgeContext'
import { getCategoryLabel } from '../../lib/rulesMeta'

interface OptionalDestinationPickerProps {
  selectedIds: string[]
  maxAllowed: number
  onChange: (nextIds: string[]) => void
}

export function OptionalDestinationPicker({
  selectedIds,
  maxAllowed,
  onChange,
}: OptionalDestinationPickerProps) {
  const { metadata, destinationsById } = useKnowledge()
  const [query, setQuery] = useState('')
  const [open, setOpen] = useState(false)

  const candidates = useMemo(() => {
    if (!metadata) return []
    const q = query.trim().toLowerCase()
    return metadata.destinations
      .filter((d) => !d.permanently_closed && !selectedIds.includes(d.id))
      .filter((d) => {
        if (!q) return true
        return (
          d.name.toLowerCase().includes(q) ||
          (d.address || '').toLowerCase().includes(q) ||
          d.categories.some((c) => getCategoryLabel(c).toLowerCase().includes(q))
        )
      })
      .slice(0, 12)
  }, [metadata, query, selectedIds])

  const addDest = (id: string) => {
    const cap = Math.max(6, maxAllowed)
    if (selectedIds.includes(id) || selectedIds.length >= cap) return
    onChange([...selectedIds, id])
    setQuery('')
    setOpen(false)
  }

  const removeDest = (id: string) => {
    onChange(selectedIds.filter((x) => x !== id))
  }

  return (
    <div className="space-y-2">
      <div className="flex flex-wrap items-center justify-between gap-2">
        <label className="text-xs font-bold text-slate-700">
          Destinasi Pilihan Tambahan (Opsional — Wajib Masuk Rute)
        </label>
        <span className="text-[11px] text-slate-500">
          {selectedIds.length === 0
            ? 'Kosongkan jika ingin sistem memilihkan seluruh destinasi'
            : `${selectedIds.length} tempat dipilih (maks. ${Math.max(maxAllowed, 6)})`}
        </span>
      </div>

      {/* Selected Chips */}
      {selectedIds.length > 0 && (
        <div className="flex flex-wrap gap-1.5">
          {selectedIds.map((id) => {
            const d = destinationsById[id]
            return (
              <span
                key={id}
                className="inline-flex items-center gap-1.5 pl-3 pr-2 py-1.5 rounded-full bg-teal-50 border border-[#0F766E] text-xs font-semibold text-[#0F766E]"
              >
                <MapPin className="w-3.5 h-3.5 shrink-0" />
                <span>{d?.name ?? 'Destinasi'}</span>
                <button
                  type="button"
                  onClick={() => removeDest(id)}
                  aria-label={`Hapus ${d?.name ?? 'destinasi'}`}
                  className="p-0.5 rounded-full hover:bg-teal-200/70 cursor-pointer"
                >
                  <X className="w-3.5 h-3.5" />
                </button>
              </span>
            )
          })}
        </div>
      )}

      {/* Search & Add Box */}
      {selectedIds.length < Math.max(6, maxAllowed) && (
        <div className="relative">
          <Search className="w-4 h-4 text-slate-400 absolute left-3 top-1/2 -translate-y-1/2" />
          <input
            type="text"
            value={query}
            onFocus={() => setOpen(true)}
            onChange={(e) => {
              setQuery(e.target.value)
              setOpen(true)
            }}
            placeholder="Cari tempat yang pasti ingin dikunjungi (mis. Taman Bungkul, Rawon Setan, Kenjeran)…"
            className="w-full min-h-[42px] rounded-xl border border-slate-300 bg-white pl-9 pr-3 text-xs sm:text-sm text-ink"
          />

          {open && (
            <>
              <div className="fixed inset-0 z-20" onClick={() => setOpen(false)} />
              <div className="absolute left-0 right-0 mt-1 rounded-xl border border-slate-200 bg-white shadow-floating max-h-60 overflow-y-auto divide-y divide-slate-100 z-30">
                {candidates.length === 0 ? (
                  <div className="p-3 text-xs text-slate-500 text-center">
                    Tidak ditemukan destinasi aktif yang cocok.
                  </div>
                ) : (
                  candidates.map((d) => (
                    <button
                      key={d.id}
                      type="button"
                      onClick={() => addDest(d.id)}
                      className="w-full px-3.5 py-2.5 text-left hover:bg-teal-50/70 flex items-center justify-between gap-2 cursor-pointer"
                    >
                      <div className="min-w-0">
                        <div className="text-xs font-bold text-ink truncate">{d.name}</div>
                        <div className="text-[11px] text-slate-500 truncate">
                          {d.categories.map(getCategoryLabel).join(' • ')}
                        </div>
                      </div>
                      <span className="inline-flex items-center gap-1 text-xs font-semibold text-[#0F766E] shrink-0">
                        <Plus className="w-3.5 h-3.5" />
                        Pilih
                      </span>
                    </button>
                  ))
                )}
              </div>
            </>
          )}
        </div>
      )}
    </div>
  )
}
