export interface VisitorCountEntry {
  visitor_category: string
  count: number
  tariff_categories?: Record<string, string>
  condition_evidence?: Record<string, boolean | null>
}

export interface VisitDurationEntry {
  destination_id: string
  duration_min: number | null
  basis?: string
}

export interface RequestPayload {
  schema_version: '0.1'
  request_id: string
  date: string
  start_location_id: string
  end_location_id: string
  departure_min: number
  deadline_min: number
  destination_count: number
  mode: string
  visitor_counts: VisitorCountEntry[]
  available_payment_methods: string[]
  budget_total_tickets_rp: number
  preferred_categories: string[]
  required_categories: string[]
  distinct_category_assignment: boolean
  required_facilities: string[]
  preferred_facilities?: string[]
  max_ticket_per_person_rp: number | null
  max_total_per_person_rp?: number | null
  max_interdestination_travel_min: number | null
  max_visit_duration_min: number | null
  weather: 'cerah' | 'hujan' | 'unknown' | null
  avoid_outdoor_when_raining: boolean
  maximize_schedule?: boolean
  maximize_destinations?: boolean
  visit_durations: VisitDurationEntry[]
}

export interface PresetItem {
  id: string
  code: string
  title: string
  description: string
  recommended_page: 'planner' | 'explore' | 'evaluate'
  filter_categories: string[]
  filter_mode: 'auto' | 'schedule' | 'visit'
  max_candidates?: number | null
  request: RequestPayload
}
