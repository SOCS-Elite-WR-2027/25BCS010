import 'package:flutter/material.dart';
import '../data/countries_data.dart';
import '../data/trips_data.dart';
import '../services/progress_store.dart';
import 'country_detail_screen.dart';

class TripDetailScreen extends StatefulWidget {
  final String tripId;
  final ProgressStore store;
  const TripDetailScreen({super.key, required this.tripId, required this.store});

  @override
  State<TripDetailScreen> createState() => _TripDetailScreenState();
}

class _TripDetailScreenState extends State<TripDetailScreen> {
  int _step = 0;

  @override
  Widget build(BuildContext context) {
    final trip = kTrips.firstWhere((t) => t.id == widget.tripId);
    final stop = trip.stops[_step];
    final country = kCountries.firstWhere((c) => c.id == stop.countryId);
    final done = widget.store.isTripCompleted(trip.id);
    return Scaffold(
      appBar: AppBar(title: Text(trip.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          LinearProgressIndicator(value: (_step + 1) / trip.stops.length, minHeight: 10, borderRadius: BorderRadius.circular(8)),
          const SizedBox(height: 12),
          Text('Stop ${_step + 1} of ${trip.stops.length}', style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          Card(child: Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('${country.flagEmoji}  ${country.name}', style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
            const SizedBox(height: 8),
            Text(stop.storyLine, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 12),
            Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Color(trip.accentColorHex).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(14)),
              child: Row(children: [const Text('🎯 ', style: TextStyle(fontSize: 20)), Expanded(child: Text(stop.funPrompt, style: const TextStyle(fontWeight: FontWeight.w700)))])),
            const SizedBox(height: 12),
            Wrap(spacing: 8, runSpacing: 8, children: [
              ActionChip(label: const Text('Open Country'), avatar: const Icon(Icons.public, size: 18), onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => CountryDetailScreen(countryId: country.id, store: widget.store)))),
              ActionChip(label: const Text('Collect Stamp'), avatar: const Icon(Icons.approval, size: 18), onPressed: () async { await widget.store.visitCountry(country.id, stampTitle: country.name, emoji: country.flagEmoji, continent: country.continent); if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Stamp collected for ${country.name}!'))); }),
            ]),
          ]))),
          const SizedBox(height: 16),
          Row(children: [
            Expanded(child: OutlinedButton(onPressed: _step == 0 ? null : () => setState(() => _step--), child: const Text('Back'))),
            const SizedBox(width: 10),
            Expanded(child: ElevatedButton(onPressed: () async {
              if (_step < trip.stops.length - 1) { setState(() => _step++); return; }
              await widget.store.completeTrip(trip.id, title: trip.title, emoji: trip.emoji, region: trip.region);
              if (!mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Trip complete! ${trip.emoji} ${trip.title} stamp earned.')));
              setState(() {});
            }, child: Text(_step < trip.stops.length - 1 ? 'Next Stop' : (done ? 'Trip Completed' : 'Finish Trip')))),
          ]),
        ],
      ),
    );
  }
}
