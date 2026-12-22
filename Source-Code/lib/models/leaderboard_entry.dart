class LeaderboardEntry {
  final String name;
  final int stars;
  final int visited;
  final bool isPlayer;

  const LeaderboardEntry({
    required this.name,
    required this.stars,
    required this.visited,
    this.isPlayer = false,
  });
}
