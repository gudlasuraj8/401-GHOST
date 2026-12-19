# CivicLoop — Android and Flutter Web

**Upgraded version:** See [UPGRADE_NOTES.md](UPGRADE_NOTES.md) for new routes, connected activities, optional AI server setup, limits, and verification steps.

A civic problem-reporting & community-impact app for the **Yugmora hackathon**.
This is a cross-platform **Flutter** app covering the four frontend modules
in the development checklist:

| Module | What it is |
| --- | --- |
| **Accounts** | User registration, profile, city/neighbourhood, category, points, rank, badges, previous activities |
| **Reporting** | Civic problem reporting — categories, photos, description, GPS, AI identify, severity, complaint id, tracking |
| **Dashboard** | User dashboard — identity, points, rank, badges, nearby/major problems, AI actions, quick buttons, events, history, rewards, impact |
| **Map** | Neighbourhood map & hotspots — live map, your location, pins, heatmap, POIs, solved/unsolved, filters, improvement over time |

Core workflows run locally in the browser with demo data. SharedPreferences persists points and activity counters, original illustrative photos use network URLs, and an optional configured server enables AI vision. When the real API lands, replace the
`Mock` getters and `AppState` mutations with HTTP calls — the screens don't
change.

---

## 1. Run it

For Android setup and APK creation, see [ANDROID_SETUP.md](ANDROID_SETUP.md). Use BUILD_ANDROID.bat on Windows to run the build from the correct project folder.

```bash
cd civiloop
flutter pub get
flutter run -d chrome --web-port 8000  # or: flutter build web
```

First screen is **Sign in** if no saved session exists. Select **Create account**,
complete the four registration steps, and enter the dashboard automatically.
Sign out from Profile and use your registered email and password to sign in
again. **Explore demo** opens the original sample account without registration.
Accounts and sessions are saved in this browser only; they do not sync to
other devices. Use a unique demo password, not your real account password.
The bottom bar switches between
Dashboard / Neighbourhood / Report. The top-right icons open **Daily quests**,
**Settings**, and **Profile**; the floating **+Report** button opens the new-report flow.

> The browser asks for **location permission** on the Report and Map screens.
> If you deny it, the app falls back to a simulated fix so the flow still works.

---

## 2. How it's organised (so two people never collide)

```
lib/
├─ main.dart, app.dart          # shell + routes (shared, don't touch mid-sprint)
├─ core/
│  ├─ models/models.dart        # CivicProblem, UserProfile, Severity, ...
│  ├─ mock_data.dart            # the fake dataset both sides read
│  ├─ app_state.dart           # AppState (shared single source of truth)
│  └─ theme.dart                # design tokens
├─ shared/widgets.dart          # StatTile, ProblemRow, BadgeTile, ...
├─ shell/shell.dart             # bottom-nav frame
└─ features/
   ├─ auth/       #  PERSON A
   ├─ dashboard/  #  PERSON A
   ├─ problems/   #  PERSON B
   └─ map/        #  PERSON B
```

Each developer owns a whole `features/` folder and **does not edit the other's
folder or the shared files**. The only shared contract is `core/models` +
`shared/widgets` + the routes in `app.dart` (already wired).

---

## 3. Two-person task split

Each side is a self-contained slice of the checklist. Neither depends on the
other's files to build, and both plug into the already-built `shell`.

### 👤 PERSON A — Identity & the dashboard

**Start by reading:** `core/models/models.dart`, `shared/widgets.dart`,
`core/app_state.dart`.

| # | Task | File to own |
| --- | --- | --- |
| A1 | Login screen | `features/auth/auth_pages.dart` |
| A2 | Registration wizard: details → city/neighbourhood → category → finish | `features/auth/registration_pages.dart` |
| A3 | Profile: name/profile, edit, points, rank, badges/achievements, previous activities | `features/auth/profile_pages.dart` |
| A4 | Dashboard: header w/ name, points, rank, badges | `features/dashboard/dashboard_page.dart` |
| A5 | Dashboard: nearby + major problems, AI-recommended action | same |
| A6 | Dashboard: quick report / waste scan / waste transformation buttons | same |
| A7 | Dashboard: map access, upcoming campaigns, contribution history, previously-reported | same |
| A8 | Dashboard: pending & solved, rewards, environmental impact ring | same |
| A9 | Polishing: consistent spacing, empty states, snackbar feedback | their folder |

**Definition of done (A):** register → edit profile → see points/rank/badges on
the dashboard → tap a nearby problem → review progress → redeem a reward.

### 👤 PERSON B — Reporting & the map

**Start by reading:** `core/models/models.dart`, `core/mock_data.dart`
(the `identifyProblem` AI + `problems` dataset), `shared/widgets.dart`.

| # | Task | File to own |
| --- | --- | --- |
| B1 | Report landing: category shortcuts + "my complaints" tracker | `features/problems/reporting_pages.dart` |
| B2 | New-report wizard: photo capture/upload, description | same |
| B3 | Location: auto-capture GPS, manual pick, record date/time | same |
| B4 | AI: identify problem from the photo + severity | same |
| B5 | Submit → generate unique complaint id → track it on the detail screen | same |
| B6 | Neighbourhood map: live map, your location w/ permission | `features/map/map_page.dart` |
| B7 | Map pins: reported problems, per-category symbols, high-priority highlight, frequently-affected | same |
| B8 | Heatmap of hotspots | same |
| B9 | POIs: waste centres, recycling, events | same |
| B10 | Solved vs unsolved | same |
| B11 | Filters: category / severity / date / neighbourhood | same |
| B12 | "Improvements over time": a small trend widget in the map header | same |
| B13 | Polishing: hover/tap states, legend, loading shimmer | their folder |

**Definition of done (B):** start a new report → pick category → add a photo →
capture GPS → run the AI identify → submit (gets an id) → open the map → see
the pin, the heatmap, the POIs → filter by category/severity → reopen the
complaint and mark it solved.

---

## 4. The two-person workflow (no merge pain)

1. **Day 0 (together, 30 min):** each clones the repo, runs `flutter pub get`,
   confirms `flutter run -d chrome --web-port 8000` shows the sign-in screen (or restores a saved session). Agree that the shared
   files (`core/*`, `shared/*`, `shell/*`, `app.dart` routes) are **read-only**
   for the sprint.
2. **Branch per person:**
   - Person A → `feat/A-identity-dashboard` (owns `features/auth`, `features/dashboard`)
   - Person B → `feat/B-reporting-map` (owns `features/problems`, `features/map`)
   They never touch the same files.
3. **Work in parallel.** The only hand-off points are already in the shared
   layer: A's dashboard links to `/report/new` and `/map`; B's report links
   back to `/report/detail`. Those routes are fixed — both sides just implement
   the target widget.
4. **Integrate:** when both sides are done, `git merge` each branch into
   `main`. Because the folders are disjoint, the merge is clean. Run
   `flutter analyze` and `flutter run -d chrome --web-port 8000` to confirm.

**Sync checkpoint (Day 2):** 15 min standup — swap one screen each, confirm the
cross-links (A's "open map", B's "track complaint") still navigate correctly.

---

## 5. Swapping in the real backend later

- `Mock.*` → replace the static getters with `http`/`dio` calls.
- `AppState.addProblem` / `toggleSolved` → POST to your API.
- `Mock.identifyProblem` → call your vision model endpoint.
- Geolocation already uses `geolocator`; keep it.

The UI is decoupled from all of that, so it keeps working as you wire it up.
