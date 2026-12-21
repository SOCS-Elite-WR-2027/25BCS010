# GeoGlobeKids — Implementation Plan

## 1. Goal

**App Name:** `GeoGlobeKids` (`geoglobekids`, org `com.example`)  
**Working Folder:** `Source-Code/`  
**Platforms:** Android & Web (Chrome)

**Statement:** An interactive 3D geography learning application designed for children to explore countries, landmarks, animals, and cultures around the world through interactive globe exploration, flag and map quizzes, virtual trips, fun facts, and digital passport stamps.

**Outcome:** A colourful, child-friendly, offline-first Flutter application where children can rotate and explore a 3D globe, discover countries, play geography quizzes, enjoy guided virtual trips, and earn digital passport stamps as they learn.

---

## 2. Environment Status (Current Audit)

| Tool | Status | Impact |
| :--- | :--- | :--- |
| `git` | **PASS** (`C:\Program Files\Git\cmd\git.exe`) | Ready for commits and pushes to `origin` (`SOCS-Elite-WR-2027/25BCS010.git`) |
| Google Chrome | **PASS** (`C:\Program Files\Google\Chrome\Application\chrome.exe`) | Ready for web preview/screenshots once Flutter is installed |
| `flutter` / `dart` | **MISSING** | Required for `flutter create`, `analyze`, `test`, Chrome runs, and APK/AAB builds |
| `adb` / Android SDK | **MISSING** | Required for Android device runs and APK/AAB builds |
| `python` | **MISSING** (Windows Store stub) | `update_changelog.py` cannot run; `CHANGELOG.md` entries will be updated directly following the exact skill format |

> **Important:** Do not invent test results, screenshots, or keylogger logs. Until Flutter SDK is installed on `PATH`, code verification (`flutter analyze` / `flutter test`) and Chrome screenshots will be reported transparently as blocked.

---

## 3. Screens & Bottom Navigation

Bottom navigation bar (`NavigationBar`, Material 3, 4 destinations with large kid-friendly icons and labels):

1. **Globe** — Interactive rotatable 3D sphere with atmosphere shading, simplified continent polygons, tappable country pins, zoom controls, auto-spin toggle, continent filter chips, and quick search drawer.
2. **Quizzes** — Quiz hub offering **Flag Quiz**, **Capital & Map Quiz**, and **Animals & Fun Facts Quiz** with **Easy** and **Explorer** modes, star counter, and best scores.
3. **Trips** — Five guided multi-stop **Virtual Trips** (*Wonders of Asia*, *Safari Africa*, *European Castles*, *Americas Adventure*, *Oceania & Reefs*) with completion progress bars and bonus stamps.
4. **Passport** — Digital passport book showing earned country and trip stamps grouped by continent, explorer rank badge, stats summary, and light/dark theme switcher.

Secondary / pushed screens:
- **Country Detail Screen** — Large flag header, capital/language/currency chips, continent badge, fun facts carousel, landmarks list, native animals, cultural highlights, and a **Collect Passport Stamp** action.
- **Quiz Play & Results Screen** — Animated multiple-choice quiz cards with instant kid-friendly explanations, streak indicator, stars earned, and retry/next actions.
- **Virtual Trip Detail Screen** — Step-by-step postcard stops linking directly to each country, with a fun mini-challenge prompt and trip completion stamp celebration.

---

## 4. Data Model & Offline-First Persistence

Zero backend, zero login, zero API keys required.

- **Core Models (`lib/models/`):**
  - `Country`: `id`, `name`, `flagEmoji`, `continent`, `capital`, `language`, `currency`, `latitude`, `longitude`, `colorHex`, `greeting`, `landmarks`, `animals`, `cultureHighlights`, `funFacts`
  - `Landmark`: `name`, `description`, `emoji`
  - `VirtualTrip`: `id`, `title`, `region`, `emoji`, `durationLabel`, `accentColorHex`, `stops` (`List<TripStop>` with `countryId`, `storyLine`, `funPrompt`)
  - `QuizQuestion`: `id`, `type` (`flag`, `capital`, `animal`, `fact`), `prompt`, `displayBadge`, `options`, `correctIndex`, `explanation`, `countryId`
  - `PassportStamp`: `id`, `kind` (`country`, `trip`), `title`, `emoji`, `continent`, `earnedAtIso`
  - `ExplorerProgress`: `visitedCountryIds`, `completedTripIds`, `stamps`, `bestQuizScores`, `totalStars`, `totalCorrectAnswers`, `themeMode`
- **Pre-seeded World Dataset (`lib/data/`):**
  - 30+ countries across all 6 inhabited continents (North America, South America, Europe, Africa, Asia, Oceania) with accurate latitude/longitude coordinates.
  - 5 curated virtual trips (3–4 stops each).
  - Dynamic quiz generator building varied questions per quiz mode and difficulty.
- **Local Persistence (`lib/services/progress_store.dart`):**
  - Uses `shared_preferences` to persist JSON-encoded `ExplorerProgress` locally.
  - Includes an in-memory repository interface for fast, isolated widget and unit testing.

---

## 5. Theme & Design System (Material 3, Light + Dark)

- **Palette:**
  - Primary: Ocean Blue (`#0284C7`)
  - Secondary: Sunny Amber (`#F59E0B`)
  - Tertiary: Forest Emerald (`#10B981`)
  - Accent: Coral Pink (`#FB7185`)
  - Light Surface / Background: Soft Sky (`#F0F9FF`) & Pure White cards (`#FFFFFF`)
  - Dark Surface / Background: Deep Twilight (`#0B1221`) & Slate Indigo cards (`#152238`)
