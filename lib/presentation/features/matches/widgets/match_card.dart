import 'package:flutter/material.dart';
import '../../../../domain/entities/match.dart';
import '../pages/match_details_page.dart';

/// Widget to display a match card
class MatchCard extends StatelessWidget {
  final Match match;

  const MatchCard({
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
            if (match.status != null) Text('Status: ${match.status}'),
            if (match.leagueName != null) Text('League: ${match.leagueName}'),
            Text('Date: ${_formatDate(match.scheduledTime)}'),
            if (match.homeScore != null && match.awayScore != null)
              Text(
                'Score: ${match.homeScore} - ${match.awayScore}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
          ],
        ),
        trailing: match.isLive
            ? const Chip(
                label: Text('LIVE'),
                backgroundColor: Colors.red,
                labelStyle: TextStyle(color: Colors.white),
              )
            : null,
        onTap: () {
          // Navigate to match details
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MatchDetailsPage(matchId: match.id),
            ),
          );
        },
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }
}

