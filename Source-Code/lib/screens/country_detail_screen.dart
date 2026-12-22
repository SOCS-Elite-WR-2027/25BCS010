import 'package:flutter/material.dart';
import '../data/countries_data.dart';
import '../data/trips_data.dart';
import '../services/progress_store.dart';
import 'trip_detail_screen.dart';
import '../widgets/stat_pill.dart';

class CountryDetailScreen extends StatelessWidget {
  final String countryId;
  final ProgressStore store;
  const CountryDetailScreen({super.key, required this.countryId, required this.store});

  @override
  Widget build(BuildContext context) {
    final index = kCountries.indexWhere((c) => c.id == countryId);
    if (index < 0) {
      return Scaffold(
        appBar: AppBar(title: const Text('Country not found')),
        body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Text('🗺️', style: TextStyle(fontSize: 56)),
          const SizedBox(height: 12),
          const Text('We could not find that country.'),
          const SizedBox(height: 12),
          ElevatedButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Go Back')),
        ])),
      );
    }
    final country = kCountries[index];
    final visited = store.isVisited(country.id);
    final latLabel = '${country.latitude.abs().toStringAsFixed(1)}° ${country.latitude >= 0 ? 'N' : 'S'}';
    final lonLabel = '${country.longitude.abs().toStringAsFixed(1)}° ${country.longitude >= 0 ? 'E' : 'W'}';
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
              ])),
            ]),
          ),
          const SizedBox(height: 16),
          Wrap(spacing: 8, runSpacing: 8, children: [
            StatPill(label: 'Capital', value: country.capital, icon: Icons.location_city),
            StatPill(label: 'Language', value: country.language, icon: Icons.translate),
            StatPill(label: 'Continent', value: country.continent, icon: Icons.public),
            StatPill(label: 'Location', value: '$latLabel, $lonLabel', icon: Icons.explore),
          ]),
          const SizedBox(height: 18),
          Text('Fun Fact 💡', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Card(
            color: country.color.withValues(alpha: 0.12),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(children: [
                const Text('✨', style: TextStyle(fontSize: 28)),
                const SizedBox(width: 12),
                Expanded(child: Text(country.funFact, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800))),
              ]),
            ),
          ),
          const SizedBox(height: 12),
          ...kTrips.where((t) => t.stops.any((s) => s.countryId == country.id)).map((t) => Card(
            child: ListTile(
              leading: Text(t.emoji, style: const TextStyle(fontSize: 28)),
              title: Text('Virtual trip: ${t.title}', style: const TextStyle(fontWeight: FontWeight.w800)),
              subtitle: const Text('See this country on an adventure!'),
              trailing: const Icon(Icons.flight_takeoff),
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => TripDetailScreen(tripId: t.id, store: store))),
            ),
          )),
          const SizedBox(height: 90),
        ],
      ),
    );
  }
}
