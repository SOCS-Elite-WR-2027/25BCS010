# IMPLEMENTATION_PLAN.md — Absentee List (Flutter)

## 1) Goal (restated)

**Statement:** Build a Flutter mobile app that lets a teacher/rep quickly record and review student absentees by class year and lecture hour, so attendance tracking is simple and paperless.  
**Outcome:** When the app opens, the user can pick a class year (FE/SE/TE/BE, editable), choose a date and an hour (1–8) or a full-day option, mark absentees from a roster, save the session offline, and review/export-ready attendance records on a dashboard/history view. The app runs on Chrome now (no Android SDK on this machine) and is structured so APK/AAB can be built later on a machine with Android SDK.

**Confirmed constraints (must hold in every milestone):**
- **Year = class year** `FE / SE / TE / BE` (user-editable list). **Not** a calendar/academic year.
- **Hours = 1–8**, with a **Full-day** option included.
- **No Android SDK here** → develop/verify on **Chrome only** for now (`flutter run -d chrome --web-port=8080`). APK/AAB build is deferred to a machine with Android SDK (Step 5 build commands documented but executed later).

## 2) Screens (one line each) + bottom navigation

**Bottom navigation (4 destinations):**
| Nav item | Icon | Screen | One-line purpose |
|---|---|---|---|
| Home | `home` | Dashboard | Shows today's summary (sessions marked, total absentees) and quick actions to mark attendance. |
| Mark | `checklist` | Mark Attendance | Pick class year, date, hour (1–8) / Full-day, then toggle students absent/present and save. |
| Records | `history` | Records / History | Browse, filter, and view past attendance sessions and absentee lists. |
| Settings | `settings` | Settings | Manage class years (FE/SE/TE/BE editable), manage student roster, theme toggle, app info. |

**Additional screens (navigated, not bottom-nav tabs):**
| Screen | One-line purpose |
|---|---|
| Session Detail | View a saved session’s absentees, edit/delete the session. |
| Student Roster Manager | Add/edit/remove students per class year (name, roll no., active flag). |

## 3) Data model and local persistence (offline-first)

**Data model (Dart classes, JSON-serializable):**
- `ClassYear` (value object): `id` (string/uuid), `label` (string, default `FE|SE|TE|BE`), `order` (int), `enabled` (bool). Editable by user.
- `Student`: `id`, `rollNo` (string), `name`, `classYearId`, `active` (bool). Roster is per class year.
- `AttendanceSession`: `id`, `date` (ISO `yyyy-mm-dd`), `classYearId`, `period` (`Hour(1..8)` or `FullDay`), `subject` (optional string, default empty), `createdAt`, `updatedAt`.
- `AttendanceEntry`: `sessionId`, `studentId`, `status` (`present` | `absent`). Only absentees (or full roster snapshot) stored per session; plan stores explicit status for clarity.
- `AppData` (root): `classYears[]`, `students[]`, `sessions[]`, `entries[]`, `settings` (themeMode, lastSelectedClassYear).

**Persistence (offline-first, web-safe now):**
- Primary: `shared_preferences` storing a single versioned JSON blob (`app_data_v1`) for app data + small settings keys (`theme_mode`, `seed_done`). Works on Chrome (localStorage) and Android later.
- Serialization: manual `toJson`/`fromJson` (no codegen/build_runner dependency) to keep toolchain simple.
- Repository layer: `AttendanceRepository` loads/saves `AppData` atomically; in-memory state is the source of truth during a session, persisted on every mutation.
- Seed data: first-run seed creates default class years (`FE, SE, TE, BE`) and a small sample roster so the app is usable immediately; user can edit/delete.
- Migration note: versioned key (`v1`) to allow future schema migration.

## 4) Theme and folder-by-folder file structure (`lib/`)

**Theme (Material 3, light + dark):**
- `ColorScheme.fromSeed(seedColor: Colors.indigo)` (or teal) for both light/dark.
- `useMaterial3: true`, `ThemeMode.system` default, user-toggle in Settings (persisted).
- Consistent card/list styling, clear absent (red tint) vs present (neutral/green) indicators, large tap targets.

**Folder-by-folder structure (`Source-Code/lib/`):**
```
lib/
  main.dart                         # App entry, loads repo, wires AppState, MaterialApp theme/router
  app.dart                          # Root widget (MaterialApp, themeMode, bottom-nav shell)
  models/
    class_year.dart                 # ClassYear model + json
    student.dart                    # Student model + json
    attendance.dart                 # AttendanceSession, AttendanceEntry, Period (hour 1-8/fullDay) + json
    app_data.dart                   # AppData aggregate + json
  data/
    seed_data.dart                  # Default FE/SE/TE/BE + sample roster
    attendance_repository.dart      # shared_preferences load/save, versioned key
  state/
    app_state.dart                  # ChangeNotifier: current data, CRUD, filters, theme mode
  screens/
    home_screen.dart                # Dashboard / today's summary
    mark_attendance_screen.dart     # Mark attendance (class year/date/period/roster toggles)
    records_screen.dart             # History list + filters
    session_detail_screen.dart      # Session detail/edit/delete
    settings_screen.dart            # Theme, manage class years, manage roster entry point
    roster_screen.dart              # Student roster manager per class year
  widgets/
    app_shell.dart                  # Bottom NavigationBar + IndexedStack
    period_selector.dart            # Hour 1-8 chips + Full-day option
    class_year_selector.dart        # FE/SE/TE/BE selector (editable source)
    empty_state.dart                # Reusable empty-state message
    stat_card.dart                  # Small summary card for dashboard
  utils/
    date_utils.dart                 # Date formatting/helpers (today, ISO)
    id_utils.dart                   # Simple unique id helper
```

*(Tests under `Source-Code/test/` for model serialization and core state logic.)*

