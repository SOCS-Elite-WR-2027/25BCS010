import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/country.dart';
import 'globe_painter.dart';

class InteractiveGlobe extends StatefulWidget {
  final List<Country> countries;
  final String? selectedId;
  final ValueChanged<Country> onCountrySelected;
  const InteractiveGlobe({super.key, required this.countries, required this.selectedId, required this.onCountrySelected});

  @override
  State<InteractiveGlobe> createState() => _InteractiveGlobeState();
}

class _InteractiveGlobeState extends State<InteractiveGlobe> {
  double _rotX = -0.2;
  double _rotY = 0.0;
  double _zoom = 1.0;
  bool _autoSpin = true;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 40), (_) {
      if (_autoSpin && mounted) setState(() => _rotY += 0.01);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      LayoutBuilder(builder: (context, constraints) {
        final size = Size(constraints.maxWidth, math.min(constraints.maxWidth, 360));
        return GestureDetector(
          onPanUpdate: (d) => setState(() { _autoSpin = false; _rotY += d.delta.dx * 0.01; _rotX = (_rotX + d.delta.dy * 0.01).clamp(-1.2, 1.2); }),
          onTapUp: (d) {
            final id = GlobePainter.hitTestCountry(d.localPosition, size, _rotX, _rotY, _zoom, widget.countries);
            if (id != null) {
              final c = widget.countries.firstWhere((e) => e.id == id);
              widget.onCountrySelected(c);
            }
          },
          child: SizedBox(width: size.width, height: size.height, child: CustomPaint(painter: GlobePainter(rotationX: _rotX, rotationY: _rotY, zoom: _zoom, countries: widget.countries, selectedId: widget.selectedId))),
        );
      }),
      const SizedBox(height: 8),
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        IconButton(onPressed: () => setState(() => _zoom = (_zoom - 0.1).clamp(0.7, 1.8)), icon: const Icon(Icons.zoom_out)),
        IconButton(onPressed: () => setState(() => _autoSpin = !_autoSpin), icon: Icon(_autoSpin ? Icons.pause_circle : Icons.play_circle)),
        IconButton(onPressed: () => setState(() => _zoom = (_zoom + 0.1).clamp(0.7, 1.8)), icon: const Icon(Icons.zoom_in)),
        IconButton(
          tooltip: 'Reset globe view',
          onPressed: () => setState(() { _rotX = -0.2; _rotY = 0.0; _zoom = 1.0; }),
          icon: const Icon(Icons.restart_alt),
        ),
      ]),
      Text('Drag to spin • Tap a pin • ${_autoSpin ? 'Auto-spinning' : 'Paused'}', style: const TextStyle(fontSize: 12)),
    ]);
  }
}
