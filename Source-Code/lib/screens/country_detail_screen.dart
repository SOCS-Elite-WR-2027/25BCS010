import 'package:flutter/material.dart';
import '../data/countries_data.dart';
import '../services/progress_store.dart';
import '../widgets/stat_pill.dart';

class CountryDetailScreen extends StatelessWidget {
  final String countryId;
  final ProgressStore store;
  const CountryDetailScreen({super.key, required this.countryId, required this.store});

  @override
  Widget build(BuildContext context) {
    final country = kCountries.firstWhere((c) => c.id == countryId);
    final visited = store.isVisited(country.id);
    return Scaffold(
      appBar: AppBar(title: Text('${country.flagEmoji} ${country.name}')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await store.visitCountry(country.id, stampTitle: country.name, emoji: country.flagEmoji, continent: country.continent);
          if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Passport stamp collected for ${country.name}!')));
        },
        icon: Icon(visited ? Icons.verified : Icons.approval),
        label: Text(visited ? 'Stamp Collected' : 'Collect Passport Stamp'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(gradient: LinearGradient(colors: [country.color, country.color.withValues(alpha: 0.65)]), borderRadius: BorderRadius.circular(28)),
            child: Row(children: [
              Text(country.flagEmoji, style: const TextStyle(fontSize: 64)),
              const SizedBox(width: 16),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(country.name, style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900)),
                Text(country.continent, style: const TextStyle(color: Colors.white, fontSize: 16)),
                const SizedBox(height: 8),
                Text('Say "${country.greeting}"', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
              ])),
            ]),
          ),
          const SizedBox(height: 16),
          Wrap(spacing: 8, runSpacing: 8, children: [
            StatPill(label: 'Capital', value: country.capital, icon: Icons.location_city),
            StatPill(label: 'Language', value: country.language, icon: Icons.translate),
            StatPill(label: 'Currency', value: country.currency, icon: Icons.payments),
          ]),
          const SizedBox(height: 16),
          Text('Fun Facts', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          ...country.funFacts.map((f) => Card(child: ListTile(leading: const Text('💡', style: TextStyle(fontSize: 24)), title: Text(f)))),
          const SizedBox(height: 12),
          Text('Famous Landmarks', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          ...country.landmarks.map((l) => Card(child: ListTile(leading: Text(l.emoji, style: const TextStyle(fontSize: 28)), title: Text(l.name, style: const TextStyle(fontWeight: FontWeight.w700)), subtitle: Text(l.description)))),
          const SizedBox(height: 12),
          Text('Animals', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 8, children: country.animals.map((a) => Chip(avatar: const Text('🐾'), label: Text(a))).toList()),
          const SizedBox(height: 12),
          Text('Culture Highlights', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          ...country.cultureHighlights.map((c) => Card(child: ListTile(leading: const Text('🎉', style: TextStyle(fontSize: 24)), title: Text(c)))),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}