## 5) Milestones (M1–M6, each a small working commit-ready increment)

| Milestone | What it delivers (commit-ready increment) | Screenshot |
|---|---|---|
| **M1 — App shell + theme scaffold** | Replace template app with Absentee List app shell: Material 3 light/dark theme, bottom NavigationBar (Home/Mark/Records/Settings), placeholder screens, app title/branding. Runs on Chrome. | `assets/screenshots/01-app-shell.png` (home/dashboard shell in light mode) |
| **M2 — Data models + local persistence + seed** | Add models (`ClassYear`, `Student`, `AttendanceSession`, `AttendanceEntry`, `Period`), JSON (de)serialization, `AttendanceRepository` (shared_preferences), seed default class years FE/SE/TE/BE + sample roster, `AppState` wired with load/save. | `assets/screenshots/02-dashboard-seeded.png` (dashboard showing seeded class years/roster counts) |
| **M3 — Roster & class-year management** | Settings screen: edit class year labels (FE/SE/TE/BE editable), add/rename/disable class years; roster manager to add/edit/delete students per class year. Persisted offline. | `assets/screenshots/03-roster-management.png` (roster/class-year management screen) |
| **M4 — Mark attendance (core flow)** | Mark Attendance screen: select class year, date, period selector (hours 1–8 + Full-day), load roster, toggle absent/present, save session. Validates required selections. | `assets/screenshots/04-mark-attendance.png` (marking screen with hour/Full-day selector visible) |
| **M5 — Records, filters & session detail** | Records screen with filters (date/class year/period), session list showing absentee counts; session detail view with absentee names and delete action. Dashboard wired to real today stats. | `assets/screenshots/05-records-history.png` (records/history with a saved session) |
| **M6 — Polish, dark mode & empty states** | Dark-mode toggle (persisted), empty states, input validation polish, about/help note (Chrome-only/APK-later note), final UX tweaks; stable analyze/test pass. | `assets/screenshots/06-dark-mode.png` (app in dark mode showing a key screen) |

**Milestone → screenshot mapping (summary):** M1→`01-app-shell.png`, M2→`02-dashboard-seeded.png`, M3→`03-roster-management.png`, M4→`04-mark-attendance.png`, M5→`05-records-history.png`, M6→`06-dark-mode.png`.

## 6) Verification at each milestone

Run from `Source-Code/` (Chrome-only environment):

| Check | Command | Pass criteria |
|---|---|---|
| Static analysis | `flutter analyze` | 0 issues / 0 errors (warnings addressed or explicitly justified). |
| Unit/widget tests | `flutter test` | All tests pass; at minimum model serialization tests (M2+) and a smoke widget test. |
| Run (manual) | `flutter run -d chrome --web-port=8080` | App launches, milestone feature works, no runtime crash. |
| Screenshot | PowerShell `CopyFromScreen` capture (Chrome focused/maximized) | Real PNG saved to `assets/screenshots/NN-*.png` and referenced in changelog entry. |

**Per-milestone minimum:**
- M1: app boots on Chrome, nav switches tabs; `flutter analyze` + default/smoke test pass.
- M2: model round-trip JSON tests pass; seeded data loads on fresh run.
- M3: CRUD for class years/students persists across reload.
- M4: saving a session persists; hour 1–8 and Full-day both selectable.
- M5: filters return correct sessions; delete updates view and storage.
- M6: theme toggle persists; empty states render; full analyze+test clean.

## 7) Risks / open questions

- **No Android SDK / no APK-AAB build now:** `flutter build apk/appbundle` cannot be completed on this machine. Mitigation: Chrome-only verification now; Step 5 build commands recorded and executed later when SDK is available. APK/AAB will not be faked.
- **Flutter tool missing on PATH (audit):** `flutter` was not found in the audit. Step 3/4 require Flutter; if still missing, report plainly and stop at the blocked point (cannot run/analyze/test/build without it).
- **`python` missing on PATH:** the changelog helper script (`update_changelog.py`) needs Python; workaround is manual changelog update (or `py` if available) — must be handled per commit.
- **Existing template code is GeoGlobeKids:** `Source-Code/` already contains a different app (`geoglobekids`). Building the absentee app means replacing/reworking that code — confirm before overwriting (per standing rule).
- **Web persistence limits:** `shared_preferences` on web uses localStorage (size-limited). Acceptable for small rosters/records; note as limitation.
- **No auth / single-device:** offline-first, no login/sync (per prompt default). Multi-device sync is out of scope.
- **“Full-day” semantics:** treated as a distinct period option alongside hours 1–8 (a session is either hour N or Full-day, not both) — confirm if a full-day should auto-expand to 8 hours.
- **Roster source:** no import (CSV) in v1 unless requested; manual entry keeps scope small.
- **Keylogger/changelog workflow:** only `.gitkeep` in `setup/keylogger/Windows/logs/` (no `.log` session) — Keylogger Report will note “no log session captured” until a real log exists. Keylogger is Windows-only per rules.
- **Commit volume discipline:** target 20+ commits total (2 per checkpoint) without empty/no-op padding; split milestones only when genuinely needed.

## 8) Commit/checkpoint plan (for 20+ commits)

| Checkpoint | Deliverable | Commits |
|---|---:|---:|
| Step 1 | Audit (done/baseline already present) | 2 (existing baseline) |
| Step 2 | This `IMPLEMENTATION_PLAN.md` | 2 |
| Step 3 | File structure / scaffold + first push | 2 |
| M1–M6 | One working increment + screenshot each | 12 |
| Step 5 | Final verification/report state | 2 |
| **Total** |  | **20** |

*Each checkpoint = primary commit (user message) + separate `docs(changelog): record progression for <hash>` commit, then push to origin. No commit/push without explicit user reply.*
