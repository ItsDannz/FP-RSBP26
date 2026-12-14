export const CATEGORY_LABELS: Record<string, string> = {
  budaya: 'Budaya & Sejarah',
  edukasi: 'Edukasi',
  alam: 'Alam & Pesisir',
  rekreasi: 'Rekreasi',
  keluarga: 'Keluarga',
  kuliner: 'Kuliner',
  olahraga: 'Olahraga',
}

export const SETTING_LABELS: Record<string, string> = {
  indoor: 'Indoor',
  outdoor: 'Outdoor',
  mixed: 'Campuran (Mixed)',
}

export const PAYMENT_LABELS: Record<string, string> = {
  tunai: 'Tunai',
  qris: 'QRIS',
  kartu_debit: 'Kartu Debit',
  kartu_kredit: 'Kartu Kredit',
  nfc: 'NFC / Tap',
}

export const FACILITY_LABELS: Record<string, string> = {
  akses_kursi_roda: 'Akses Kursi Roda',
  tempat_ibadah: 'Tempat Ibadah',
  ramah_anak: 'Ramah Anak',
  toilet_disabilitas: 'Toilet Disabilitas',
  toilet: 'Toilet Umum',
  wifi: 'Wi-Fi',
  gazebo: 'Gazebo',
  anjungan: 'Anjungan',
  kolam_renang: 'Kolam Renang',
  ruang_ganti: 'Ruang Ganti',
  jalur_landai_disabilitas: 'Jalur Landai Disabilitas',
  tactile_paving: 'Tactile Paving',
  taman_sensorik: 'Taman Sensorik',
}

export const VISITOR_CATEGORY_LABELS: Record<string, string> = {
  wni_dewasa: 'WNI Dewasa',
  wni_anak: 'WNI Anak',
  wni_umum: 'WNI Umum',
  umum: 'Umum',
  pelajar: 'Pelajar / Mahasiswa',
  wna: 'WNA',
  wna_dewasa: 'WNA Dewasa',
  wna_anak: 'WNA Anak',
}

export const SOURCE_KIND_LABELS: Record<string, { label: string; badgeClass: string }> = {
  resmi: { label: 'Sumber Resmi', badgeClass: 'bg-emerald-50 text-emerald-700 border-emerald-200' },
  komunitas: { label: 'Komunitas / Media', badgeClass: 'bg-sky-50 text-sky-700 border-sky-200' },
  estimasi: { label: 'Estimasi Rute (OSRM)', badgeClass: 'bg-teal-50 text-teal-700 border-teal-200' },
  asumsi: { label: 'Kebijakan / Asumsi Eksplisit', badgeClass: 'bg-amber-50 text-amber-700 border-amber-200' },
  simulasi: { label: 'Simulasi', badgeClass: 'bg-slate-100 text-slate-700 border-slate-200' },
}

export interface RuleDocItem {
  id: string
  title: string
  category: 'struktur' | 'biaya' | 'waktu' | 'kondisi' | 'keputusan'
  summary: string
}

export const RULES_DOCS: RuleDocItem[] = [
  {
    id: 'R01',
    title: 'Struktur Paket & Kategori Wajib',
    category: 'struktur',
    summary:
      'Kandidat memuat tepat 2 atau 3 destinasi berbeda dari KB. Memeriksa cakupan required_categories dan distinct_category_assignment bila diminta.',
  },
  {
    id: 'R02',
    title: 'Pemilihan Tarif Tiket Berbasis Periode & Syarat',
    category: 'biaya',
    summary:
      'Memilih tarif berdasarkan prioritas tanggal spesifik > hari mingguan > rentang berlaku, kategori wisatawan, dan condition_evidence. Harga konflik tetap unknown.',
  },
  {
    id: 'R03',
    title: 'Batas Anggaran Total & Per Orang',
    category: 'biaya',
    summary:
      'Total tiket seluruh wisatawan <= budget_total_tickets_rp; memeriksa max_ticket_per_person_rp dan max_total_per_person_rp tanpa membagi rata secara sembarang.',
  },
  {
    id: 'R04',
    title: 'Jadwal & Pemilihan Sesi Operasional',
    category: 'waktu',
    summary:
      'Untuk tiap sesi: mulai = max(tiba, buka), selesai = mulai + durasi, tunggu = mulai - tiba. Memilih sesi paling awal yang muat (selesai <= tutup).',
  },
  {
    id: 'R05',
    title: 'Waktu Perjalanan Berarah Antar-Lokasi (OSRM)',
    category: 'waktu',
    summary:
      'Menghitung perjalanan berarah mobil dari titik awal -> Destinasi 1 -> ... -> titik akhir. Rute unreachable menggugurkan kandidat; unknown meminta verifikasi.',
  },
  {
    id: 'R06',
    title: 'Batas Jam Pulang, Antar-Destinasi & Durasi',
    category: 'waktu',
    summary:
      'Tiba di titik akhir <= deadline_min; durasi perjalanan antar-destinasi <= max_interdestination_travel_min; durasi kunjungan <= max_visit_duration_min.',
  },
  {
    id: 'R07',
    title: 'Fasilitas Wajib & Irisan Metode Pembayaran',
    category: 'kondisi',
    summary:
      'Semua required_facilities harus true (false = gagal, null = layak_bersyarat). Metode pembayaran harus beririsan antara pengguna dan destinasi.',
  },
  {
    id: 'R08',
    title: 'Adaptasi Kondisi Cuaca',
    category: 'kondisi',
    summary:
      'Jika weather=hujan dan avoid_outdoor_when_raining=true, setting=outdoor ditolak; setting=mixed atau null menjadi belum pasti.',
  },
  {
    id: 'R09',
    title: 'Klasifikasi Keputusan 4 Tingkat',
    category: 'keputusan',
    summary:
      'Ada pelanggaran terbukti -> tidak_layak; tanpa pelanggaran tapi fasilitas wajib null -> layak_bersyarat; data wajib lain null -> belum_dapat_dipastikan; semua terbukti -> layak.',
  },
  {
    id: 'R10',
    title: 'Kebijakan Peringkat Paket (Prolog)',
    category: 'keputusan',
    summary:
      'Urutan prioritas: (1) kategori minat berbeda terbanyak -> (2) fasilitas diinginkan true terbanyak -> (3) total tiket termurah -> (4) jam tiba akhir terawal -> (5) ID.',
  },
  {
    id: 'R11',
    title: 'Jejak Penjelasan & Provenance',
    category: 'keputusan',
    summary:
      'Setiap keputusan menyertakan ID aturan, ID fakta, nilai perhitungan, pelanggaran, informasi kurang, dan source_ids. Skor tidak dapat membatalkan pelanggaran.',
  },
  {
    id: 'R12',
    title: 'Penanganan Konflik & Usulan Perubahan',
    category: 'keputusan',
    summary:
      'Saat 0 paket layak, sistem melaporkan pelanggaran konkret dan menawarkan usulan perubahan berstatus usulan_belum_dievaluasi tanpa mengubah permintaan otomatis.',
  },
]

export function getCategoryLabel(cat: string): string {
  return CATEGORY_LABELS[cat] ?? cat
}

export function getFacilityLabel(fac: string): string {
  return FACILITY_LABELS[fac] ?? fac.replace(/_/g, ' ')
}

export function getPaymentLabel(pm: string): string {
  return PAYMENT_LABELS[pm] ?? pm.replace(/_/g, ' ')
}

export function getVisitorCategoryLabel(vcat: string): string {
  return VISITOR_CATEGORY_LABELS[vcat] ?? vcat
}
