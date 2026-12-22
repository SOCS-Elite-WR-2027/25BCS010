import 'package:flutter/material.dart';
import '../data/countries.dart';
import '../state/app_state.dart';

class CountryDetailScreen extends StatelessWidget {
  final String countryId;
  const CountryDetailScreen({super.key, required this.countryId});

  @override
  Widget build(BuildContext context) {
    final app = AppStateScope.of(context);
    final country = app.byId(countryId);
    if (country == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Country')),
        body: const Center(child: Text('Country not found.')),
      );
    }
    final visited = app.isVisited(country.id);
    final fav = app.isFavorite(country.id);

    return Scaffold(
      appBar: AppBar(
        title: Text('${country.flag}  ${country.name}'),
        backgroundColor: country.color,
        actions: [
          IconButton(
            tooltip: fav ? 'Remove favorite' : 'Add to favorites',
            onPressed: () => AppStateScope.read(context).toggleFavorite(country.id),
            icon: Icon(fav ? Icons.favorite : Icons.favorite_border),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [country.color, country.color.withValues(alpha: 0.7)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              children: [
                Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.22), shape: BoxShape.circle),
                  alignment: Alignment.center,
                  child: Text(country.flag, style: const TextStyle(fontSize: 48)),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(country.name, style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w900)),
                      const SizedBox(height: 4),
                      Text(country.continent, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
                        child: Text(
                          visited ? 'Passport stamp earned! ✅' : 'New discovery awaits!',
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          _SectionTitle(icon: Icons.place, color: country.color, title: 'Quick Facts'),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _FactCard(icon: '🏛️', label: 'Capital', value: country.capital, color: country.color),
              _FactCard(icon: '🗣️', label: 'Language', value: country.language, color: country.color),
              _FactCard(icon: '👋', label: 'Greeting', value: country.greeting, color: country.color),
              _FactCard(icon: '🏟️', label: 'Landmark', value: country.landmark, color: country.color),
              _FactCard(icon: '🐾', label: 'Famous Animal', value: country.animal, color: country.color),
              _FactCard(icon: '🍽️', label: 'Yummy Food', value: country.food, color: country.color),
            ],
          ),
          const SizedBox(height: 18),
          _SectionTitle(icon: Icons.lightbulb, color: const Color(0xFFFFB300), title: 'Fun Fact'),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF8E1),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFFFE082)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('💡', style: TextStyle(fontSize: 28)),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    country.funFact,
                    style: const TextStyle(fontSize: 15, height: 1.4, color: Color(0xFF5D4037), fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          _SectionTitle(icon: Icons.flight_takeoff, color: const Color(0xFF26A69A), title: 'Virtual Trip'),
          const SizedBox(height: 10),
          _VirtualTripCard(countryName: country.name, flag: country.flag, landmark: country.landmark, animal: country.animal, food: country.food, greeting: country.greeting, color: country.color),
          const SizedBox(height: 20),
          if (!visited)
            ElevatedButton.icon(
              onPressed: () {
                AppStateScope.read(context).visitCountry(country.id);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Stamp collected for ${country.name}! ${country.flag}'),
                    backgroundColor: const Color(0xFF43A047),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              icon: const Icon(Icons.verified),
              label: const Text('Collect Passport Stamp'),
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF43A047), minimumSize: const Size.fromHeight(52)),
            )
          else
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(16)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.check_circle, color: Color(0xFF2E7D32)),
                  const SizedBox(width: 8),
                  Text('You visited ${country.name}! Stamp in your passport.', style: const TextStyle(color: Color(0xFF2E7D32), fontWeight: FontWeight.w700)),
                ],
              ),
            ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  const _SectionTitle({required this.icon, required this.color, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: color),
        const SizedBox(width: 8),
        Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF263238))),
      ],
    );
  }
}

class _FactCard extends StatelessWidget {
  final String icon;
  final String label;
  final String value;
  final Color color;
  const _FactCard({required this.icon, required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 170,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: color.withValues(alpha: 0.2)),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 3))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(icon, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 8),
            Text(label, style: TextStyle(color: color, fontWeight: FontWeight.w700, fontSize: 12)),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF37474F))),
          ],
        ),
      ),
    );
  }
}

class _VirtualTripCard extends StatelessWidget {
  final String countryName;
  final String flag;
  final String landmark;
  final String animal;
  final String food;
  final String greeting;
  final Color color;
  const _VirtualTripCard({required this.countryName, required this.flag, required this.landmark, required this.animal, required this.food, required this.greeting, required this.color});

  @override
  Widget build(BuildContext context) {
    final stops = [
      ('🛬', 'You arrive in $countryName and say "$greeting"'),
      ('📸', 'You visit $landmark and take an amazing photo!'),
      ('🐾', 'You spot a $animal in the wild. Wow!'),
      ('🍽️', 'Time to taste $food. Delicious!'),
      ('🎒', 'Trip complete! You earned a $countryName stamp $flag'),
    ];
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Column(
        children: [
          for (int i = 0; i < stops.length; i++)
            Padding(
              padding: EdgeInsets.only(bottom: i == stops.length - 1 ? 0 : 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, border: Border.all(color: color.withValues(alpha: 0.4))),
                        alignment: Alignment.center,
                        child: Text(stops[i].$1, style: const TextStyle(fontSize: 18)),
                      ),
                      if (i < stops.length - 1)
                        Container(width: 2, height: 20, color: color.withValues(alpha: 0.25)),
                    ],
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(stops[i].$2, style: const TextStyle(fontSize: 14, height: 1.35, color: Color(0xFF37474F), fontWeight: FontWeight.w500)),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
