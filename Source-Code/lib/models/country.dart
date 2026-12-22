import 'package:flutter/material.dart';

class Country {
  final String id;
  final String name;
  final String continent;
  final String flag;
  final String capital;
  final String language;
  final String greeting;
  final String landmark;
  final String animal;
  final String food;
  final String funFact;
  final Color color;
  final double lat; // -1..1 vertical position on globe map
  final double lng; // 0..1 horizontal position on globe map

  const Country({
    required this.id,
    required this.name,
    required this.continent,
    required this.flag,
    required this.capital,
    required this.language,
    required this.greeting,
    required this.landmark,
    required this.animal,
    required this.food,
    required this.funFact,
    required this.color,
    required this.lat,
    required this.lng,
  });
}
