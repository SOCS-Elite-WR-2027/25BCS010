import 'package:flutter/material.dart';
import '../data/countries_data.dart';
import '../models/country.dart';
import '../services/progress_store.dart';
import '../widgets/continent_chip_bar.dart';
import '../widgets/country_card.dart';
import '../widgets/interactive_globe.dart';
import '../widgets/stat_pill.dart';
import 'country_detail_screen.dart';
import '../widgets/app_logo.dart';

class GlobeScreen extends StatefulWidget {
  final ProgressStore store;
  const GlobeScreen({super.key, required this.store});

  @override
  State<GlobeScreen> createState() => _GlobeScreenState();
}

class _GlobeScreenState extends State<GlobeScreen> {
  String _continent = 'All';
  String _query = '';
  String? _selectedId;

  @override
  Widget build(BuildContext context) {
    final continents = ['All', ...kContinents];
    final filtered = kCountries.where((c) {
      final matchContinent = matchesContinent(c, _continent);
      final q = _query.trim().toLowerCase();
      final matchQuery = q.isEmpty ||
          c.name.toLowerCase().contains(q) ||
          c.capital.toLowerCase().contains(q) ||
          c.language.toLowerCase().contains(q) ||
          c.funFact.toLowerCase().contains(q);
      return matchContinent && matchQuery;
    }).toList();
    final selected = _selectedId == null ? null : kCountries.where((c) => c.id == _selectedId).cast<Country?>().firstWhere((e) => true, orElse: () => null);
    final visited = widget.store.progress.visitedCountryIds.length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(children: [
          const AppLogo(size: 44),
          const SizedBox(width: 12),
          Expanded(child: Text('Explore the World 🌍', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900))),
        ]),
        const SizedBox(height: 6),
        const Text('Spin the globe, tap a pin, and discover amazing places!'),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: [
          StatPill(label: 'Visited', value: '$visited/${kCountries.length}', icon: Icons.public),
          StatPill(label: 'Stamps', value: '${widget.store.progress.stamps.length}', icon: Icons.approval),
          StatPill(label: 'Rank', value: widget.store.rank, icon: Icons.emoji_events),
        ]),
        const SizedBox(height: 12),
        TextField(
          decoration: InputDecoration(
            hintText: 'Search a country or capital...',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
          ),
          onChanged: (v) => setState(() => _query = v),
        ),
        const SizedBox(height: 12),
        ContinentChipBar(continents: continents, selected: _continent, onSelected: (v) => setState(() => _continent = v)),
        const SizedBox(height: 12),
        Card(child: Padding(padding: const EdgeInsets.all(12), child: InteractiveGlobe(
          countries: filtered,
          selectedId: _selectedId,
          onCountrySelected: (c) async {
            setState(() => _selectedId = c.id);
            await widget.store.visitCountry(c.id, stampTitle: c.name, emoji: c.flagEmoji, continent: c.continent);
            if (mounted) _open(c);
          },
        ))),
        if (selected != null) ...[
          const SizedBox(height: 12),
          Card(child: ListTile(
            leading: Text(selected.flagEmoji, style: const TextStyle(fontSize: 30)),
            title: Text(selected.name, style: const TextStyle(fontWeight: FontWeight.w800)),
            subtitle: Text('${selected.capital} • ${selected.language} • Tap to open details'),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () => _open(selected),
          )),
        ],
        const SizedBox(height: 16),
        Text('Countries', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),
        ...filtered.map((c) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: CountryCard(country: c, visited: widget.store.isVisited(c.id), onTap: () async {
            await widget.store.visitCountry(c.id, stampTitle: c.name, emoji: c.flagEmoji, continent: c.continent);
            if (mounted) _open(c);
          }),
        )),
      ],
    );
  }

  void _open(Country c) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => CountryDetailScreen(countryId: c.id, store: widget.store)));
  }
}
