import 'package:flutter/material.dart';
import '../data/countries_data.dart';
import '../services/progress_store.dart';
import '../widgets/stamp_badge.dart';
import '../widgets/stat_pill.dart';
import 'country_detail_screen.dart';

class PassportScreen extends StatelessWidget {
  final ProgressStore store;
  const PassportScreen({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    final p = store.progress;
    final visited = p.visitedCountryIds.length;
    final total = kCountries.length;
    final stamps = p.stamps;
    final grouped = <String, List<dynamic>>{};
    for (final s in stamps) {
      grouped.putIfAbsent(s.continent, () => []).add(s);
    }
    final continents = grouped.keys.toList()..sort();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(child: Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Explorer Passport', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 6),
          Text('Rank: ${store.rank}', style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.w800, fontSize: 16)),
          const SizedBox(height: 12),
          Wrap(spacing: 8, runSpacing: 8, children: [
            StatPill(label: 'Visited', value: '$visited/$total', icon: Icons.public),
            StatPill(label: 'Stamps', value: '${stamps.length}', icon: Icons.approval),
            StatPill(label: 'Stars', value: '${p.totalStars}', icon: Icons.star),
            StatPill(label: 'Correct', value: '${p.totalCorrectAnswers}', icon: Icons.check_circle),
          ]),
          const SizedBox(height: 14),
          LinearProgressIndicator(value: total == 0 ? 0 : visited / total, minHeight: 10, borderRadius: BorderRadius.circular(8)),
          const SizedBox(height: 6),
          Text('${((visited / total) * 100).round()}% of the world explored'),
        ]))),
        const SizedBox(height: 16),
        Row(children: [
          Text('My Stamps', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
          const Spacer(),
          PopupMenuButton<ThemeMode>(
            icon: const Icon(Icons.color_lens_outlined),
            onSelected: store.setThemeMode,
            itemBuilder: (_) => const [
              PopupMenuItem(value: ThemeMode.system, child: Text('System theme')),
              PopupMenuItem(value: ThemeMode.light, child: Text('Light theme')),
              PopupMenuItem(value: ThemeMode.dark, child: Text('Dark theme')),
            ],
          ),
          IconButton(icon: const Icon(Icons.restart_alt), tooltip: 'Reset progress', onPressed: () async {
            final ok = await showDialog<bool>(context: context, builder: (_) => AlertDialog(
              title: const Text('Reset progress?'),
              content: const Text('This will clear stamps, trips, and quiz scores on this device.'),
              actions: [TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')), FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Reset'))],
            ));
            if (ok == true) await store.reset();
          }),
        ]),
        const SizedBox(height: 8),
        if (stamps.isEmpty)
          const Card(child: Padding(padding: EdgeInsets.all(24), child: Center(child: Text('No stamps yet. Explore a country or finish a trip! 🧭', textAlign: TextAlign.center))))
        else ...[
          for (final continent in continents) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(continent, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
            ),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: grouped[continent]!.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 0.82),
              itemBuilder: (context, i) {
                final s = grouped[continent]![i];
                return StampBadge(stamp: s, onTap: () {
                  if (s.kind == 'country') {
                    final id = s.id.replaceFirst('country_', '');
                    final exists = kCountries.any((c) => c.id == id);
                    if (exists) Navigator.of(context).push(MaterialPageRoute(builder: (_) => CountryDetailScreen(countryId: id, store: store)));
                  }
                });
              },
            ),
          ],
        ],
      ],
    );
  }
}
