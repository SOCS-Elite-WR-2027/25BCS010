# IMPLEMENTATION_PLAN.md — GeoGlobeKids (Flutter)

## 1) Goal (restated)

**Statement:** Build GeoGlobeKids, a Flutter mobile app that helps children learn world geography through an interactive globe, country discovery, quizzes, and a collectible passport.  
**Outcome:** When the app opens, a child can spin/browse an interactive globe, tap a country to learn fun facts (capital, language, greeting, landmark, animal, food), take a quiz, earn passport stamps for visited countries, and plan a simple trip. Progress feels rewarding and works offline. The app runs on Chrome now (no Android SDK on this machine) and is structured so APK/AAB can be built later on a machine with Android SDK.

**Confirmed constraints (must hold in every milestone):**
- **Project is GeoGlobeKids** (not Absentee List). Existing `Source-Code/` GeoGlobeKids code is the base; do not replace it with a different app.
- **No Android SDK here** → develop/verify on **Chrome only** for now (`flutter run -d chrome --web-port=8080`). APK/AAB build is deferred to a machine with Android SDK (Step 5 build commands documented but executed later).
- Offline-first, kid-friendly UI, no login.

## 2) Screens (one line each) + bottom navigation

**Bottom navigation (4 destinations):** (already present in code; refine/preserve)
| Nav item | Icon | Screen | One-line purpose |
|---|---|---|---|
| Explore | `public` | Explore / Home | Shows welcome progress banner and an interactive globe; tap a flag/country to preview and open details. |
| Quiz | `quiz` | Quiz | Asks kid-friendly geography questions (flags, capitals, landmarks) and tracks score. |
| Passport | `badge` | Passport | Shows collected country stamps/badges for places the child has visited. |
| Trip | `flight_takeoff` | Trip Planner | Lets the child build a simple “trip” by picking countries to visit next. |

**Additional screens (navigated, not bottom-nav tabs):**
| Screen | One-line purpose |
|---|---|
| Country Detail | Shows a country’s flag, facts (capital, language, greeting, landmark, animal, food, fun fact) and marks it visited/stamped. |

## 3) Data model and local persistence (offline-first)

**Current data model (existing, in code):**
- `Country` (`lib/models/country.dart`): `id`, `name`, `continent`, `flag`, `capital`, `language`, `greeting`, `landmark`, `animal`, `food`, `funFact`, `color`, `lat`, `lng`.
- `kCountries` (`lib/data/countries.dart`): static in-app country catalog (12 countries) with map positions for the globe.
- `AppState` (`lib/state/app_state.dart`, `ChangeNotifier` via `InheritedNotifier`): `visited` ids, `stampIds`, `favoriteIds`, quiz score/total, derived `visitedCount`/`stampCount`/`explorerRank`, actions (`visitCountry`, `toggleFavorite`, `recordQuizAnswer`, `resetQuiz`).

**Persistence (offline-first, to add/confirm):**
- Primary: `shared_preferences` storing a small versioned JSON blob (`geoglobekids_state_v1`) for visited/stamps/favorites/quiz stats (+ selected theme mode). Works on Chrome (localStorage) and Android later.
- Catalog remains bundled in code (`kCountries`); only user progress is persisted.
- Load on startup, save on every mutation (debounced/lightweight). No build_runner/codegen.
- Seed/default: fresh install starts with zero visits/stamps and a friendly “New Explorer” rank.

## 4) Theme and folder-by-folder file structure (`lib/`)

**Theme (Material 3, light + dark):**
- Kid-friendly colorful palette (current primary blue/teal feel) via `ColorScheme.fromSeed` with `useMaterial3: true`.
- Light + dark theme support; theme mode persisted (default system). Large tap targets, rounded cards, readable text.

**Folder-by-folder structure (`Source-Code/lib/`) (current + planned):**
```
lib/
  main.dart                         # App entry (ensure present): loads state, runs GeoGlobeKidsApp
  app.dart (or main.dart)           # MaterialApp + theme + AppStateScope wiring
  models/
    country.dart                    # Country model
  data/
    countries.dart                  # kCountries catalog
    progress_repository.dart         # (M2) shared_preferences load/save for progress
  state/
    app_state.dart                  # AppState + AppStateScope (InheritedNotifier)
  screens/
    home_screen.dart                # Explore tab + bottom nav shell
    country_detail_screen.dart      # Country facts/detail
    quiz_screen.dart                # Quiz
    passport_screen.dart            # Passport/stamps
    trip_screen.dart                # Trip planner
  widgets/
    globe_view.dart                 # Interactive globe/map widget
    (small shared widgets as needed)
  utils/                            # (only if needed; keep minimal)
```

*Tests under `Source-Code/test/` for model/data smoke tests and app-state/progress logic.*

## 5) Milestones (M1–M6, each a small working commit-ready increment)

