export function formatMinutes(minutes: number | null | undefined): string {
  if (typeof minutes !== 'number' || Number.isNaN(minutes)) {
    return 'Belum diketahui'
  }
  const h = Math.floor(minutes / 60)
  const m = minutes % 60
  return `${String(h).padStart(2, '0')}.${String(m).padStart(2, '0')}`
}

export function minutesToTimeInput(minutes: number): string {
  const h = Math.floor(Math.max(0, Math.min(1439, minutes)) / 60)
  const m = Math.max(0, Math.min(1439, minutes)) % 60
  return `${String(h).padStart(2, '0')}:${String(m).padStart(2, '0')}`
}

export function timeInputToMinutes(value: string): number {
  const [hStr, mStr] = value.split(':')
  const h = Number.parseInt(hStr || '0', 10)
  const m = Number.parseInt(mStr || '0', 10)
  if (Number.isNaN(h) || Number.isNaN(m)) return 0
  return Math.max(0, Math.min(1439, h * 60 + m))
}

export function formatRupiah(amount: number | null | undefined, { zeroAsFree = false } = {}): string {
  if (typeof amount !== 'number' || Number.isNaN(amount)) {
    return 'Belum diketahui'
  }
  if (amount === 0 && zeroAsFree) {
    return 'Gratis (Rp0)'
  }
  return `Rp${amount.toLocaleString('id-ID')}`
}

export function formatTariffRange(minRp: number | null, maxRp: number | null, hasNull: boolean): string {
  if (minRp === null && maxRp === null) {
    return 'Tarif belum diketahui'
  }
  if (minRp === 0 && maxRp === 0 && !hasNull) {
    return 'Gratis (Rp0)'
  }
  if (minRp === maxRp && minRp !== null) {
    return `${formatRupiah(minRp)}${hasNull ? '+' : ''}`
  }
  return `${formatRupiah(minRp)} – ${formatRupiah(maxRp)}`
}

export function formatSearchStatus(status: string): {
  label: string
  tone: 'feasible' | 'conditional' | 'uncertain' | 'infeasible'
  incomplete: boolean
} {
  const incomplete = status.includes('pencarian_belum_lengkap')
  if (status.startsWith('layak_bersyarat')) {
    return {
      label: incomplete ? 'Layak Bersyarat (Pencarian Dibatasi)' : 'Layak Bersyarat Ditemukan',
      tone: 'conditional',
      incomplete,
    }
  }
  if (status.startsWith('layak_ditemukan') || status === 'ditemukan_paket_layak') {
    return {
      label: incomplete ? 'Paket Layak Ditemukan (Pencarian Dibatasi)' : 'Paket Layak Ditemukan',
      tone: 'feasible',
      incomplete,
    }
  }
  if (status === 'belum_dapat_dipastikan' || status === 'pencarian_belum_lengkap') {
    return {
      label: status === 'pencarian_belum_lengkap' ? 'Pencarian Belum Lengkap' : 'Belum Dapat Dipastikan',
      tone: 'uncertain',
      incomplete,
    }
  }
  return {
    label: 'Tidak Ada Paket Layak',
    tone: 'infeasible',
    incomplete,
  }
}
