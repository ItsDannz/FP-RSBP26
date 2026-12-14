import {
  Compass,
  Map as MapIcon,
  Route,
  ShieldCheck,
} from 'lucide-react'

export type ActivePage = 'planner' | 'explore' | 'evaluate' | 'admin'

interface NavbarProps {
  activePage: ActivePage
  onNavigate: (page: ActivePage) => void
  selectedWishCount?: number
}

const CONSUMER_NAV_ITEMS: Array<{
  id: Exclude<ActivePage, 'admin'>
  label: string
  shortLabel: string
  Icon: typeof Compass
}> = [
  { id: 'planner', label: 'Rencanakan Liburan', shortLabel: 'Rencanakan', Icon: Compass },
  { id: 'explore', label: 'Jelajah Wisata', shortLabel: 'Jelajah', Icon: MapIcon },
  { id: 'evaluate', label: 'Cek Rute Sendiri', shortLabel: 'Cek Rute', Icon: Route },
]

export function Navbar({ activePage, onNavigate, selectedWishCount = 0 }: NavbarProps) {
  return (
    <header className="sticky top-0 z-30 bg-white/95 backdrop-blur-md border-b border-slate-200">
      <div className="max-w-[1440px] mx-auto px-4 sm:px-6 h-16 flex items-center justify-between gap-3">
        {/* Consumer Brand */}
        <button
          type="button"
          onClick={() => onNavigate('planner')}
          className="flex items-center gap-2.5 text-left cursor-pointer shrink-0"
        >
          <span className="w-9 h-9 rounded-xl bg-[#0F766E] text-white flex items-center justify-center shadow-sm">
            <Compass className="w-5 h-5" aria-hidden="true" />
          </span>
          <div className="leading-tight">
            <div className="text-sm sm:text-base font-extrabold text-ink tracking-tight">
              Surabaya<span className="text-[#0F766E]">Trip</span>
            </div>
            <div className="text-[11px] font-medium text-slate-500 hidden sm:block">
              Panduan &amp; Rencana Wisata Surabaya
            </div>
          </div>
        </button>

        {/* Centered Pill Navigation */}
        <nav
          aria-label="Navigasi utama"
          className="hidden md:flex items-center gap-1 p-1 rounded-full bg-slate-100 border border-slate-200"
        >
          {CONSUMER_NAV_ITEMS.map(({ id, label, Icon }) => {
            const active = activePage === id
            return (
              <button
                key={id}
                type="button"
                onClick={() => onNavigate(id)}
                className={`inline-flex items-center gap-1.5 px-4 py-2 rounded-full text-xs font-semibold transition-all cursor-pointer ${
                  active
                    ? 'bg-[#0F766E] text-white shadow-sm'
                    : 'text-slate-700 hover:text-ink hover:bg-white/70'
                }`}
              >
                <Icon className="w-3.5 h-3.5" aria-hidden="true" />
                <span>{label}</span>
                {id === 'planner' && selectedWishCount > 0 && (
                  <span
                    className={`px-1.5 py-0.5 rounded-full text-[10px] font-bold tabular-nums ${
                      active ? 'bg-white/25 text-white' : 'bg-[#0F766E] text-white'
                    }`}
                  >
                    {selectedWishCount}
                  </span>
                )}
              </button>
            )
          })}
        </nav>

        {/* Right: Single Dedicated Access to Admin / System Testing Page */}
        <div className="flex items-center shrink-0">
          <button
            type="button"
            onClick={() => onNavigate('admin')}
            className={`min-h-[40px] inline-flex items-center gap-1.5 px-3.5 py-2 rounded-full border text-xs font-semibold transition-colors cursor-pointer ${
              activePage === 'admin'
                ? 'bg-slate-900 text-white border-slate-900'
                : 'bg-white text-slate-700 border-slate-300 hover:border-slate-900 hover:text-ink'
            }`}
          >
            <ShieldCheck className="w-3.5 h-3.5" aria-hidden="true" />
            <span>Panel Admin &amp; Uji</span>
          </button>
        </div>
      </div>

      {/* Mobile Nav Strip */}
      <nav
        aria-label="Navigasi seluler"
        className="md:hidden px-3 pb-2.5 flex items-center gap-1.5 overflow-x-auto"
      >
        {CONSUMER_NAV_ITEMS.map(({ id, shortLabel, Icon }) => {
          const active = activePage === id
          return (
            <button
              key={id}
              type="button"
              onClick={() => onNavigate(id)}
              className={`min-h-[38px] inline-flex items-center gap-1.5 px-3 py-1.5 rounded-full text-xs font-semibold whitespace-nowrap transition-colors cursor-pointer ${
                active
                  ? 'bg-[#0F766E] text-white'
                  : 'bg-slate-100 text-slate-700 hover:bg-slate-200'
              }`}
            >
              <Icon className="w-3.5 h-3.5" aria-hidden="true" />
              <span>{shortLabel}</span>
            </button>
          )
        })}
      </nav>
    </header>
  )
}
