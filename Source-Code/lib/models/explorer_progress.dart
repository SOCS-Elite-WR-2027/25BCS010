import 'dart:convert';
import 'package:flutter/material.dart';
import 'passport_stamp.dart';

class ExplorerProgress {
  final List<String> visitedCountryIds;
  final List<String> completedTripIds;
  final List<PassportStamp> stamps;
  final Map<String, int> bestQuizScores;
  final int totalStars;
  final int totalCorrectAnswers;
  final ThemeMode themeMode;

  const ExplorerProgress({
    this.visitedCountryIds = const [],
    this.completedTripIds = const [],
    this.stamps = const [],
    this.bestQuizScores = const {},
    this.totalStars = 0,
    this.totalCorrectAnswers = 0,
    this.themeMode = ThemeMode.system,
  });

  ExplorerProgress copyWith({
    List<String>? visitedCountryIds,
    List<String>? completedTripIds,
    List<PassportStamp>? stamps,
    Map<String, int>? bestQuizScores,
    int? totalStars,
    int? totalCorrectAnswers,
    ThemeMode? themeMode,
  }) {
    return ExplorerProgress(
      visitedCountryIds: visitedCountryIds ?? this.visitedCountryIds,
      completedTripIds: completedTripIds ?? this.completedTripIds,
      stamps: stamps ?? this.stamps,
      bestQuizScores: bestQuizScores ?? this.bestQuizScores,
      totalStars: totalStars ?? this.totalStars,
      totalCorrectAnswers: totalCorrectAnswers ?? this.totalCorrectAnswers,
      themeMode: themeMode ?? this.themeMode,
    );
  }

  Map<String, dynamic> toJson() => {
        'visitedCountryIds': visitedCountryIds,
        'completedTripIds': completedTripIds,
        'stamps': stamps.map((s) => s.toJson()).toList(),
        'bestQuizScores': bestQuizScores,
        'totalStars': totalStars,
        'totalCorrectAnswers': totalCorrectAnswers,
        'themeMode': themeMode.name,
      };

  factory ExplorerProgress.fromJson(Map<String, dynamic> json) {
    final modeName = json['themeMode'] as String? ?? 'system';
    final mode = ThemeMode.values.firstWhere((m) => m.name == modeName, orElse: () => ThemeMode.system);
    return ExplorerProgress(
      visitedCountryIds: (json['visitedCountryIds'] as List<dynamic>? ?? []).cast<String>(),
      completedTripIds: (json['completedTripIds'] as List<dynamic>? ?? []).cast<String>(),
      stamps: (json['stamps'] as List<dynamic>? ?? [])
          .whereType<Map<String, dynamic>>()
          .map(PassportStamp.fromJson)
          .toList(),
      bestQuizScores: (json['bestQuizScores'] as Map<String, dynamic>? ?? {}).map((k, v) => MapEntry(k, (v as num).toInt())),
      totalStars: (json['totalStars'] as num?)?.toInt() ?? 0,
      totalCorrectAnswers: (json['totalCorrectAnswers'] as num?)?.toInt() ?? 0,
      themeMode: mode,
    );
  }

  String encode() => jsonEncode(toJson());
  factory ExplorerProgress.decode(String source) => ExplorerProgress.fromJson(jsonDecode(source) as Map<String, dynamic>);
}
