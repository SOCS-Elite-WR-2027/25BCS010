import 'package:flutter/material.dart';

/// Displays the GeoGlobeKids logo image bundled in assets/logo.jpg.
class AppLogo extends StatelessWidget {
  final double size;
  const AppLogo({super.key, this.size = 40});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(size / 4),
      child: Image.asset(
        'assets/logo.jpg',
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Icon(Icons.public, size: size, color: Theme.of(context).colorScheme.primary),
      ),
    );
  }
}
