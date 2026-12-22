class TripStop {
  final String countryId;
  final String storyLine;
  final String funPrompt;

  const TripStop({required this.countryId, required this.storyLine, required this.funPrompt});

  Map<String, dynamic> toJson() => {'countryId': countryId, 'storyLine': storyLine, 'funPrompt': funPrompt};

  factory TripStop.fromJson(Map<String, dynamic> json) => TripStop(
        countryId: json['countryId'] as String? ?? '',
        storyLine: json['storyLine'] as String? ?? '',
        funPrompt: json['funPrompt'] as String? ?? '',
      );
}

class VirtualTrip {
  final String id;
  final String title;
  final String region;
  final String emoji;
  final String durationLabel;
  final int accentColorHex;
  final List<TripStop> stops;

  const VirtualTrip({
    required this.id,
    required this.title,
    required this.region,
    required this.emoji,
    required this.durationLabel,
    required this.accentColorHex,
    required this.stops,
  });
}
