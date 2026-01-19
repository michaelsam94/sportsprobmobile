/// Historical match entity - Aggregated historical data
class HistoricalMatch {
  final String id;
  final String homeTeamId;
  final String homeTeamName;
  final String awayTeamId;
  final String awayTeamName;
  final String leagueId;
  final String leagueName;
  final DateTime matchDate;
  final int? homeScore;
  final int? awayScore;
  final String? result; // 'home_win', 'away_win', 'draw'
  final int season;
  final int? week;
  final String? round;
  final Map<String, dynamic>? aggregatedStats;

  const HistoricalMatch({
    required this.id,
    required this.homeTeamId,
    required this.homeTeamName,
    required this.awayTeamId,
    required this.awayTeamName,
    required this.leagueId,
    required this.leagueName,
    required this.matchDate,
    this.homeScore,
    this.awayScore,
    this.result,
    required this.season,
    this.week,
    this.round,
    this.aggregatedStats,
  });

  bool get isHomeWin => result == 'home_win';
  bool get isAwayWin => result == 'away_win';
  bool get isDraw => result == 'draw';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HistoricalMatch &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'HistoricalMatch(id: $id, $homeTeamName vs $awayTeamName)';
}

