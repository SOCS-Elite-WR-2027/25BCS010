import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geoglobekids/models/explorer_progress.dart';
import 'package:geoglobekids/models/passport_stamp.dart';

void main() {
  test('progress serializes and deserializes', () {
    final p = ExplorerProgress(
      visitedCountryIds: const ['japan'],
      completedTripIds: const ['asia_wonders'],
      stamps: [PassportStamp(id: 'country_japan', kind: 'country', title: 'Japan', emoji: '🇯🇵', continent: 'Asia', earnedAtIso: DateTime(2026,1,1).toIso8601String())],
      bestQuizScores: const {'flag_easy': 5},
      totalStars: 5,
      totalCorrectAnswers: 5,
      themeMode: ThemeMode.dark,
    );
    final decoded = ExplorerProgress.decode(p.encode());
    expect(decoded.visitedCountryIds, ['japan']);
    expect(decoded.completedTripIds, ['asia_wonders']);
    expect(decoded.stamps.single.title, 'Japan');
    expect(decoded.bestQuizScores['flag_easy'], 5);
    expect(decoded.themeMode, ThemeMode.dark);
  });
}
