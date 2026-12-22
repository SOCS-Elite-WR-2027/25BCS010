import 'package:flutter/material.dart';
import '../data/trips_data.dart';
import '../services/progress_store.dart';
import 'trip_detail_screen.dart';

class TripsScreen extends StatelessWidget {
  final ProgressStore store;
  const TripsScreen({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    final completed = kTrips.where((t) => store.isTripCompleted(t.id)).length;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Virtual Trips 🧳', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
        const SizedBox(height: 6),
        const Text('Pack your bags and take guided adventures across the world!'),
        const SizedBox(height: 12),
        Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const Text('🎒', style: TextStyle(fontSize: 32)),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('$completed of ${kTrips.length} trips completed', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
              Text('Collect a special stamp for every finished trip.', style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7), fontSize: 13)),
            ])),
          ]),
          const SizedBox(height: 12),
          LinearProgressIndicator(value: kTrips.isEmpty ? 0 : completed / kTrips.length, minHeight: 10, borderRadius: BorderRadius.circular(8)),
        ]))),
        const SizedBox(height: 16),
        ...kTrips.map((t) {
          final done = store.isTripCompleted(t.id);
          final visitedStops = t.stops.where((s) => store.isVisited(s.countryId)).length;
          final accent = Color(t.accentColorHex);
          return Card(
            margin: const EdgeInsets.only(bottom: 14),
            child: InkWell(
              borderRadius: BorderRadius.circular(24),
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => TripDetailScreen(tripId: t.id, store: store))),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(children: [
                  CircleAvatar(radius: 30, backgroundColor: accent.withValues(alpha: 0.15), child: Text(t.emoji, style: const TextStyle(fontSize: 30))),
                  const SizedBox(width: 14),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(t.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 4),
                    Text('${t.region} • ${t.stops.length} stops • $visitedStops visited'),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(value: visitedStops / t.stops.length, minHeight: 8, borderRadius: BorderRadius.circular(8), color: accent),
                  ])),
                  const SizedBox(width: 8),
                  Column(children: [
                    Icon(done ? Icons.verified : Icons.arrow_forward_ios, color: done ? Colors.green : Colors.grey),
                    if (done) const Text('STAMPED', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w900, color: Colors.green)),
                  ]),
                ]),
              ),
            ),
          );
        }),
      ],
    );
  }
}
