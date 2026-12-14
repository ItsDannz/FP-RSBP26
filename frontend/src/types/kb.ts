export type FacilityState = boolean | null

export interface SourceRecord {
  id: string
  kind: 'resmi' | 'komunitas' | 'estimasi' | 'asumsi' | 'simulasi' | string
  url?: string | null
  retrieved_at?: string | null
  verification_status?: string | null
  notes?: string | null
  local_file?: string | null
  sha256?: string | null
}

export interface LocationRecord {
  id: string
  name: string
  latitude: number | null
  longitude: number | null
  is_hub?: boolean
  hub_category?: string | null
  area?: string | null
  coordinate_type?: string | null
  access_point_verified?: boolean | null
  coordinate_notes?: string | null
  source_ids?: string[]
}

export interface TariffSummary {
  min_rp: number | null
  max_rp: number | null
  has_null_tariff: boolean
  visitor_categories: string[]
  registration_notes: string[]
}

export interface DestinationSummary {
  id: string
  name: string
  location_id: string
  address?: string | null
  categories: string[]
  setting: 'indoor' | 'outdoor' | 'mixed' | null
  facilities: Record<string, FacilityState>
  payment_methods: string[]
  payment_methods_complete: boolean | null
  description?: string | null
  source_ids: string[]
  field_sources: Record<string, string[]>
  activity_type?: string | null
  returns_to_start?: boolean | null
  published_hours?: string | null
  visit_requirements?: string[]
  visit_notes?: string[]
  permanently_closed: boolean
  schedule_slot_count: number
  default_duration_min: number | null
  default_duration_basis: string | null
  tariff_summary: TariffSummary
}

export interface ScheduleWindow {
  open_min: number
  close_min: number
}

export interface ScheduleRecord {
  id: string
  destination_id: string
  date: string | null
  day_of_week: string | null
  valid_from: string | null
  valid_until: string | null
  status: 'open' | 'closed' | null
  windows: ScheduleWindow[]
  complete: boolean | null
  source_ids: string[]
  status_basis?: string | null
  ticket_sales_status?: string | null
}

export interface TariffRecord {
  id: string
  destination_id: string
  visitor_category: string
  date: string | null
  day_of_week: string | null
  valid_from: string | null
  valid_until: string | null
  amount_rp: number | null
  conditions: string[]
  registration_notes: string[]
  source_ids: string[]
}

export interface WarningItem {
  code: string
  references: string[]
  message: string
}

export interface KBMetadataResponse {
  schema_version: string
  dataset_kind: string
  metadata: {
    updated_at?: string
    verified_period?: { from?: string; until?: string }
    schedule_window?: { from?: string; to?: string; days?: number; crawled_at?: string }
    notes?: string
    [key: string]: unknown
  }
  counts: {
    sources: number
    locations: number
    destinations: number
    schedules: number
    tariffs: number
    travel_times: number
  }
  completeness: {
    dataset_kind: string
    counts: Record<string, number>
    unknown_tariff_ids: string[]
    unknown_travel_time_ids: string[]
    unknown_facilities: string[]
    unverified_coordinate_location_ids: string[]
    unverified_access_point_location_ids: string[]
    coordinate_collisions: string[][]
  }
  permanently_closed_ids: string[]
  data_warnings: WarningItem[]
  taxonomies: {
    categories: string[]
    settings: Array<'indoor' | 'outdoor' | 'mixed'>
    payment_methods: string[]
    primary_facilities: string[]
    facilities: string[]
    visitor_categories: string[]
  }
  locations: LocationRecord[]
  hub_locations: LocationRecord[]
  destinations: DestinationSummary[]
  sources: Record<string, SourceRecord>
  default_request: import('./request').RequestPayload
}

export interface DestinationDetailResponse {
  destination: DestinationSummary
  location: LocationRecord | null
  schedules: ScheduleRecord[]
  tariffs: TariffRecord[]
  sources: Record<string, SourceRecord>
}
