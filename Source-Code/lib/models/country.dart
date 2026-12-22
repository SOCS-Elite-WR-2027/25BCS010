import 'package:flutter/material.dart';

class Country {
  final String id;
  final String name;
  final String flagEmoji;
  final String continent;
  final String capital;
  final String language;
  final String funFact;
  final double latitude;
  final double longitude;
  final int colorHex;

  const Country({
    required this.id,
    required this.name,
    required this.flagEmoji,
    required this.continent,
    required this.capital,
    required this.language,
    required this.funFact,
    required this.latitude,
    required this.longitude,
    required this.colorHex,
  });

  Color get color => Color(colorHex);
}
