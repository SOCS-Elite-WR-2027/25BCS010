# Source-Code

GeoGlobeKids Flutter app (Android + Web).

## Run (from this folder)
```bash
flutter pub get
flutter run -d chrome --web-port=8080
flutter run
flutter test
flutter analyze
```

## Structure
- `lib/models/` data models (Country, Landmark, QuizQuestion, VirtualTrip, PassportStamp, ExplorerProgress)
- `lib/data/` seeded offline world data + quiz builder
- `lib/services/` local progress store (`shared_preferences`)
- `lib/widgets/` globe painter, reusable UI components
- `lib/screens/` app shell, globe, country detail, quizzes, trips, passport
- `test/` unit/widget tests

## Notes
- Offline-first: no login, no backend required.
- `assets/screenshots/` stores development screenshots referenced by changelog entries.
