import 'package:flutter/material.dart';
import '../data/countries.dart';
import '../state/app_state.dart';
import 'country_detail_screen.dart';

class PassportScreen extends StatelessWidget {
  const PassportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = AppStateScope.of(context);
    final visited = kCountries.where((c) => app.isVisited(c.id)).toList();
    final notVisited = kCountries.where((c) => !app.isVisited(c.id)).toList();

    return ListView(
      key: const ValueKey('passport'),
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF5C6BC0), Color(0xFF26C6DA)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(18)),
                    alignment: Alignment.center,
                    child: const Text('🛂', style: TextStyle(fontSize: 34)),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('My Explorer Passport', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900)),
                        const SizedBox(height: 4),
                        Text('${app.stampCount} of ${kCountries.length} stamps collected', style: const TextStyle(color: Colors.white, fontSize: 14)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  _Badge(label: 'Rank', value: app.explorerRank),
                  const SizedBox(width: 8),
                  _Badge(label: 'Stamps', value: '${app.stampCount}'),
                  const SizedBox(width: 8),
                  _Badge(label: 'Favorites', value: '${app.favoriteIds.length}'),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Text('Collected Stamps', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF263238))),
        const SizedBox(height: 4),
        const Text('Tap a stamp to revisit the country.', style: TextStyle(color: Color(0xFF607D8B))),
        const SizedBox(height: 12),
        if (visited.isEmpty)
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFE0E0E0))),
            child: const Column(
              children: [
                Text('🧳', style: TextStyle(fontSize: 48)),
                SizedBox(height: 10),
                Text('No stamps yet!', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF37474F))),
                SizedBox(height: 6),
                Text('Explore the globe or take a quiz to earn your first stamp.', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFF607D8B))),
              ],
            ),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: visited.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.85,
            ),
            itemBuilder: (context, index) {
              final c = visited[index];
              return InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => CountryDetailScreen(countryId: c.id))),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: c.color.withValues(alpha: 0.5), width: 2),
                    boxShadow: [BoxShadow(color: c.color.withValues(alpha: 0.12), blurRadius: 8, offset: const Offset(0, 3))],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(c.flag, style: const TextStyle(fontSize: 36)),
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Text(
                          c.name,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Color(0xFF37474F)),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(10)),
                        child: const Text('STAMPED', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w900, color: Color(0xFF2E7D32), letterSpacing: 0.5)),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        const SizedBox(height: 22),
        const Text('Still to Explore', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF263238))),
        const SizedBox(height: 10),
        if (notVisited.isEmpty)
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(18)),
            child: const Row(
              children: [
                Text('🎉', style: TextStyle(fontSize: 30)),
                SizedBox(width: 12),
                Expanded(child: Text('Amazing! You collected every stamp. You are a World Explorer!', style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF2E7D32)))),
              ],
            ),
          )
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final c in notVisited)
                ActionChip(
                  avatar: Text(c.flag),
                  label: Text(c.name),
                  onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => CountryDetailScreen(countryId: c.id))),
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: Color(0xFFE0E0E0)),
                ),
            ],
          ),
        const SizedBox(height: 16),
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  final String label;
  final String value;
  const _Badge({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.18), borderRadius: BorderRadius.circular(14)),
        child: Column(
          children: [
            Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 14), textAlign: TextAlign.center),
            const SizedBox(height: 2),
            Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}
