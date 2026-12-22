import 'package:flutter/material.dart';
import '../data/countries_data.dart';
import '../data/leaderboard_data.dart';
import '../models/leaderboard_entry.dart';
import '../services/progress_store.dart';

class LeaderboardScreen extends StatelessWidget {
  final ProgressStore store;
  const LeaderboardScreen({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: store,
      builder: (context, _) {
        final entries = buildLeaderboard(
          playerStars: store.progress.totalStars,
          playerVisited: store.progress.visitedCountryIds.length,
        );
        final topThree = entries.take(3).toList();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Kids Leaderboard 🏆', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
            const SizedBox(height: 6),
            const Text('Practice leaderboard — earn quiz stars and visited country stamps to climb up!'),
            const SizedBox(height: 14),
            Row(children: [
              for (int i = 0; i < topThree.length; i++) ...[
                Expanded(child: _podiumCard(context, entry: topThree[i], rank: i + 1)),
                if (i < topThree.length - 1) const SizedBox(width: 8),
              ],
            ]),
            const SizedBox(height: 18),
            Text('All Explorers (${entries.length})', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            ...entries.asMap().entries.map((e) => _rankRow(context, entry: e.value, rank: e.key + 1)),
            const SizedBox(height: 20),
          ],
        );
      },
    );
  }

  Widget _podiumCard(BuildContext context, {required LeaderboardEntry entry, required int rank}) {
    final medals = ['🥇', '🥈', '🥉'];
    final accent = Theme.of(context).colorScheme.primary;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: entry.isPlayer ? accent.withValues(alpha: 0.14) : Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: entry.isPlayer ? accent : Colors.grey.withValues(alpha: 0.2), width: entry.isPlayer ? 2 : 1),
      ),
      child: Column(children: [
        Text(medals[rank - 1], style: const TextStyle(fontSize: 30)),
        const SizedBox(height: 4),
        Text(entry.name, textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w900)),
        const SizedBox(height: 4),
        Text('⭐ ${entry.stars}', style: TextStyle(fontWeight: FontWeight.w800, color: accent)),
        Text('${entry.visited}/${kCountries.length} visited', style: const TextStyle(fontSize: 11)),
      ]),
    );
  }

  Widget _rankRow(BuildContext context, {required LeaderboardEntry entry, required int rank}) {
    final accent = Theme.of(context).colorScheme.primary;
    return Card(
      color: entry.isPlayer ? accent.withValues(alpha: 0.12) : null,
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: entry.isPlayer ? accent : accent.withValues(alpha: 0.15),
          child: Text('$rank', style: TextStyle(color: entry.isPlayer ? Colors.white : accent, fontWeight: FontWeight.w900)),
        ),
        title: Text(entry.isPlayer ? '${entry.name} 🌟' : entry.name, style: const TextStyle(fontWeight: FontWeight.w800)),
        subtitle: Text('${entry.visited}/${kCountries.length} countries visited'),
        trailing: Text('⭐ ${entry.stars}', style: TextStyle(fontWeight: FontWeight.w900, color: accent)),
      ),
    );
  }
}
