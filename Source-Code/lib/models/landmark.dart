class Landmark {
  final String name;
  final String description;
  final String emoji;

  const Landmark({required this.name, required this.description, required this.emoji});

  Map<String, dynamic> toJson() => {'name': name, 'description': description, 'emoji': emoji};

  factory Landmark.fromJson(Map<String, dynamic> json) => Landmark(
        name: json['name'] as String? ?? '',
        description: json['description'] as String? ?? '',
        emoji: json['emoji'] as String? ?? '📍',
      );
}
