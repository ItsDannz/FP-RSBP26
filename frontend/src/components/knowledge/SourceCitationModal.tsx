import { BookOpen, Calendar, ExternalLink, FileCode2, ShieldCheck, X } from 'lucide-react'
import { useEffect } from 'react'
import { useKnowledge } from '../../context/KnowledgeContext'
import { SOURCE_KIND_LABELS } from '../../lib/rulesMeta'

interface SourceCitationModalProps {
  showTechnical?: boolean
}

export function SourceCitationModal({ showTechnical = false }: SourceCitationModalProps) {
  const { modalState, closeSourcesModal, sourcesById } = useKnowledge()

  useEffect(() => {
    if (!modalState.open) return
    const onKey = (e: KeyboardEvent) => {
      if (e.key === 'Escape') closeSourcesModal()
    }
    window.addEventListener('keydown', onKey)
    return () => window.removeEventListener('keydown', onKey)
  }, [modalState.open, closeSourcesModal])

  if (!modalState.open) return null

  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center bg-slate-900/50 p-4 backdrop-blur-[2px]"
      role="dialog"
      aria-modal="true"
      aria-labelledby="provenance-modal-title"
      onClick={closeSourcesModal}
    >
      <div
        className="w-full max-w-2xl max-h-[85vh] flex flex-col rounded-2xl bg-white shadow-floating border border-slate-200 overflow-hidden"
        onClick={(e) => e.stopPropagation()}
      >
        <div className="flex items-start justify-between gap-4 px-6 py-4 border-b border-slate-200 bg-slate-50">
          <div className="min-w-0">
            <div className="inline-flex items-center gap-1.5 text-xs font-semibold text-[#0F766E] mb-1">
              <ShieldCheck className="w-4 h-4" aria-hidden="true" />
              <span>{showTechnical ? 'Jejak Sumber Terverifikasi (Provenance)' : 'Sumber Referensi Terverifikasi'}</span>
            </div>
            <h2 id="provenance-modal-title" className="text-base font-bold text-ink truncate">
              {modalState.title}
            </h2>
          </div>
          <button
            type="button"
            onClick={closeSourcesModal}
            aria-label="Tutup modal sumber"
            className="min-h-[40px] min-w-[40px] inline-flex items-center justify-center rounded-xl text-slate-500 hover:text-slate-900 hover:bg-slate-200/70 transition-colors cursor-pointer"
          >
            <X className="w-5 h-5" />
          </button>
        </div>

        <div className="overflow-y-auto p-6 space-y-3">
          {modalState.sourceIds.length === 0 ? (
            <div className="rounded-xl border border-slate-200 bg-slate-50 p-4 text-sm text-slate-600">
              Tidak ada ID sumber eksternal yang ditautkan pada elemen ini (berasal langsung dari parameter input permintaan).
            </div>
          ) : (
            modalState.sourceIds.map((sid) => {
              const src = sourcesById[sid]
              if (!src) {
                return (
                  <div
                    key={sid}
                    className="rounded-xl border border-slate-200 p-4 text-sm text-slate-600 font-mono"
                  >
                    {sid} — Metadata sumber belum ditemukan pada indeks lokal.
                  </div>
                )
              }
              const kindMeta = SOURCE_KIND_LABELS[src.kind] ?? {
                label: src.kind,
                badgeClass: 'bg-slate-100 text-slate-700 border-slate-200',
              }
              return (
                <article
                  key={sid}
                  className="rounded-xl border border-slate-200 bg-white p-4 hover:border-teal-300 transition-colors"
                >
                  <div className="flex flex-wrap items-center justify-between gap-2 mb-2">
                    {showTechnical ? (
                      <span className="font-mono text-xs font-semibold text-ink bg-slate-100 px-2 py-0.5 rounded-md">
                        {src.id}
                      </span>
                    ) : (
                      <span
                        className={`text-[11px] font-semibold px-2.5 py-0.5 rounded-full border ${kindMeta.badgeClass}`}
                      >
                        {kindMeta.label}
                      </span>
                    )}
                    <div className="flex items-center gap-2">
                      {showTechnical && (
                        <span
                          className={`text-[11px] font-semibold px-2.5 py-0.5 rounded-full border ${kindMeta.badgeClass}`}
                        >
                          {kindMeta.label}
                        </span>
                      )}
                      {src.retrieved_at && (
                        <span className="inline-flex items-center gap-1 text-xs text-slate-500 tabular-nums">
                          <Calendar className="w-3.5 h-3.5" aria-hidden="true" />
                          {src.retrieved_at}
                        </span>
                      )}
                    </div>
                  </div>

                  {src.notes && <p className="text-sm text-slate-700 leading-relaxed mb-2.5">{src.notes}</p>}

                  <div className="flex flex-wrap items-center gap-x-4 gap-y-1.5 text-xs text-slate-600">
                    {showTechnical && src.verification_status && (
                      <span className="inline-flex items-center gap-1">
                        <BookOpen className="w-3.5 h-3.5 text-[#0F766E]" aria-hidden="true" />
                        Status: <strong className="font-semibold">{src.verification_status}</strong>
                      </span>
                    )}
                    {src.url && (
                      <a
                        href={src.url}
                        target="_blank"
                        rel="noopener noreferrer"
                        className="inline-flex items-center gap-1 text-[#0F766E] hover:text-[#115E59] font-medium underline underline-offset-2 break-all"
                      >
                        <ExternalLink className="w-3.5 h-3.5 shrink-0" aria-hidden="true" />
                        <span>Buka Tautan Sumber</span>
                      </a>
                    )}
                  </div>

                  {showTechnical && (src.local_file || src.sha256) && (
                    <div className="mt-2.5 pt-2.5 border-t border-slate-100 flex flex-wrap items-center gap-x-4 gap-y-1 text-[11px] font-mono text-slate-500">
                      {src.local_file && (
                        <span className="inline-flex items-center gap-1">
                          <FileCode2 className="w-3 h-3" aria-hidden="true" />
                          data/{src.local_file}
                        </span>
                      )}
                      {src.sha256 && <span title={src.sha256}>SHA256: {src.sha256.slice(0, 14)}…</span>}
                    </div>
                  )}
                </article>
              )
            })
          )}
        </div>

        <div className="px-6 py-3 border-t border-slate-200 bg-slate-50 flex items-center justify-between text-xs text-slate-600">
          <span>
            {showTechnical
              ? `Total ${modalState.sourceIds.length} referensi sumber dari data/kb-nyata.json`
              : `Total ${modalState.sourceIds.length} sumber referensi terverifikasi`}
          </span>
          <button
            type="button"
            onClick={closeSourcesModal}
            className="px-4 py-2 rounded-xl bg-slate-900 text-white font-semibold hover:bg-slate-800 transition-colors cursor-pointer"
          >
            Tutup
          </button>
        </div>
      </div>
    </div>
  )
}
