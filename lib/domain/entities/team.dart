/// Team entity - Pure Dart class representing a team
class Team {
  final String id;
  final String name;
  final String? abbreviation;
  final String? city;
  final String? leagueId;
  final String? leagueName;
  final String? conference;
  final String? division;
  final String? logoUrl;
  final String? stadiumName;
  final int? stadiumCapacity;
  final bool? isActive;
  final Map<String, dynamic>? stats;

  const Team({
    required this.id,
    required this.name,
    this.abbreviation,
    this.city,
    this.leagueId,
    this.leagueName,
    this.conference,
    this.division,
    this.logoUrl,
    this.stadiumName,
    this.stadiumCapacity,
    this.isActive,
    this.stats,
  });

  String get displayName => abbreviation ?? name;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Team &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'Team(id: $id, name: $name)';
}

