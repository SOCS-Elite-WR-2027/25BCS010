import 'package:flutter/material.dart';
import '../data/trips_data.dart';
import '../services/progress_store.dart';
import 'trip_detail_screen.dart';

class TripsScreen extends StatelessWidget {
  final ProgressStore store;
  const TripsScreen({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Virtual Trips', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
        const SizedBox(height: 6),
        const Text('Take guided adventures around the world!'),
        const SizedBox(height: 16),
        ...kTrips.map((t) {
          final done = store.isTripCompleted(t.id);
          return Card(
            margin: const EdgeInsets.only(bottom: 14),
            child: InkWell(
              borderRadius: BorderRadius.circular(24),
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => TripDetailScreen(tripId: t.id, store: store))),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(children: [
                  CircleAvatar(radius: 30, backgroundColor: Color(t.accentColorHex).withValues(alpha: 0.15), child: Text(t.emoji, style: const TextStyle(fontSize: 30))),
                  const SizedBox(width: 14),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(t.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 4),
                    Text('${t.region} • ${t.durationLabel}'),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(value: done ? 1 : 0, minHeight: 8, borderRadius: BorderRadius.circular(8)),
                  ])),
                  const SizedBox(width: 8),
                  Icon(done ? Icons.verified : Icons.arrow_forward_ios, color: done ? Colors.green : Colors.grey),
                ]),
              ),
            ),
          );
        }),
      ],
    );
  }
}
