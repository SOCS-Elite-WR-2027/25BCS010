import '../models/leaderboard_entry.dart';

/// Kids leaderboard test data.
const List<String> kLeaderboardKids = [
  'Aarav',
  'Diya',
  'Arjun',
  'Meera',
  'Vihaan',
  'Ananya',
  'Kabir',
  'Ishita',
  'Aditya',
  'Sara',
];

/// Deterministic practice scores for the 10 leaderboard kids.
const Map<String, int> kLeaderboardSampleStars = {
  'Aarav': 96,
  'Diya': 92,
  'Arjun': 88,
  'Meera': 85,
  'Vihaan': 81,
  'Ananya': 77,
  'Kabir': 72,
  'Ishita': 68,
  'Aditya': 63,
  'Sara': 59,
};

/// Builds a ranked leaderboard by combining the kids test data with
/// the local explorer's saved stars and visited countries.
List<LeaderboardEntry> buildLeaderboard({required int playerStars, required int playerVisited}) {
  final entries = <LeaderboardEntry>[
    for (final name in kLeaderboardKids)
      LeaderboardEntry(
        name: name,
        stars: kLeaderboardSampleStars[name] ?? 0,
        visited: ((kLeaderboardSampleStars[name] ?? 0) / 5).round().clamp(1, 20),
      ),
    LeaderboardEntry(
      name: 'You',
      stars: playerStars,
      visited: playerVisited,
      isPlayer: true,
    ),
  ];
  entries.sort((a, b) => b.stars.compareTo(a.stars));
  return entries;
}
