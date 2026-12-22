import 'package:flutter/material.dart';
import '../models/country.dart';

class CountryCard extends StatelessWidget {
  final Country country;
  final bool visited;
  final VoidCallback onTap;
  const CountryCard({super.key, required this.country, required this.visited, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(children: [
            Container(
              width: 56, height: 56,
              decoration: BoxDecoration(color: country.color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(16)),
              alignment: Alignment.center,
              child: Text(country.flagEmoji, style: const TextStyle(fontSize: 30)),
            ),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(country.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
              const SizedBox(height: 2),
              Text('${country.continent} • ${country.capital}', style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7))),
            ])),
            Icon(visited ? Icons.verified : Icons.chevron_right, color: visited ? Colors.green : Colors.grey),
          ]),
        ),
      ),
    );
  }
}
