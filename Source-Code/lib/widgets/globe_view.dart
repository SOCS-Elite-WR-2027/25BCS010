import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../data/countries.dart';
import '../models/country.dart';
import '../state/app_state.dart';

class GlobeView extends StatefulWidget {
  final ValueChanged<Country> onCountrySelected;
  final String? selectedId;

  const GlobeView({super.key, required this.onCountrySelected, this.selectedId});

  @override
  State<GlobeView> createState() => _GlobeViewState();
}

class _GlobeViewState extends State<GlobeView> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  double _rotation = 0.0;
  double _dragStartRotation = 0.0;
  double _dragStartX = 0.0;
  bool _autoSpin = true;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 20))
      ..addListener(() {
        if (_autoSpin) {
          setState(() {
            _rotation += 0.003;
          });
        }
      })
      ..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onPanStart(DragStartDetails details) {
    _autoSpin = false;
    _dragStartX = details.localPosition.dx;
    _dragStartRotation = _rotation;
  }

  void _onPanUpdate(DragUpdateDetails details) {
    setState(() {
      _rotation = _dragStartRotation + (details.localPosition.dx - _dragStartX) * 0.01;
    });
  }

  void _onPanEnd(DragEndDetails details) {
    // leave paused after user interaction; tap background to resume
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onPanStart: _onPanStart,
          onPanUpdate: _onPanUpdate,
          onPanEnd: _onPanEnd,
          onDoubleTap: () => setState(() => _autoSpin = !_autoSpin),
          child: AspectRatio(
            aspectRatio: 1,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final size = math.min(constraints.maxWidth, constraints.maxHeight);
                return Center(
                  child: SizedBox(
                    width: size,
                    height: size,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        CustomPaint(
                          size: Size(size, size),
                          painter: _GlobePainter(rotation: _rotation),
                        ),
                        ..._buildMarkers(size),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(_autoSpin ? Icons.public : Icons.pan_tool_alt, size: 16, color: const Color(0xFF1E88E5)),
            const SizedBox(width: 6),
            Text(
              _autoSpin ? 'Spinning globe - drag to explore, double-tap to pause' : 'Drag to explore - double-tap to auto-spin',
              style: const TextStyle(fontSize: 12, color: Color(0xFF546E7A), fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ],
    );
  }

  List<Widget> _buildMarkers(double size) {
    final center = Offset(size / 2, size / 2);
    final radius = size * 0.42;
    final List<Widget> markers = [];

    for (final country in kCountries) {
      // Map lng (0..1) to angle around globe, shifted by rotation.
      final angle = (country.lng * 2 * math.pi) + _rotation;
      // Determine if marker is on the visible (front) hemisphere.
      final normalized = ((angle % (2 * math.pi)) + 2 * math.pi) % (2 * math.pi);
      final visible = normalized > math.pi * 0.1 && normalized < math.pi * 0.9;

      // Project to 2D
      final x3d = math.cos(angle);
      final z3d = math.sin(angle);
      final y3d = (country.lat - 0.5) * 1.6; // map 0..1 to roughly -0.8..0.8

      final px = center.dx + x3d * radius;
      final py = center.dy + y3d * radius * 0.85;

      final isSelected = widget.selectedId == country.id;
      final depthScale = 0.75 + (z3d + 1) / 2 * 0.35; // smaller when "far"
      final opacity = visible ? (0.55 + (z3d + 1) / 2 * 0.45) : 0.15;

      markers.add(
        Positioned(
          left: px - 18,
          top: py - 18,
          child: GestureDetector(
            onTap: () {
              setState(() => _autoSpin = false);
              widget.onCountrySelected(country);
            },
            child: Opacity(
              opacity: opacity.clamp(0.15, 1.0),
              child: Transform.scale(
                scale: isSelected ? depthScale * 1.25 : depthScale,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: isSelected ? country.color : Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: country.color,
                      width: isSelected ? 3 : 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: country.color.withValues(alpha: 0.4),
                        blurRadius: isSelected ? 10 : 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: Text(country.flag, style: const TextStyle(fontSize: 18)),
                ),
              ),
            ),
          ),
        ),
      );
    }
    return markers;
  }
}

class _GlobePainter extends CustomPainter {
  final double rotation;
  _GlobePainter({required this.rotation});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.42;

    // Ocean gradient
    final oceanPaint = Paint()
      ..shader = const RadialGradient(
        center: Alignment(-0.3, -0.4),
        radius: 0.9,
        colors: [Color(0xFF81D4FA), Color(0xFF1E88E5), Color(0xFF0D47A1)],
        stops: [0.0, 0.55, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: radius));

    canvas.drawCircle(center, radius, oceanPaint);

    // Clip to globe for land/lat lines
    canvas.save();
    canvas.clipPath(Path()..addOval(Rect.fromCircle(center: center, radius: radius)));

    // Latitude lines
    final gridPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.18)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (int i = -2; i <= 2; i++) {
      final y = center.dy + (i * radius * 0.28);
      final dx = math.sqrt(math.max(0, radius * radius - (y - center.dy) * (y - center.dy)));
      canvas.drawLine(Offset(center.dx - dx, y), Offset(center.dx + dx, y), gridPaint);
    }

    // Longitude lines (ellipses that shift with rotation)
    for (int i = 0; i < 6; i++) {
      final phase = rotation + (i * math.pi / 6);
      final xRadius = (radius * math.cos(phase)).abs();
      if (xRadius < 2) continue;
      final rect = Rect.fromCenter(center: center, width: xRadius * 2, height: radius * 2);
      canvas.drawOval(rect, gridPaint);
    }

    // Simple "continents" as soft blobs for a playful look
    final landPaint = Paint()..color = const Color(0xFF66BB6A).withValues(alpha: 0.55);
    _drawLandBlob(canvas, center, radius, 0.20, 0.30, 0.22, 0.16, landPaint, rotation); // N. America
    _drawLandBlob(canvas, center, radius, 0.32, 0.62, 0.14, 0.20, landPaint, rotation); // S. America
    _drawLandBlob(canvas, center, radius, 0.52, 0.32, 0.12, 0.12, landPaint, rotation); // Europe
    _drawLandBlob(canvas, center, radius, 0.58, 0.52, 0.16, 0.18, landPaint, rotation); // Africa
    _drawLandBlob(canvas, center, radius, 0.74, 0.36, 0.22, 0.18, landPaint, rotation); // Asia
    _drawLandBlob(canvas, center, radius, 0.84, 0.66, 0.12, 0.10, landPaint, rotation); // Australia

    canvas.restore();

    // Gloss highlight
    final glossPaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.4, -0.5),
        radius: 0.6,
        colors: [Colors.white.withValues(alpha: 0.55), Colors.white.withValues(alpha: 0.0)],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, glossPaint);

    // Outer ring
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..color = const Color(0xFF90CAF9);
    canvas.drawCircle(center, radius, ringPaint);
  }

  void _drawLandBlob(Canvas canvas, Offset center, double radius, double lng, double lat,
      double w, double h, Paint paint, double rotation) {
    final angle = (lng * 2 * math.pi) + rotation;
    final normalized = ((angle % (2 * math.pi)) + 2 * math.pi) % (2 * math.pi);
    // only draw on front hemisphere
    final z = math.sin(angle);
    if (z < -0.2) return;
    final x3d = math.cos(angle);
    final y3d = (lat - 0.5) * 1.6;
    final px = center.dx + x3d * radius;
    final py = center.dy + y3d * radius * 0.85;
    final scaleX = (0.3 + (z + 1) / 2 * 0.7);
    final rect = Rect.fromCenter(
      center: Offset(px, py),
      width: radius * w * 2 * scaleX,
      height: radius * h * 2,
    );
    canvas.drawOval(rect, paint);
  }

  @override
  bool shouldRepaint(covariant _GlobePainter oldDelegate) => oldDelegate.rotation != rotation;
}
