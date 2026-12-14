import { AlertTriangle, RefreshCw } from 'lucide-react'
import React from 'react'

interface State {
  hasError: boolean
  message: string
}

export class ErrorBoundary extends React.Component<{ children: React.ReactNode }, State> {
  constructor(props: { children: React.ReactNode }) {
    super(props)
    this.state = { hasError: false, message: '' }
  }

  static getDerivedStateFromError(error: Error): State {
    return { hasError: true, message: error?.message || 'Terjadi kesalahan tampilan.' }
  }

  componentDidCatch(error: Error) {
    // Keep error visible in console for debugging without leaving user on a blank screen
    console.error('UI ErrorBoundary caught:', error)
  }

  render() {
    if (this.state.hasError) {
      return (
        <div className="min-h-screen bg-canvas flex items-center justify-center p-6">
          <div className="max-w-md w-full rounded-2xl border border-amber-200 bg-white p-6 shadow-floating space-y-4 text-center">
            <div className="w-12 h-12 rounded-2xl bg-amber-50 text-[#D97706] mx-auto flex items-center justify-center">
              <AlertTriangle className="w-6 h-6" />
            </div>
            <h1 className="text-lg font-bold text-ink">Terjadi Gangguan Tampilan</h1>
            <p className="text-sm text-slate-600">
              Halaman mengalami kendala saat menampilkan data ({this.state.message}). Klik tombol di bawah untuk memuat ulang halaman dengan aman.
            </p>
            <button
              type="button"
              onClick={() => {
                this.setState({ hasError: false, message: '' })
                window.location.reload()
              }}
              className="min-h-[44px] inline-flex items-center gap-2 px-5 py-2.5 rounded-xl bg-[#0F766E] text-white text-sm font-bold hover:bg-[#115E59] cursor-pointer"
            >
              <RefreshCw className="w-4 h-4" />
              Muat Ulang Halaman
            </button>
          </div>
        </div>
      )
    }
    return this.props.children
  }
}
