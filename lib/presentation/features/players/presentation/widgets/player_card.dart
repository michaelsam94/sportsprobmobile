import 'package:flutter/material.dart';
import '../../../../../domain/entities/player.dart';

/// Player card widget
class PlayerCard extends StatelessWidget {
  final Player player;

  const PlayerCard({
    super.key,
    required this.player,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          child: Text(
            player.firstName[0].toUpperCase(),
          ),
        ),
        title: Text(player.fullName),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (player.position != null) Text('Position: ${player.position}'),
            if (player.teamName != null) Text('Team: ${player.teamName}'),
          ],
        ),
        trailing: player.jerseyNumber != null
            ? Text('#${player.jerseyNumber}')
            : null,
        onTap: () {
          // Navigate to player detail page
          // Navigator.push(context, ...);
        },
      ),
    );
  }
}

