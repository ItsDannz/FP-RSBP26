import type { DestinationDetailResponse, KBMetadataResponse } from '../types/kb'
import type { PresetItem, RequestPayload } from '../types/request'
import type {
  CandidateResult,
  EvaluateRouteResponse,
  FilterDestinationsResponse,
  PlanReportResponse,
} from '../types/response'

export class ApiError extends Error {
  status: number
  errorType?: string

  constructor(message: string, status: number, errorType?: string) {
    super(message)
    this.status = status
    this.errorType = errorType
  }
}

async function fetchJson<T>(url: string, init?: RequestInit): Promise<T> {
  const res = await fetch(url, {
    headers: { 'Content-Type': 'application/json', ...(init?.headers || {}) },
    ...init,
  })
  const text = await res.text()
  let parsed: unknown = null
  try {
    parsed = text ? JSON.parse(text) : null
  } catch {
    throw new ApiError(`Respons server tidak valid (${res.status}).`, res.status)
  }
  if (!res.ok) {
    const errObj = parsed as { message?: string; detail?: string; error_type?: string } | null
    throw new ApiError(
      errObj?.message || errObj?.detail || `Permintaan gagal dengan status ${res.status}.`,
      res.status,
      errObj?.error_type,
    )
  }
  return parsed as T
}

export function fetchKBMetadata(): Promise<KBMetadataResponse> {
  return fetchJson<KBMetadataResponse>('/api/kb/metadata')
}

export function fetchDestinationDetail(destId: string): Promise<DestinationDetailResponse> {
  return fetchJson<DestinationDetailResponse>(`/api/kb/destinations/${encodeURIComponent(destId)}`)
}

export async function fetchPresets(): Promise<PresetItem[]> {
  const data = await fetchJson<{ presets: PresetItem[] }>('/api/presets')
  return data.presets
}

export function postPlan(
  request: RequestPayload,
  options?: { max_candidates?: number | null; must_include_destinations?: string[] },
): Promise<PlanReportResponse> {
  return fetchJson<PlanReportResponse>('/api/plan', {
    method: 'POST',
    body: JSON.stringify({
      request,
      must_include_destinations: options?.must_include_destinations ?? [],
      max_candidates: options?.max_candidates ?? null,
    }),
  })
}

export interface AdminCQRunRow {
  id: string
  code: string
  title: string
  kind: 'plan_packages' | 'filter_destinations'
  mode: string
  status: string
  counts: Record<string, number>
  evaluated_count: number
  total_candidates: number
  search_complete: boolean
  top_sample: string[]
  warnings_count: number
  duration_ms: number
}

export async function postAdminRunAllCQ(): Promise<AdminCQRunRow[]> {
  const data = await fetchJson<{ results: AdminCQRunRow[] }>('/api/admin/run-all-cq', {
    method: 'POST',
  })
  return data.results
}

export function postFilterDestinations(
  request: RequestPayload,
  categories: string[],
  mode: 'auto' | 'schedule' | 'visit',
): Promise<FilterDestinationsResponse> {
  return fetchJson<FilterDestinationsResponse>('/api/filter-destinations', {
    method: 'POST',
    body: JSON.stringify({ request, categories, mode }),
  })
}

export function postEvaluateRoute(
  request: RequestPayload,
  route: string[],
): Promise<EvaluateRouteResponse> {
  return fetchJson<EvaluateRouteResponse>('/api/evaluate-route', {
    method: 'POST',
    body: JSON.stringify({ request, route }),
  })
}

export async function downloadItineraryPdf(
  request: RequestPayload,
  candidate: CandidateResult,
  packageRank?: number | null,
): Promise<void> {
  const res = await fetch('/api/itinerary-pdf', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({
      request,
      candidate,
      package_rank: typeof packageRank === 'number' ? packageRank : null,
    }),
  })
  if (!res.ok) {
    throw new ApiError('Gagal membuat dokumen PDF rencana perjalanan.', res.status)
  }
  const blob = await res.blob()
  const disposition = res.headers.get('Content-Disposition') || ''
  const match = /filename="([^"]+)"/.exec(disposition)
  const filename =
    match?.[1] || `SurabayaTrip-Itinerary-${request.date}-${candidate.route.length}dest.pdf`
  const url = URL.createObjectURL(blob)
  const link = document.createElement('a')
  link.href = url
  link.download = filename
  document.body.appendChild(link)
  link.click()
  link.remove()
  setTimeout(() => URL.revokeObjectURL(url), 4000)
}
