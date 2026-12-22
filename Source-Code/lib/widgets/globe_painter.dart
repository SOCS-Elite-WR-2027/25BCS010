import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/country.dart';

class GlobePainter extends CustomPainter {
  final double rotationX;
  final double rotationY;
  final double zoom;
  final List<Country> countries;
  final String? selectedId;
  GlobePainter({required this.rotationX, required this.rotationY, required this.zoom, required this.countries, this.selectedId});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.38 * zoom;
    final ocean = Paint()..shader = const RadialGradient(colors: [Color(0xFF81D4FA), Color(0xFF0284C7), Color(0xFF0B3D91)], stops: [0.0, 0.6, 1.0], center: Alignment(-0.3, -0.4)).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, ocean);
    canvas.save();
    canvas.clipPath(Path()..addOval(Rect.fromCircle(center: center, radius: radius)));
    final grid = Paint()..color = Colors.white.withValues(alpha: 0.18)..style = PaintingStyle.stroke;
    for (int lat = -60; lat <= 60; lat += 30) {
      final rLat = lat * math.pi / 180;
      final y = radius * math.sin(rLat);
      final r = radius * math.cos(rLat);
      canvas.drawOval(Rect.fromCenter(center: Offset(center.dx, center.dy - y * math.cos(rotationX)), width: r * 2, height: (r * 0.35).abs() + 2), grid);
    }
    for (int lon = -150; lon <= 180; lon += 30) {
      final rLon = (lon * math.pi / 180) + rotationY;
      final x = math.sin(rLon) * radius;
      final z = math.cos(rLon);
      if (z < 0) continue;
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(center.dx + x * 0.2, center.dy), width: (radius * 0.12 * z).abs() + 4, height: radius * 1.9), const Radius.circular(40)), grid);
    }
    canvas.restore();
    canvas.drawCircle(center, radius, Paint()..style = PaintingStyle.stroke..strokeWidth = 3..color = const Color(0xFF7DD3FC));
    // pins
    for (final c in countries) {
      final p = _project(c.latitude, c.longitude, center, radius);
      if (p == null) continue;
      final selected = c.id == selectedId;
      final paint = Paint()..color = selected ? c.color : Colors.white;
      canvas.drawCircle(p, selected ? 7 : 5, paint);
      canvas.drawCircle(p, selected ? 7 : 5, Paint()..style = PaintingStyle.stroke..strokeWidth = 2..color = c.color);
    }
  }

  Offset? _project(double latDeg, double lonDeg, Offset center, double radius) {
    final lat = latDeg * math.pi / 180;
    final lon = lonDeg * math.pi / 180 + rotationY;
    final x = math.cos(lat) * math.sin(lon);
    final y = math.sin(lat);
    final z = math.cos(lat) * math.cos(lon);
    final y2 = y * math.cos(rotationX) - z * math.sin(rotationX);
    final z2 = y * math.sin(rotationX) + z * math.cos(rotationX);
    if (z2 < -0.15) return null;
    return Offset(center.dx + x * radius, center.dy - y2 * radius);
  }

  static String? hitTestCountry(Offset local, Size size, double rotationX, double rotationY, double zoom, List<Country> countries) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.38 * zoom;
    for (final c in countries) {
      final lat = c.latitude * math.pi / 180;
      final lon = c.longitude * math.pi / 180 + rotationY;
      final x = math.cos(lat) * math.sin(lon);
      final y = math.sin(lat);
      final z = math.cos(lat) * math.cos(lon);
      final y2 = y * math.cos(rotationX) - z * math.sin(rotationX);
      final z2 = y * math.sin(rotationX) + z * math.cos(rotationX);
      if (z2 < -0.15) continue;
      final p = Offset(center.dx + x * radius, center.dy - y2 * radius);
      if ((p - local).distance <= 14) return c.id;
    }
    return null;
  }

  @override
  bool shouldRepaint(covariant GlobePainter old) => old.rotationX != rotationX || old.rotationY != rotationY || old.zoom != zoom || old.selectedId != selectedId || old.countries != countries;
}
