import {
  BookOpen,
  CheckCircle2,
  ChevronDown,
  ChevronUp,
  HelpCircle,
  Scale,
  XCircle,
} from 'lucide-react'
import { useState } from 'react'
import { useKnowledge } from '../../context/KnowledgeContext'
import type { CheckItem, MissingInfoItem, RankingExplanation } from '../../types/response'

interface RuleExplanationBoxProps {
  title?: string
  checks: CheckItem[]
  violations: CheckItem[]
  missingInformation: MissingInfoItem[]
  rankingExplanations?: RankingExplanation[]
  defaultOpen?: boolean
}

export function RuleExplanationBox({
  title = 'Jejak Penalaran Aturan (R01–R11)',
  checks,
  violations,
  missingInformation,
  rankingExplanations = [],
  defaultOpen = false,
}: RuleExplanationBoxProps) {
  const [open, setOpen] = useState(defaultOpen)
  const [outcomeFilter, setOutcomeFilter] = useState<'all' | 'fail' | 'unknown' | 'pass'>('all')
  const { openSourcesModal, destinationsById } = useKnowledge()

  const filteredChecks =
    outcomeFilter === 'all' ? checks : checks.filter((c) => c.outcome === outcomeFilter)

  const passCount = checks.filter((c) => c.outcome === 'pass').length
  const failCount = checks.filter((c) => c.outcome === 'fail').length
  const unkCount = checks.filter((c) => c.outcome === 'unknown').length

  return (
    <div className="rounded-xl border border-slate-200 bg-slate-50/70 overflow-hidden">
      <button
        type="button"
        onClick={(e) => {
          e.stopPropagation()
          setOpen((v) => !v)
        }}
        className="w-full px-3.5 py-2.5 flex items-center justify-between gap-2 text-left hover:bg-slate-100/70 transition-colors cursor-pointer"
      >
        <div className="flex flex-wrap items-center gap-2 min-w-0">
          <Scale className="w-4 h-4 text-[#0F766E] shrink-0" aria-hidden="true" />
          <span className="text-xs font-bold text-ink">{title}</span>
          <span className="text-[11px] font-mono text-[#047857] bg-emerald-50 px-1.5 py-0.5 rounded">
            {passCount} lulus
          </span>
          {failCount > 0 && (
            <span className="text-[11px] font-mono text-[#B91C1C] bg-red-50 px-1.5 py-0.5 rounded">
              {failCount} gagal
            </span>
          )}
          {unkCount > 0 && (
            <span className="text-[11px] font-mono text-[#B45309] bg-amber-50 px-1.5 py-0.5 rounded">
              {unkCount} belum pasti
            </span>
          )}
        </div>
        {open ? (
          <ChevronUp className="w-4 h-4 text-slate-500 shrink-0" />
        ) : (
          <ChevronDown className="w-4 h-4 text-slate-500 shrink-0" />
        )}
      </button>

      {open && (
        <div
          className="px-3.5 pb-3.5 pt-2 border-t border-slate-200 bg-white space-y-3"
          onClick={(e) => e.stopPropagation()}
        >
          {rankingExplanations.length > 0 && (
            <div className="rounded-lg bg-teal-50/70 border border-teal-200 p-3">
              <div className="text-xs font-bold text-[#0F766E] mb-1.5">
                Alasan Peringkat Paket (R10)
              </div>
              <ul className="space-y-1">
                {rankingExplanations.map((exp, i) => {
                  const other = exp.compared_to
                    .map((id) => destinationsById[id]?.name ?? id)
                    .join(' → ')
                  return (
                    <li key={i} className="text-xs text-slate-700">
                      <span className="font-mono font-semibold text-[#0F766E]">[{exp.rule_id}]</span>{' '}
                      Dibanding <strong>{other}</strong>: {exp.message}
                    </li>
                  )
                })}
              </ul>
            </div>
          )}

          {violations.length > 0 && (
            <div className="rounded-lg bg-[#FEF2F2] border border-red-200 p-3">
              <div className="text-xs font-bold text-[#B91C1C] mb-1.5">
                Pelanggaran Terbukti ({violations.length})
              </div>
              <ul className="space-y-1.5">
                {violations.map((v, i) => (
                  <li key={i} className="text-xs text-red-900 flex flex-wrap items-baseline justify-between gap-2">
                    <span>
                      <span className="font-mono font-bold">[{v.rule_id}]</span>{' '}
                      {v.calculation || v.reason_code || 'Batasan tidak terpenuhi.'}
                    </span>
                    {v.source_ids.length > 0 && (
                      <button
                        type="button"
                        onClick={() => openSourcesModal(`Sumber Bukti Pelanggaran ${v.rule_id}`, v.source_ids)}
                        className="inline-flex items-center gap-1 text-[11px] font-semibold text-[#0F766E] hover:underline cursor-pointer"
                      >
                        <BookOpen className="w-3 h-3" />
                        Sumber ({v.source_ids.length})
                      </button>
                    )}
                  </li>
                ))}
              </ul>
            </div>
          )}

          {missingInformation.length > 0 && (
            <div className="rounded-lg bg-[#FFFBEB] border border-amber-200 p-3">
              <div className="text-xs font-bold text-[#B45309] mb-1.5">
                Informasi Belum Diketahui / Perlu Verifikasi ({missingInformation.length})
              </div>
              <ul className="space-y-1">
                {missingInformation.map((m, i) => (
                  <li key={i} className="text-xs text-amber-950">
                    <span className="font-mono font-semibold">
                      {m.reference || m.object || '-'} [{m.field || m.attribute || '-'}]
                    </span>
                    : {m.reason || m.message || 'Perlu verifikasi.'}
                  </li>
                ))}
              </ul>
            </div>
          )}

          <div>
            <div className="flex flex-wrap items-center justify-between gap-2 mb-2">
              <span className="text-xs font-semibold text-slate-700">
                Rincian Pemeriksaan Aturan ({filteredChecks.length})
              </span>
              <div className="inline-flex rounded-lg border border-slate-200 p-0.5 bg-slate-50 text-[11px]">
                {(['all', 'fail', 'unknown', 'pass'] as const).map((tab) => (
                  <button
                    key={tab}
                    type="button"
                    onClick={() => setOutcomeFilter(tab)}
                    className={`px-2 py-1 rounded-md font-semibold transition-colors cursor-pointer ${
                      outcomeFilter === tab
                        ? 'bg-[#0F766E] text-white'
                        : 'text-slate-600 hover:text-slate-900'
                    }`}
                  >
                    {tab === 'all'
                      ? 'Semua'
                      : tab === 'fail'
                        ? `Gagal (${failCount})`
                        : tab === 'unknown'
                          ? `Belum Pasti (${unkCount})`
                          : `Lulus (${passCount})`}
                  </button>
                ))}
              </div>
            </div>

            <div className="max-h-64 overflow-y-auto divide-y divide-slate-100 border border-slate-200 rounded-lg">
              {filteredChecks.map((chk, idx) => {
                const Icon =
                  chk.outcome === 'pass'
                    ? CheckCircle2
                    : chk.outcome === 'fail'
                      ? XCircle
                      : HelpCircle
                const iconCls =
                  chk.outcome === 'pass'
                    ? 'text-[#059669]'
                    : chk.outcome === 'fail'
                      ? 'text-[#DC2626]'
                      : 'text-[#D97706]'
                return (
                  <div
                    key={`${chk.rule_id}-${idx}`}
                    className="px-3 py-2 flex items-start justify-between gap-3 text-xs hover:bg-slate-50"
                  >
                    <div className="flex items-start gap-2 min-w-0">
                      <Icon className={`w-3.5 h-3.5 mt-0.5 shrink-0 ${iconCls}`} aria-hidden="true" />
                      <div className="min-w-0">
                        <span className="font-mono font-bold text-ink">[{chk.rule_id}]</span>{' '}
                        <span className="text-slate-700">{chk.calculation || chk.reason_code}</span>
                        {chk.references.length > 0 && (
                          <div className="mt-0.5 font-mono text-[10px] text-slate-500 break-all">
                            Fakta: {chk.references.join(', ')}
                          </div>
                        )}
                      </div>
                    </div>
                    {chk.source_ids.length > 0 && (
                      <button
                        type="button"
                        onClick={() => openSourcesModal(`Sumber Fakta Aturan ${chk.rule_id}`, chk.source_ids)}
                        className="inline-flex items-center gap-1 text-[11px] font-semibold text-[#0F766E] hover:underline shrink-0 cursor-pointer"
                      >
                        <BookOpen className="w-3 h-3" />
                        <span>{chk.source_ids.length}</span>
                      </button>
                    )}
                  </div>
                )
              })}
            </div>
          </div>
        </div>
      )}
    </div>
  )
}
