import 'package:flutter/material.dart';
import '../../../../domain/entities/historical_match.dart';

/// Widget to display a historical match card
class HistoricalMatchCard extends StatelessWidget {
  final HistoricalMatch match;

  const HistoricalMatchCard({
    super.key,
    required this.match,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        title: Text('${match.homeTeamName} vs ${match.awayTeamName}'),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('League: ${match.leagueName}'),
            Text('Date: ${_formatDate(match.matchDate)}'),
            Text('Season: ${match.season}'),
            if (match.homeScore != null && match.awayScore != null)
              Text(
                'Score: ${match.homeScore} - ${match.awayScore}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            if (match.result != null)
              Text(
                'Result: ${_formatResult(match.result!)}',
                style: TextStyle(
                  color: _getResultColor(match.result!),
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  String _formatResult(String result) {
    switch (result) {
      case 'home_win':
        return 'Home Win';
      case 'away_win':
        return 'Away Win';
      case 'draw':
        return 'Draw';
      default:
        return result;
    }
  }

  Color _getResultColor(String result) {
    switch (result) {
      case 'home_win':
        return Colors.green;
      case 'away_win':
        return Colors.blue;
      case 'draw':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
}

