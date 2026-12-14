import { AlertCircle, CheckCircle2, RefreshCw } from 'lucide-react'
import { useEffect, useState } from 'react'
import { SourceCitationModal } from './components/knowledge/SourceCitationModal'
import { ErrorBoundary } from './components/layout/ErrorBoundary'
import { type ActivePage, Navbar } from './components/layout/Navbar'
import { DestinationDetailDrawer } from './components/planner/DestinationDetailDrawer'
import { KnowledgeProvider, useKnowledge } from './context/KnowledgeContext'
import { AdminTestPage } from './pages/AdminTestPage'
import { EvaluateRoutePage } from './pages/EvaluateRoutePage'
import { ExplorePage } from './pages/ExplorePage'
import { PlannerPage } from './pages/PlannerPage'
import type { RequestPayload } from './types/request'

function AppShell() {
  const { metadata, loading, error, reload, destinationsById } = useKnowledge()
  const [activePage, setActivePage] = useState<ActivePage>('planner')
  const [request, setRequest] = useState<RequestPayload | null>(null)
  const [mustIncludeIds, setMustIncludeIds] = useState<string[]>([])
  const [inspectedDestId, setInspectedDestId] = useState<string | null>(null)
  const [toast, setToast] = useState<string | null>(null)

  const clampToScheduleWindow = (candidate: RequestPayload): RequestPayload => {
    const scheduleWindow = metadata?.metadata?.schedule_window
    if (scheduleWindow?.from && scheduleWindow?.to &&
        (candidate.date < scheduleWindow.from || candidate.date > scheduleWindow.to)) {
      return { ...candidate, date: scheduleWindow.from }
    }
    return candidate
  }

  useEffect(() => {
    if (metadata && !request) {
      setRequest(clampToScheduleWindow(structuredClone(metadata.default_request)))
    }
  }, [metadata, request])

  useEffect(() => {
    if (metadata && request) {
      const next = clampToScheduleWindow(request)
      if (next.date !== request.date) setRequest(next)
    }
  }, [metadata, request])

  const showToast = (msg: string) => {
    setToast(msg)
    setTimeout(() => {
      setToast((curr) => (curr === msg ? null : curr))
    }, 3200)
  }

  const handleToggleWishDestination = (destId: string) => {
    const name = destinationsById[destId]?.name ?? 'Destinasi'
    setMustIncludeIds((prev) => {
      if (prev.includes(destId)) {
        showToast(`${name} dihapus dari destinasi pilihan rencana Anda.`)
        return prev.filter((id) => id !== destId)
      }
      if (prev.length >= 12) {
        showToast('Maksimal 12 destinasi pilihan dalam satu rencana liburan.')
        return prev
      }
      showToast(`${name} ditambahkan ke Rencanakan Liburan!`)
      return [...prev, destId]
    })
  }

  const handleResetRequest = () => {
    if (!metadata) return
    setRequest(clampToScheduleWindow(structuredClone(metadata.default_request)))
  }

  return (
    <div className="min-h-screen flex flex-col bg-canvas text-ink">
      <Navbar
        activePage={activePage}
        onNavigate={setActivePage}
        selectedWishCount={mustIncludeIds.length}
      />

      <main className="flex-1 max-w-[1440px] w-full mx-auto px-4 sm:px-6 py-6">
        {loading && (
          <div className="rounded-2xl border border-slate-200 bg-white p-8 flex items-center justify-center gap-3 text-sm font-semibold text-[#0F766E] shadow-card">
            <RefreshCw className="w-5 h-5 animate-spin" />
            <span>Memuat panduan wisata Surabaya…</span>
          </div>
        )}

        {!loading && error && (
          <div className="rounded-2xl border border-red-200 bg-[#FEF2F2] p-6 max-w-xl mx-auto space-y-3">
            <div className="flex items-center gap-2 text-sm font-bold text-[#991B1B]">
              <AlertCircle className="w-5 h-5" />
              <span>Tidak Dapat Terhubung ke Server</span>
            </div>
            <p className="text-xs text-red-900 leading-relaxed">{error}</p>
            <button
              type="button"
              onClick={reload}
              className="min-h-[40px] px-4 py-2 rounded-xl bg-[#0F766E] text-white text-xs font-bold hover:bg-[#115E59] cursor-pointer"
            >
              Coba Muat Ulang
            </button>
          </div>
        )}

        {!loading && !error && metadata && request && (
          <>
            {activePage === 'planner' && (
              <PlannerPage
                request={request}
                onRequestChange={setRequest}
                mustIncludeIds={mustIncludeIds}
                onMustIncludeChange={setMustIncludeIds}
                onResetRequest={handleResetRequest}
                onInspectDestination={setInspectedDestId}
              />
            )}

            {activePage === 'explore' && (
              <ExplorePage
                request={request}
                mustIncludeIds={mustIncludeIds}
                onToggleWishDestination={handleToggleWishDestination}
                onInspectDestination={setInspectedDestId}
              />
            )}

            {activePage === 'evaluate' && (
              <EvaluateRoutePage
                request={request}
                onRequestChange={setRequest}
                onInspectDestination={setInspectedDestId}
              />
            )}

            {activePage === 'admin' && (
              <AdminTestPage onInspectDestination={setInspectedDestId} />
            )}
          </>
        )}
      </main>

      {/* Toast Confirmation */}
      {toast && (
        <div className="fixed bottom-5 right-5 z-50 rounded-2xl bg-slate-900 text-white px-4 py-3 text-xs font-semibold shadow-floating flex items-center gap-2">
          <CheckCircle2 className="w-4 h-4 text-emerald-400 shrink-0" />
          <span>{toast}</span>
        </div>
      )}

      <footer className="border-t border-slate-200 bg-white mt-12">
        <div className="max-w-[1440px] mx-auto px-4 sm:px-6 py-4 flex flex-wrap items-center justify-between gap-2 text-xs text-slate-500">
          <span>
            <strong>SurabayaTrip</strong> — Panduan &amp; Perencana Liburan Kota Surabaya
          </span>
          <span>Data harga, jadwal, dan fasilitas diverifikasi dari sumber terpercaya</span>
        </div>
      </footer>

      <DestinationDetailDrawer
        destId={inspectedDestId}
        onClose={() => setInspectedDestId(null)}
        onAddToPlan={handleToggleWishDestination}
        isInPlan={inspectedDestId ? mustIncludeIds.includes(inspectedDestId) : false}
        showTechnicalIds={activePage === 'admin'}
      />
      <SourceCitationModal showTechnical={activePage === 'admin'} />
    </div>
  )
}

export default function App() {
  return (
    <ErrorBoundary>
      <KnowledgeProvider>
        <AppShell />
      </KnowledgeProvider>
    </ErrorBoundary>
  )
}
