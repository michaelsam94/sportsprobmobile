/// Match entity - Pure Dart class representing a match/game
class Match {
  final String id;
  final String homeTeamId;
  final String homeTeamName;
  final String awayTeamId;
  final String awayTeamName;
  final DateTime scheduledTime;
  final String? status; // scheduled, live, finished, postponed
  final String? leagueId;
  final String? leagueName;
  final int? homeScore;
  final int? awayScore;
  final String? venue;
  final int? season;
  final int? week;
  final String? round;
  final String? matchType; // regular, playoff, final
  final bool? isPlayoff;
  final String? weatherCondition;
  final double? temperature;
  final double? humidity;
  final double? windSpeed;
  final double? homeTeamOdds;
  final double? awayTeamOdds;
  final double? drawOdds;
  final Map<String, dynamic>? stats;

  const Match({
    required this.id,
    required this.homeTeamId,
    required this.homeTeamName,
    required this.awayTeamId,
    required this.awayTeamName,
    required this.scheduledTime,
    this.status,
    this.leagueId,
    this.leagueName,
    this.homeScore,
    this.awayScore,
    this.venue,
    this.season,
    this.week,
    this.round,
    this.matchType,
    this.isPlayoff,
    this.weatherCondition,
    this.temperature,
    this.humidity,
    this.windSpeed,
    this.homeTeamOdds,
    this.awayTeamOdds,
    this.drawOdds,
    this.stats,
  });

  bool get isLive => status == 'live';
  bool get isFinished => status == 'finished';
  bool get isScheduled => status == 'scheduled' || status == null;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Match &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'Match(id: $id, $homeTeamName vs $awayTeamName)';
}

