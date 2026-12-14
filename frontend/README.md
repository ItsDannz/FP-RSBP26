# Frontend Web — SurabayaTrip

Antarmuka web untuk **SurabayaTrip (Tourism Knowledge Recommender)** yang dibangun dengan React 18, TypeScript, Vite, Tailwind CSS, dan Leaflet, terhubung langsung ke backend FastAPI (`api/`) dan mesin penalaran SWI-Prolog (`kb/`).

---

## Prasyarat

- **Node.js** versi 18 atau 20+ (sudah termasuk `npm`)
- **Backend API Python + SWI-Prolog** dari folder root proyek (`api/requirements-api.txt` & `swipl`)

---

## 1. Instalasi Dependensi Frontend

Jalankan dari folder `frontend/`:

```bash
cd frontend
npm install
```

> **Catatan Git:** Folder `node_modules/` bersifat lokal dan dapat dibuat ulang kapan saja dengan `npm install`, jadi pastikan `node_modules/` tetap masuk di `.gitignore` dan tidak di-push ke GitHub.

---

## 2. Cara Menjalankan Mode Development (Hot Reload)

Mode development membutuhkan **2 terminal** agar perubahan UI langsung terlihat secara *live* sementara permintaan `/api/*` diteruskan oleh Vite proxy (`vite.config.ts`) ke backend:

1. **Terminal 1 — Jalankan Backend FastAPI** *(dari folder root proyek)*:
   ```bash
   python -m uvicorn api.main:app --host 127.0.0.1 --port 8000 --reload
   ```
   *(Di Linux/macOS gunakan `python3` bila `python` belum mengarah ke Python 3.)*

2. **Terminal 2 — Jalankan Dev Server Frontend** *(dari folder `frontend/`)*:
   ```bash
   cd frontend
   npm run dev
   ```

3. Buka browser di: **`http://localhost:5173`**

---

## 3. Cara Build & Menjalankan Mode Produksi

Pada mode produksi, Vite mengompilasi aplikasi ke folder `frontend/dist/`, dan server FastAPI (`api/main.py`) otomatis menyajikan folder `frontend/dist/` pada alamat utama (`/`).

1. **Build bundle produksi** *(dari folder `frontend/`)*:
   ```bash
   cd frontend
   npm run build
   ```
   Perintah ini menjalankan `tsc && vite build` dan memperbarui `frontend/dist/`.

2. **Jalankan satu server FastAPI** *(dari folder root proyek)*:
   ```bash
   python -m uvicorn api.main:app --host 127.0.0.1 --port 8000
   ```

3. Buka browser di: **`http://127.0.0.1:8000`**

*(Untuk menguji hasil build secara terpisah dari FastAPI, tersedia juga perintah `npm run preview` pada `package.json`.)*

---

## 4. Struktur Source Code (`frontend/src/`)

- `App.tsx` & `main.tsx` — Entry point aplikasi, navigasi halaman, dan `ErrorBoundary`.
- `pages/`
  - `PlannerPage.tsx` — Perencana paket wisata (`2–6` & mode `6+` destinasi, opsi *Maksimalkan Jadwal*, lokasi awal/pulang dengan GPS terdekat, hasil split-view & paginasi).
  - `ExplorePage.tsx` — Jelajah 80 destinasi Surabaya (tampilan daftar & peta, filter, tambah ke rencana).
  - `EvaluateRoutePage.tsx` — Evaluasi dan susun urutan rute pilihan sendiri (`2–12` destinasi).
  - `AdminTestPage.tsx` — Panel Admin & Uji (runner 8 skenario CQ1–CQ8, inspeksi filter Prolog `schedule`/`visit`, audit KB `R01–R12` & 350 sumber).
- `components/`
  - `layout/` — `Navbar.tsx`, `StatusPill.tsx`, `ErrorBoundary.tsx`
  - `planner/` — `LocationHubPicker.tsx`, `OptionalDestinationPicker.tsx`, `PackageCard.tsx`, `ItineraryTimeline.tsx` (termasuk unduh PDF), `DestinationDetailDrawer.tsx`
  - `map/` — `SurabayaRouteMap.tsx` (peta interaktif Leaflet)
  - `knowledge/` — `FacilityBadge.tsx`, `RegistrationNotesBanner.tsx`, `RuleExplanationBox.tsx`, `ConflictProposalPanel.tsx`, `WarningsBanner.tsx`, `SourceCitationModal.tsx`
- `context/KnowledgeContext.tsx` — Pengelola cache metadata KB (`/api/kb/metadata`) dan modal sumber referensi.
- `lib/` — Client API (`api.ts`), pemformat waktu/Rupiah (`format.ts`), dan label metadata (`rulesMeta.ts`).
- `types/` — Definisi tipe TypeScript (`kb.ts`, `request.ts`, `response.ts`).
- `styles/tokens.css` & `index.css` — Token warna semantik dan styling Tailwind CSS.
