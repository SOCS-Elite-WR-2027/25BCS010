import 'package:flutter/material.dart';
import '../data/countries_data.dart';
import '../services/progress_store.dart';
import 'country_detail_screen.dart';
import 'globe_screen.dart';
import 'leaderboard_screen.dart';
import 'passport_screen.dart';
import 'quiz_hub_screen.dart';
import 'trips_screen.dart';
import '../widgets/app_logo.dart';

class HomeShell extends StatefulWidget {
  final ProgressStore store;
  const HomeShell({super.key, required this.store});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      GlobeScreen(store: widget.store),
      QuizHubScreen(store: widget.store),
      TripsScreen(store: widget.store),
      LeaderboardScreen(store: widget.store),
      PassportScreen(store: widget.store),
    ];
    final titles = ['GeoGlobeKids', 'Geography Quizzes', 'Virtual Trips', 'Kids Leaderboard', 'My Passport'];
    return Scaffold(
      appBar: AppBar(
        leading: const Padding(padding: EdgeInsets.all(8), child: AppLogo(size: 36)),
        title: Text(titles[_index]),
        actions: [
          if (_index == 0)
            IconButton(
              icon: const Icon(Icons.search),
              tooltip: 'Find a country',
              onPressed: () async {
                final c = await showSearch(context: context, delegate: _CountrySearchDelegate());
                if (c != null && mounted) {
                  await widget.store.visitCountry(c.id, stampTitle: c.name, emoji: c.flagEmoji, continent: c.continent);
                  if (context.mounted) Navigator.of(context).push(MaterialPageRoute(builder: (_) => CountryDetailScreen(countryId: c.id, store: widget.store)));
                }
              },
            ),
        ],
      ),
      body: SafeArea(child: pages[_index]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.public), label: 'Globe'),
          NavigationDestination(icon: Icon(Icons.quiz_outlined), selectedIcon: Icon(Icons.quiz), label: 'Quizzes'),
          NavigationDestination(icon: Icon(Icons.flight_takeoff_outlined), selectedIcon: Icon(Icons.flight_takeoff), label: 'Trips'),
          NavigationDestination(icon: Icon(Icons.leaderboard_outlined), selectedIcon: Icon(Icons.leaderboard), label: 'Leaders'),
          NavigationDestination(icon: Icon(Icons.badge_outlined), selectedIcon: Icon(Icons.badge), label: 'Passport'),
        ],
      ),
    );
  }
}

class _CountrySearchDelegate extends SearchDelegate<dynamic> {
  @override
  List<Widget>? buildActions(BuildContext context) => [IconButton(onPressed: () => query = '', icon: const Icon(Icons.clear))];
  @override
  Widget? buildLeading(BuildContext context) => IconButton(onPressed: () => close(context, null), icon: const Icon(Icons.arrow_back));
  @override
  Widget buildResults(BuildContext context) => _list(context);
  @override
  Widget buildSuggestions(BuildContext context) => _list(context);
  Widget _list(BuildContext context) {
    final q = query.toLowerCase();
    final results = kCountries.where((c) => c.name.toLowerCase().contains(q) || c.capital.toLowerCase().contains(q) || c.continent.toLowerCase().contains(q)).toList();
    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, i) {
        final c = results[i];
        return ListTile(
          leading: Text(c.flagEmoji, style: const TextStyle(fontSize: 28)),
          title: Text(c.name),
          subtitle: Text('${c.continent} • ${c.capital}'),
          onTap: () => close(context, c),
        );
      },
    );
  }
}
