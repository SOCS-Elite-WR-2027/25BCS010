import 'package:flutter/material.dart';
import '../data/countries.dart';
import '../models/country.dart';
import '../state/app_state.dart';
import '../widgets/globe_view.dart';
import 'country_detail_screen.dart';
import 'quiz_screen.dart';
import 'passport_screen.dart';
import 'trip_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      _ExploreTab(onOpenCountry: _openCountry),
      QuizScreen(onOpenPassport: () => setState(() => _index = 2)),
      const PassportScreen(),
      const TripScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('🌍 ', style: TextStyle(fontSize: 24)),
            Text('GeoGlobeKids'),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Builder(
              builder: (context) {
                final app = AppStateScope.of(context);
                return Chip(
                  avatar: const Text('⭐'),
                  label: Text(
                    '${app.visitedCount}/${app.countries.length}',
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1E88E5)),
                  ),
                  backgroundColor: Colors.white,
                  side: BorderSide.none,
                );
              },
            ),
          ),
        ],
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: pages[_index],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFBBDEFB),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.public_outlined), selectedIcon: Icon(Icons.public), label: 'Explore'),
          NavigationDestination(icon: Icon(Icons.quiz_outlined), selectedIcon: Icon(Icons.quiz), label: 'Quiz'),
          NavigationDestination(icon: Icon(Icons.badge_outlined), selectedIcon: Icon(Icons.badge), label: 'Passport'),
          NavigationDestination(icon: Icon(Icons.flight_takeoff_outlined), selectedIcon: Icon(Icons.flight_takeoff), label: 'Trip'),
        ],
      ),
    );
  }

  void _openCountry(Country country) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => CountryDetailScreen(countryId: country.id)),
    );
  }
}

class _ExploreTab extends StatefulWidget {
  final ValueChanged<Country> onOpenCountry;
  const _ExploreTab({required this.onOpenCountry});

  @override
  State<_ExploreTab> createState() => _ExploreTabState();
}

class _ExploreTabState extends State<_ExploreTab> {
  String? _selectedId;
  String _filter = 'All';

  @override
  Widget build(BuildContext context) {
    final app = AppStateScope.of(context);
    final continents = ['All', ...{for (final c in kCountries) c.continent}];
    final filtered = _filter == 'All' ? kCountries : kCountries.where((c) => c.continent == _filter).toList();
    final selected = _selectedId == null ? null : app.byId(_selectedId!);

    return ListView(
      key: const ValueKey('explore'),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        _WelcomeBanner(visited: app.visitedCount, total: kCountries.length, rank: app.explorerRank),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text('Spin the Globe', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF0D47A1))),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(color: const Color(0xFFE3F2FD), borderRadius: BorderRadius.circular(20)),
                      child: const Text('Tap a flag!', style: TextStyle(color: Color(0xFF1565C0), fontWeight: FontWeight.w700, fontSize: 12)),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                GlobeView(
                  selectedId: _selectedId,
                  onCountrySelected: (c) {
                    setState(() => _selectedId = c.id);
                    AppStateScope.read(context).visitCountry(c.id);
                  },
                ),
                if (selected != null) ...[
                  const SizedBox(height: 12),
                  _SelectedCountryCard(country: selected, onOpen: () => widget.onOpenCountry(selected)),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            const Text('Countries to Discover', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF0D47A1))),
            const Spacer(),
            Text('${filtered.length} places', style: const TextStyle(color: Color(0xFF607D8B), fontWeight: FontWeight.w600)),
          ],
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final c in continents)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(c),
                    selected: _filter == c,
                    onSelected: (_) => setState(() => _filter = c),
                    selectedColor: const Color(0xFF1E88E5),
                    labelStyle: TextStyle(
                      color: _filter == c ? Colors.white : const Color(0xFF37474F),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ...filtered.map((country) => _CountryListTile(
              country: country,
              visited: app.isVisited(country.id),
              onTap: () {
                setState(() => _selectedId = country.id);
                AppStateScope.read(context).visitCountry(country.id);
                widget.onOpenCountry(country);
              },
            )),
      ],
    );
  }
}

class _WelcomeBanner extends StatelessWidget {
  final int visited;
  final int total;
  final String rank;
  const _WelcomeBanner({required this.visited, required this.total, required this.rank});

  @override
  Widget build(BuildContext context) {
    final progress = total == 0 ? 0.0 : visited / total;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1E88E5), Color(0xFF26C6DA)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: const Color(0xFF1E88E5).withValues(alpha: 0.3), blurRadius: 12, offset: const Offset(0, 6))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Hello, Explorer! 🧭', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900)),
                    SizedBox(height: 4),
                    Text('Spin the globe and discover our amazing world.', style: TextStyle(color: Colors.white, fontSize: 14)),
                  ],
                ),
              ),
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle),
                child: const Center(child: Text('🌎', style: TextStyle(fontSize: 34))),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              _StatPill(label: 'Visited', value: '$visited/$total'),
              const SizedBox(width: 8),
              _StatPill(label: 'Rank', value: rank),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 10,
              backgroundColor: Colors.white.withValues(alpha: 0.25),
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFFFD54F)),
            ),
          ),
          const SizedBox(height: 6),
          Text('${(progress * 100).round()}% of the world explored!', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12)),
        ],
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  final String label;
  final String value;
  const _StatPill({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(14)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('$label: ', style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w600)),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }
}

class _SelectedCountryCard extends StatelessWidget {
  final Country country;
  final VoidCallback onOpen;
  const _SelectedCountryCard({required this.country, required this.onOpen});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: country.color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: country.color.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          Text(country.flag, style: const TextStyle(fontSize: 40)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(country.name, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: country.color)),
                const SizedBox(height: 2),
                Text('${country.continent} • ${country.capital}', style: const TextStyle(color: Color(0xFF546E7A))),
                const SizedBox(height: 4),
                Text('Say "${country.greeting}"', style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF37474F))),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: onOpen,
            style: ElevatedButton.styleFrom(backgroundColor: country.color, padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10)),
            child: const Text('Visit'),
          ),
        ],
      ),
    );
  }
}

class _CountryListTile extends StatelessWidget {
  final Country country;
  final bool visited;
  final VoidCallback onTap;
  const _CountryListTile({required this.country, required this.visited, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(color: country.color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(16)),
                alignment: Alignment.center,
                child: Text(country.flag, style: const TextStyle(fontSize: 28)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(country.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF263238))),
                    const SizedBox(height: 2),
                    Text(country.continent, style: const TextStyle(color: Color(0xFF607D8B), fontSize: 13)),
                  ],
                ),
              ),
              if (visited)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(14)),
                  child: const Text('Visited ✓', style: TextStyle(color: Color(0xFF2E7D32), fontWeight: FontWeight.w700, fontSize: 12)),
                )
              else
                const Icon(Icons.chevron_right, color: Color(0xFF90A4AE)),
            ],
          ),
        ),
      ),
    );
  }
}
