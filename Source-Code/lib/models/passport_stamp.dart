class PassportStamp {
  final String id;
  final String kind; // country | trip
  final String title;
  final String emoji;
  final String continent;
  final String earnedAtIso;

  const PassportStamp({
    required this.id,
    required this.kind,
    required this.title,
    required this.emoji,
    required this.continent,
    required this.earnedAtIso,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'kind': kind,
        'title': title,
        'emoji': emoji,
        'continent': continent,
        'earnedAtIso': earnedAtIso,
      };

  factory PassportStamp.fromJson(Map<String, dynamic> json) => PassportStamp(
        id: json['id'] as String? ?? '',
        kind: json['kind'] as String? ?? 'country',
        title: json['title'] as String? ?? '',
        emoji: json['emoji'] as String? ?? '🌍',
        continent: json['continent'] as String? ?? 'World',
        earnedAtIso: json['earnedAtIso'] as String? ?? '',
      );
}
