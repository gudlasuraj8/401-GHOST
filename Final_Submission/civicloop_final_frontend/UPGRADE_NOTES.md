# CivicLoop Advanced — upgraded merged project

This is the merged project upgraded with the advanced dashboard and image-rich report design. The previous project is preserved except for the intentionally removed notification service and its references. No earlier ZIP was overwritten. Archived generated files are retained for compatibility with the earlier archive; always run flutter clean before rebuilding. The extra sound asset, tests, notes and prebuilt web files are part of the upgrade.

## Start the application

1. Extract the ZIP, open the **inner `civiloop` folder** (the one that contains `pubspec.yaml`) in VS Code.
2. In the VS Code terminal, run `dir` and confirm `pubspec.yaml` is listed.
3. With a current stable Flutter SDK and Chrome installed, run:

```powershell
flutter clean
flutter pub get
flutter run -d chrome
```

The original archive contained platform-specific build outputs and machine-specific Dart cache files. The clean step is mandatory before the first run on another machine. Flutter regenerates them.

## Open the prebuilt web app (no Flutter SDK necessary)

If Python is installed, open the terminal inside the inner `civiloop` folder and run:

```powershell
python -m http.server 8000 --directory build/web
```

Open **http://localhost:8000** in Chrome. Stop the server with Ctrl+C. Do not double-click index.html; Flutter Web requires an HTTP server. The prebuilt output is compiled JavaScript with a bundled renderer. The illustrative remote photos still require Internet access; their colour/icon fallbacks render offline.

## Authentication correction

- **Login:** starts on first launch, validates email and password, rejects
  incorrect credentials, uses a loading state and opens the dashboard only
  after successful login. The Explore demo button preserves the sample account.
- **Registration:** four validated steps, including name, email, password and
  confirmation, city/neighbourhood, user category and review. Duplicate email
  addresses are rejected case-insensitively. Successful registration signs in
  and opens the dashboard.
- **Persistence:** the browser stores registered profile details, a random-salted
  PBKDF2-HMAC-SHA256 password verifier (120,000 iterations), and a local session.
  Passwords are not saved as plaintext. Account-specific points, XP, quests and
  activity counters are separate from the demo account.
- **Profile/logout:** profile edits persist for registered accounts. Sign out
  clears the local session and recreates the application navigator. Refreshing
  restores a saved session. Clearing activity in Settings does not delete
  registered credentials or another account's activity.
- **Scope:** this is local demo authentication rather than a trusted server-side
  authentication system. Accounts work on the same browser and site origin,
  and disappear if browser site data is deleted. No cross-device login,
  email verification, password recovery or production security boundary is
  provided. Use a unique demo password. Use a real auth backend for deployment.
  For repeated local runs, keep the same host and port (e.g.
  `flutter run -d chrome --web-port 8000`).

## Interface cleanup

- Removed the dashboard's notification feed and header bell, together with the notification service, sample records, read-state tracking and point-award notification creation.
- Removed visible checklist identifiers from headings and status summaries, including the report and profile screens. Functional counts, points, XP, ranks, dates, and report IDs remain.
- Retained existing foreground feedback (for example, form errors and quest-completion snackbars), the sound settings and all connected features.

## Connected features

- Dashboard: original image-rich problem cards, event cards, reward imagery and image quick actions; bounded card layouts, responsive content, buttons for quests, impact, scanner, transformation and map.
- Reporting: original visual category cards, actual selected photo previews (session only), real GPS when permitted and manual coordinates. The Identify button calls AiProblemDetector instead of the old direct mock call. Reports are local demo data and are not submitted to an authority.
- AI / waste scanning: default is deterministic text-based offline classification, clearly labelled. No API key or backend is bundled. A configured server receives text and optional selected photo on explicit Identify action, with a timeout and graceful text fallback.
- Waste scanner: camera/gallery, actual preview, waste classification and next-step reuse ideas. Successful distinct scans update activity counters and points.
- Transformation: material selection, illustrated ideas, save and mark completed with locally recorded XP.
- Daily quests: three date-seeded tasks, progress from actual in-app actions, single claim per quest per calendar day, streak, XP and points. Report submission, scans, RSVP, mark-solved, copy invitation, and distinct schematic map pin views count towards the respective quests. Points and XP survive browser refresh if local storage is available.
- Environmental impact: activity counts and a computed dashboard score. Emissions, waste and tree-equivalent figures are **illustrative estimates**, not measured outcomes.
- Settings: theme mode and skin, sound switch and volume, local data management, share invitation; bundled short feedback sound.
- Map: schematic demo map only; coordinates in this visualization are illustrative, not real geographic routing.

## Optional vision backend

```powershell
flutter run -d chrome --dart-define=CIVICLOOP_API_URL=https://your-api.example
```

Replace the example with your own HTTPS server. Configure CORS to allow the web application's origin. The app sends JSON to:

- POST `/ai/identify` — `keyword`, `hint`, optional `image_base64`; response includes `category`, `severity`, `confidence` (0–1), `note`.
- POST `/waste/scan` — `keyword`, optional `image_base64`; response includes `type`, `image`, `recyclable`, `compostable`, `decomposition`, `suggestion`, `composition`.

Use a trusted backend and do not embed private API keys in the browser. Without this server, images are displayed locally but are not evaluated by a vision model.

## Verification (performed)

- Flutter SDK 3.35.7, Dart 3.9.2.
- Package resolution succeeded; the included lockfile matches the tested SDK dependency resolution.
- Dart grammar check and Flutter analyzer: no Dart syntax errors or analyzer errors. Analyzer reported non-blocking warnings and informational lints, primarily deprecations and unused legacy helpers. These do not prevent the web build.
- Five feature regression tests passed: civic problem and waste description estimates, unique quest claims, points/XP persistence, and impact counters.
- Widget navigation smoke test passed: dashboard, profile, reporting, quests, impact, waste scanner, transformation, new report, and settings rendered with no detected Flutter exceptions; the notification bell/feed and module labels are absent at a desktop-size viewport.
- Three authentication tests passed (nine tests passed in total): account records and password verification, duplicate detection, scoped progress, actual preferences writes, session restore, profile edits, and full registration/login/logout widget flow.
- Production JavaScript web compilation succeeded. The prebuilt output is in `build/web`.
- Live browser execution could not be performed because the local Chromium executable was unavailable; the authentication UI and navigation were tested with Flutter widget tests. This is not a claim of live browser, live AI backend, GPS permission, or complete end-to-end acceptance testing.

To repeat on your machine:

```powershell
flutter clean
flutter pub get
flutter analyze --no-fatal-infos --no-fatal-warnings
flutter test
flutter build web --no-web-resources-cdn
```

Images use the original project's illustrative remote photo URLs with visual fallbacks. Offline classification, local state, and controls do not require those images to load. This project remains a demo; it is not a deployed government reporting system or a connected authentication backend.