| Milestone | What it delivers (commit-ready increment) | Screenshot |
|---|---|---|
| **M1 — Runnable app baseline on Chrome** | Ensure app has a working `main.dart` entry + Material 3 theme wiring; confirm Explore/Home runs on Chrome with globe, banner, country list. Fix only what’s needed to run (no feature rewrite). | `assets/screenshots/01-explore-home.png` (Explore screen with globe/banner) |
| **M2 — Persist progress offline** | Add `shared_preferences` repository; persist visited/stamps/favorites/quiz stats across reload; load on startup; keep offline-first behavior. | `assets/screenshots/02-passport-progress.png` (Passport/progress showing persisted stamps) |
| **M3 — Country detail polish & favorites** | Polish Country Detail (clear facts layout, visited/stamp feedback, favorite toggle wired/persisted); smooth navigation from Explore/globe. | `assets/screenshots/03-country-detail.png` (Country detail screen) |
| **M4 — Quiz improvements** | Improve quiz flow (question variety from country data, score/progress feedback, reset/replay, kid-friendly messages) using existing state. | `assets/screenshots/04-quiz.png` (Quiz screen in action) |
| **M5 — Trip planner & explore filters** | Make Trip planner functional (pick countries for a trip, view/remove, simple saved plan) and keep Explore continent filter/globe selection polished. | `assets/screenshots/05-trip-planner.png` (Trip planner screen) |
| **M6 — Dark mode, empty states & final polish** | Light/dark theme toggle (persisted), empty states (no stamps/trip/quiz resets), accessibility/UX polish, stable analyze/test pass; Chrome-only note. | `assets/screenshots/06-dark-mode.png` (app in dark mode) |

**Milestone → screenshot mapping (summary):** M1→`01-explore-home.png`, M2→`02-passport-progress.png`, M3→`03-country-detail.png`, M4→`04-quiz.png`, M5→`05-trip-planner.png`, M6→`06-dark-mode.png`.

## 6) Verification at each milestone

Run from `Source-Code/` (Chrome-only environment):

| Check | Command | Pass criteria |
|---|---|---|
| Static analysis | `flutter analyze` | 0 issues / 0 errors (warnings addressed or explicitly justified). |
| Unit/widget tests | `flutter test` | All tests pass; at minimum model/data smoke tests (M1+) and progress-state tests (M2+). |
| Run (manual) | `flutter run -d chrome --web-port=8080` | App launches, milestone feature works, no runtime crash. |
| Screenshot | PowerShell `CopyFromScreen` capture (Chrome focused/maximized) | Real PNG saved to `assets/screenshots/NN-*.png` and referenced in changelog entry. |

**Per-milestone minimum:**
- M1: app boots on Chrome; globe/explore renders; nav switches tabs; analyze+smoke test pass.
- M2: progress survives page reload (shared_preferences); visited/stamp/quiz persists.
- M3: opening a country shows facts and marks visited/stamp; favorite toggles persist.
- M4: quiz questions display, answers score correctly, reset works.
- M5: trip selections can be added/removed and persist (or are clearly session-based if scoped) / filters work.
- M6: theme toggle persists; empty states render; full analyze+test clean.

## 7) Risks / open questions

- **No Android SDK / no APK-AAB build now:** `flutter build apk/appbundle` cannot be completed on this machine. Mitigation: Chrome-only verification now; Step 5 build commands recorded and executed later when SDK is available. APK/AAB will not be faked.
- **Flutter tool missing on PATH (audit):** `flutter` was not found. Steps 3–5 require Flutter; if still missing, report plainly and stop at the blocked point (cannot run/analyze/test/build without it).
- **`python` missing on PATH:** the changelog helper script (`update_changelog.py`) needs Python; workaround is manual changelog update (or `py` if available) — must be handled per commit.
- **`main.dart` appears missing:** `Source-Code/lib/main.dart` was not found during audit even though screens/state exist; M1 must confirm/add a proper entry point without breaking existing code.
- **Existing code is the GeoGlobeKids base:** keep and evolve it; do not restructure into a different app. Confirm before overwriting any existing file.
- **Web persistence limits:** `shared_preferences` on web uses localStorage (size-limited) — fine for small progress data.
- **Keylogger/changelog workflow:** no `.log` session in `setup/keylogger/Windows/logs/` (only `.gitkeep`) — Keylogger Report will note “no log session captured” until a real log exists. Keylogger is Windows-only.
- **Asset/fonts:** emoji/flags rely on platform fonts; verify on Chrome.
- **Commit volume discipline:** target 20+ commits total (2 per checkpoint) without empty/no-op padding; split milestones only when genuinely needed.

## 8) Commit/checkpoint plan (for 20+ commits)

| Checkpoint | Deliverable | Commits |
|---|---:|---:|
| Step 1 | Audit (baseline) | 2 (existing baseline) |
| Step 2 | This `IMPLEMENTATION_PLAN.md` (GeoGlobeKids) | 2 (this checkpoint) |
| Step 3 | File structure / scaffold + first push | 2 |
| M1–M6 | One working increment + screenshot each | 12 |
| Step 5 | Final verification/report state | 2 |
| **Total** |  | **20** |

*Each checkpoint = primary commit (user message) + separate `docs(changelog): record progression for <hash>` commit, then push to origin. No commit/push without explicit user reply.*
