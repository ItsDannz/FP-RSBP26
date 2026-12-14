import type { WarningItem } from './kb'
import type { RequestPayload } from './request'

export type CandidateStatus =
  | 'layak'
  | 'layak_bersyarat'
  | 'belum_dapat_dipastikan'
  | 'tidak_layak'

export interface LegItem {
  origin_id: string
  destination_id: string
  duration_min: number | null
  travel_fact_id?: string | null
}

export interface VisitItem {
  destination_id: string
  arrival_min?: number | null
  wait_min?: number | null
  start_min?: number | null
  end_min?: number | null
  schedule_id?: string | null
  ticket_subtotal_rp?: number | null
}

export interface CheckItem {
  rule_id: string
  outcome: 'pass' | 'fail' | 'unknown'
  calculation?: string | null
  reason_code?: string | null
  references: string[]
  source_ids: string[]
  missing_information?: MissingInfoItem[]
}

export interface MissingInfoItem {
  reference?: string
  field?: string
  reason?: string
  object?: string
  attribute?: string
  message?: string
}

export interface RegistrationNoteItem {
  destination_id: string
  tariff_id: string
  note: string
  status?: string
  source_ids?: string[]
}

export interface PreferredFacilityNote {
  destination_id: string
  facility: string
  state: boolean | null
}

export interface CandidateResult {
  request_id: string
  route: string[]
  status: CandidateStatus
  ticket_total_rp: number | null
  finish_min: number | null
  preference_score: number | null
  preferred_facility_score: number | null
  visits: VisitItem[]
  legs: LegItem[]
  checks: CheckItem[]
  violations: CheckItem[]
  missing_information: MissingInfoItem[]
  registration_notes?: RegistrationNoteItem[]
  preferred_facility_notes?: PreferredFacilityNote[]
}

export interface RankingExplanation {
  rule_id: string
  route: string[]
  compared_to: string[]
  criterion: string
  difference?: number | null
  message: string
  scope?: string
}

export interface FailureGroupRow {
  rule_id: string
  reason_code: string | null
  message: string
  candidate_count: number
  references: string[]
  source_ids: string[]
  sample_routes: string[][]
}

export interface MissingGroupRow {
  reference: string
  field: string
  reason: string
  candidate_count: number
  sample_routes: string[][]
}

export interface SuggestionGroupRow {
  action: string
  rule_id: string | null
  value: number | string | null
  message: string | null
  status: string
  scope?: string | null
  candidate_count: number
  sample_routes: string[][]
}

export interface PlanReportResponse {
  schema_version: string
  request_id: string
  dataset_kind: string
  request: RequestPayload
  total_candidates: number
  evaluated_count: number
  search_complete: boolean
  search_status: string
  selection_strategy: string
  prefiltered_destinations: string[]
  ranking_complete: boolean
  conditional_ranking_complete?: boolean | null
  counts: {
    ranked_feasible: number
    unranked_feasible: number
    conditional_feasible: number
    uncertain: number
    infeasible: number
  }
  ranked_feasible: CandidateResult[]
  unranked_feasible: CandidateResult[]
  conditional_feasible: CandidateResult[]
  uncertain: CandidateResult[]
  infeasible: CandidateResult[]
  ranking_explanations: RankingExplanation[]
  conditional_ranking_explanations: RankingExplanation[]
  failure_summary_grouped: FailureGroupRow[]
  missing_information_summary: {
    uncertain: MissingGroupRow[]
    conditional: MissingGroupRow[]
    infeasible: MissingGroupRow[]
  }
  conflict_summary: {
    violated_rules_grouped: FailureGroupRow[]
    proposals_grouped: SuggestionGroupRow[]
    proposals: Array<Record<string, unknown>>
  } | null
  suggestions_grouped: SuggestionGroupRow[]
  suggestions: Array<Record<string, unknown>>
  data_warnings: WarningItem[]
  request_warnings: WarningItem[]
}

export interface FilterDestinationItem {
  destination_id: string
  status: CandidateStatus
  mode: string
  scope: string
  schedule_id?: string | null
  schedule_status?: string | null
  ticket_total_rp: number | null
  windows?: Array<{ open_min: number; close_min: number }>
  visit?: VisitItem | null
  checks: CheckItem[]
  violations: CheckItem[]
  missing_information: MissingInfoItem[]
  registration_notes?: RegistrationNoteItem[]
  preferred_facility_notes?: PreferredFacilityNote[]
}

export interface FilterDestinationsResponse {
  schema_version: string
  request_id: string
  dataset_kind: string
  scope: string
  mode: 'auto' | 'schedule' | 'visit'
  categories: string[]
  request: RequestPayload
  counts: {
    matched: number
    conditional: number
    uncertain: number
    infeasible: number
  }
  matched: FilterDestinationItem[]
  conditional: FilterDestinationItem[]
  uncertain: FilterDestinationItem[]
  infeasible: FilterDestinationItem[]
  data_warnings: WarningItem[]
  request_warnings: WarningItem[]
}

export interface EvaluateRouteResponse {
  schema_version: string
  dataset_kind: string
  request: RequestPayload
  result: CandidateResult
  data_warnings: WarningItem[]
  request_warnings: WarningItem[]
}
