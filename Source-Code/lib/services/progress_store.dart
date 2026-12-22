import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/explorer_progress.dart';
import '../models/passport_stamp.dart';

class ProgressStore extends ChangeNotifier {
  static const String storageKey = 'geoglobekids_progress_v1';
  ExplorerProgress _progress = const ExplorerProgress();
  bool _loaded = false;

  ExplorerProgress get progress => _progress;
  bool get loaded => _loaded;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(storageKey);
    if (raw != null && raw.isNotEmpty) {
      try {
        _progress = ExplorerProgress.decode(raw);
      } catch (_) {
        _progress = const ExplorerProgress();
      }
    }
    _loaded = true;
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(storageKey, _progress.encode());
  }

  bool isVisited(String countryId) => _progress.visitedCountryIds.contains(countryId);
  bool hasStamp(String id) => _progress.stamps.any((s) => s.id == id);
  bool isTripCompleted(String tripId) => _progress.completedTripIds.contains(tripId);

  String get rank {
    final n = _progress.visitedCountryIds.length;
    if (n >= 20) return 'World Legend';
    if (n >= 12) return 'Globe Trotter';
    if (n >= 6) return 'Trailblazer';
    if (n >= 1) return 'New Explorer';
    return 'Beginner';
  }

  Future<void> visitCountry(String countryId, {String? stampTitle, String? emoji, String? continent}) async {
    final visited = List<String>.from(_progress.visitedCountryIds);
    if (!visited.contains(countryId)) visited.add(countryId);
    final stamps = List<PassportStamp>.from(_progress.stamps);
    final stampId = 'country_$countryId';
    if (!stamps.any((s) => s.id == stampId)) {
      stamps.add(PassportStamp(
        id: stampId,
        kind: 'country',
        title: stampTitle ?? countryId,
        emoji: emoji ?? '🌍',
        continent: continent ?? 'World',
        earnedAtIso: DateTime.now().toIso8601String(),
      ));
    }
    _progress = _progress.copyWith(visitedCountryIds: visited, stamps: stamps);
    notifyListeners();
    await _save();
  }

  Future<void> completeTrip(String tripId, {required String title, required String emoji, required String region}) async {
    final trips = List<String>.from(_progress.completedTripIds);
    if (!trips.contains(tripId)) trips.add(tripId);
    final stamps = List<PassportStamp>.from(_progress.stamps);
    final stampId = 'trip_$tripId';
    if (!stamps.any((s) => s.id == stampId)) {
      stamps.add(PassportStamp(
        id: stampId,
        kind: 'trip',
        title: title,
        emoji: emoji,
        continent: region,
        earnedAtIso: DateTime.now().toIso8601String(),
      ));
    }
    _progress = _progress.copyWith(completedTripIds: trips, stamps: stamps);
    notifyListeners();
    await _save();
  }

  Future<void> recordQuizResult({required String quizKey, required int score, required int total}) async {
    final best = Map<String, int>.from(_progress.bestQuizScores);
    final prev = best[quizKey] ?? 0;
    if (score > prev) best[quizKey] = score;
    _progress = _progress.copyWith(
      bestQuizScores: best,
      totalStars: _progress.totalStars + score,
      totalCorrectAnswers: _progress.totalCorrectAnswers + score,
    );
    notifyListeners();
    await _save();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _progress = _progress.copyWith(themeMode: mode);
    notifyListeners();
    await _save();
  }

  Future<void> reset() async {
    _progress = const ExplorerProgress();
    notifyListeners();
    await _save();
  }
}
