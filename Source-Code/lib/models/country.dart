import 'package:flutter/material.dart';
import 'landmark.dart';

class Country {
  final String id;
  final String name;
  final String flagEmoji;
  final String continent;
  final String capital;
  final String language;
  final String currency;
  final double latitude;
  final double longitude;
  final int colorHex;
  final String greeting;
  final List<Landmark> landmarks;
  final List<String> animals;
  final List<String> cultureHighlights;
  final List<String> funFacts;

  const Country({
    required this.id,
    required this.name,
    required this.flagEmoji,
    required this.continent,
    required this.capital,
    required this.language,
    required this.currency,
    required this.latitude,
    required this.longitude,
    required this.colorHex,
    required this.greeting,
    required this.landmarks,
    required this.animals,
    required this.cultureHighlights,
    required this.funFacts,
  });

  Color get color => Color(colorHex);
}
