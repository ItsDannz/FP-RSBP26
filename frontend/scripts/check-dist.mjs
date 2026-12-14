import { existsSync, readFileSync } from 'node:fs'
import { resolve } from 'node:path'

const root = resolve(import.meta.dirname, '..')
const index = resolve(root, 'dist/index.html')
if (!existsSync(index)) throw new Error('dist/index.html belum ada; jalankan npm run build')
const html = readFileSync(index, 'utf8')
if (!html.includes('id="root"')) throw new Error('root mount tidak ditemukan di dist/index.html')
const assets = [...html.matchAll(/(?:src|href)="(\/assets\/[^"]+)"/g)].map((match) => match[1])
if (assets.length === 0) throw new Error('tidak ada asset /assets di dist/index.html')
for (const asset of assets) {
  const file = resolve(root, 'dist', asset.replace(/^\//, ''))
  if (!existsSync(file)) throw new Error(`asset tidak ditemukan: ${asset}`)
}
console.log(`Frontend dist OK: ${assets.length} asset utama`)