- **Child-Friendly UX:**
  - Minimum 48dp touch targets, rounded 20–24px cards, high-contrast playful color coding per continent, expressive emoji/vector illustrations, gentle spring animations, and no external asset failures.
- **3D Globe Engine (`CustomPainter`):**
  - Pure Flutter orthographic 3D projection (`lat/lng` → 3D Cartesian → X/Y rotation → 2D projection with back-face culling).
  - Shaded ocean gradient, subtle lat/lon graticule, atmospheric halo, stylized continent outlines, interactive country pins, smooth drag rotation, zoom buttons + pinch scale, optional slow auto-spin, and accurate tap hit-testing.
  - Runs at 60 fps completely offline on both Android and Web with zero native plugin risk.

---

## 6. Folder Structure (`Source-Code/`)

```text
Source-Code/
  pubspec.yaml
  lib/
    main.dart
    app.dart
    theme/
      app_theme.dart
    models/
      country.dart
      explorer_progress.dart
      landmark.dart
      passport_stamp.dart
      quiz_question.dart
      virtual_trip.dart
    data/
      countries_data.dart
      trips_data.dart
      quiz_builder.dart
    services/
      progress_store.dart
    widgets/
      continent_chip_bar.dart
      country_card.dart
      globe_painter.dart
      interactive_globe.dart
      stamp_badge.dart
      stat_pill.dart
    screens/
      country_detail_screen.dart
      globe_screen.dart
      home_shell.dart
      passport_screen.dart
      quiz_hub_screen.dart
      quiz_play_screen.dart
      trip_detail_screen.dart
      trips_screen.dart
  test/
    models_and_quiz_test.dart
    progress_store_test.dart
    globe_widget_test.dart
```

---

## 7. Milestones & Screenshot Plan

Each milestone is a focused, commit-ready increment using the 2-commit checkpoint workflow (feature commit + `docs(changelog)` commit).

| Milestone | Delivers | Screenshot Target | Verification |
| :--- | :--- | :--- | :--- |
| **M1** | Project scaffold (`Source-Code/`), Material 3 light/dark theme, models, 30+ countries dataset, `ProgressStore`, and 4-tab bottom navigation shell | `assets/screenshots/01-app-shell.png` | `flutter analyze`, `flutter test` (data/store unit tests) |
| **M2** | Interactive 3D orthographic globe (`GlobePainter` + drag/zoom/spin + continent shading + tappable country pins + continent filter bar) | `assets/screenshots/02-globe-explorer.png` | `flutter analyze`, `flutter test` (projection & widget test) |
| **M3** | Country Explorer detail screen (flag header, facts, landmarks, animals, culture, greeting, "Collect Passport Stamp") + quick country search | `assets/screenshots/03-country-detail.png` | `flutter analyze`, `flutter test` (navigation & stamp action) |
| **M4** | Geography Quizzes (Flag, Capital/Map, Animals & Fun Facts; Easy & Explorer modes; streaks, explanations, star rewards, score persistence) | `assets/screenshots/04-geography-quiz.png` | `flutter analyze`, `flutter test` (quiz builder & score flow) |
| **M5** | Guided Virtual Trips (5 multi-stop regional adventures, postcard story cards, mini-prompts, completion badge & trip stamp) | `assets/screenshots/05-virtual-trips.png` | `flutter analyze`, `flutter test` (trip progress & completion) |
| **M6** | Digital Passport & Polish (continent stamp grid, explorer ranks, stats overview, light/dark toggle, reset confirmation, final QA) | `assets/screenshots/06-passport-stamps.png` | `flutter analyze`, `flutter test`, release APK/AAB build (when SDK ready) |

---

## 8. Verification Plan

At every milestone (once Flutter SDK is installed):
1. Run `flutter analyze` inside `Source-Code/` → target **0 errors, 0 warnings**.
2. Run `flutter test` inside `Source-Code/` → all unit and widget tests pass.
3. Run `flutter run -d chrome --web-port=8080`, maximize Chrome, and capture the milestone screenshot into `assets/screenshots/NN-short-name.png`.
4. If Flutter or screenshot capture is unavailable, explicitly report the blocker and never invent results or images.

---

## 9. Risks & Open Questions

1. **Missing SDKs on this machine:** `flutter`, `dart`, `adb`, and real `python` are not currently installed. Should we proceed to write the `Source-Code/` Dart implementation now (and run `flutter analyze` / `test` / Chrome captures once you install Flutter), or pause until Flutter is installed?
2. **Staged git state at workspace root:** The outer repo (`origin: SOCS-Elite-WR-2027/25BCS010.git`) currently has `.agents/skills.json`, `Common-Template`, and `test-application` staged/partially staged. Please confirm:
   - Keep `GeoGlobeKids` at `c:/Users/Admin/Desktop/mobile-application/Source-Code/`?
   - Leave `Common-Template/` and `test-application/` untouched for now?
   - Do you want `CHANGELOG.md` created at the outer workspace root on the first approved commit checkpoint?
3. **3D Globe Rendering:** Confirm pure Flutter `CustomPainter` orthographic 3D globe (recommended: offline-first, fast on Android + Web, zero native plugin issues) vs. an external textured 3D package (which requires image assets/WebGL testing).
4. **Keylogger:** No root `setup/keylogger/Windows/logs/` exists at the outer workspace root (only inside the nested template folders). Until a session log exists there, changelog entries will accurately record `"No keylogger log recorded for this session."`
