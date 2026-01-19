/// League entity - Pure Dart class representing a sports league
class League {
  final String id;
  final String name;
  final String? abbreviation;
  final String sport; // e.g., 'football', 'basketball', 'soccer'
  final String? country;
  final String? logoUrl;
  final int? season;
  final bool isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const League({
    required this.id,
    required this.name,
    this.abbreviation,
    required this.sport,
    this.country,
    this.logoUrl,
    this.season,
    this.isActive = true,
    this.createdAt,
    this.updatedAt,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is League &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'League(id: $id, name: $name, sport: $sport)';
}

