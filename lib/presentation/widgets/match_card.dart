import 'package:flutter/material.dart';
import '../../../domain/entities/match.dart';
import '../core/responsive/responsive.dart';
import '../core/theme/app_colors.dart';

/// Enhanced match card widget with Material 3 design
class MatchCard extends StatelessWidget {
  final Match match;
  final VoidCallback? onTap;
  final bool showDetails;

  const MatchCard({
    super.key,
    required this.match,
    this.onTap,
    this.showDetails = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final responsive = context.responsive;

    return Card(
      elevation: 2,
      margin: EdgeInsets.only(
        left: responsive.padding.left,
        right: responsive.padding.right,
        top: 8,
        bottom: 8,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with status
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (match.leagueName != null)
                    Chip(
                      label: Text(
                        match.leagueName!,
                        style: theme.textTheme.labelSmall,
                      ),
                      backgroundColor: theme.colorScheme.surfaceVariant,
                    ),
                  if (match.isLive)
                    _LiveIndicator()
                  else if (match.status != null)
                    _StatusChip(status: match.status!),
                ],
              ),
              const SizedBox(height: 12),

              // Teams and score
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: _TeamSection(
                      teamName: match.homeTeamName,
                      score: match.homeScore,
                      isHome: true,
                    ),
                  ),
                  _ScoreSection(
                    homeScore: match.homeScore,
                    awayScore: match.awayScore,
                    isLive: match.isLive,
                  ),
                  Expanded(
                    child: _TeamSection(
                      teamName: match.awayTeamName,
                      score: match.awayScore,
                      isHome: false,
                    ),
                  ),
                ],
              ),

              // Additional details
              if (showDetails) ...[
                const Divider(height: 24),
                _MatchDetails(match: match),
              ],

              // Time and venue
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(
                    Icons.access_time,
                    size: 16,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    _formatDateTime(match.scheduledTime),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  if (match.venue != null) ...[
                    const SizedBox(width: 16),
                    Icon(
                      Icons.location_on,
                      size: 16,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        match.venue!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final matchDate = DateTime(dateTime.year, dateTime.month, dateTime.day);

    if (matchDate == today) {
      return 'Today, ${_formatTime(dateTime)}';
    } else if (matchDate == today.add(const Duration(days: 1))) {
      return 'Tomorrow, ${_formatTime(dateTime)}';
    } else {
      return '${dateTime.day}/${dateTime.month}/${dateTime.year}, ${_formatTime(dateTime)}';
    }
  }

  String _formatTime(DateTime dateTime) {
    return '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }
}

/// Live match indicator
class _LiveIndicator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.live,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          const Text(
            'LIVE',
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

/// Status chip
class _StatusChip extends StatelessWidget {
  final String status;

  const _StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Color backgroundColor;
    Color textColor;

    switch (status.toLowerCase()) {
      case 'scheduled':
        backgroundColor = AppColors.scheduled.withOpacity(0.1);
        textColor = AppColors.scheduled;
        break;
      case 'finished':
        backgroundColor = AppColors.finished.withOpacity(0.1);
        textColor = AppColors.finished;
        break;
      default:
        backgroundColor = theme.colorScheme.surfaceVariant;
        textColor = theme.colorScheme.onSurfaceVariant;
    }

    return Chip(
      label: Text(
        status.toUpperCase(),
        style: TextStyle(
          color: textColor,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
      backgroundColor: backgroundColor,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    );
  }
}

/// Team section
class _TeamSection extends StatelessWidget {
  final String teamName;
  final int? score;
  final bool isHome;

  const _TeamSection({
    required this.teamName,
    this.score,
    required this.isHome,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: isHome ? CrossAxisAlignment.start : CrossAxisAlignment.end,
      children: [
        Text(
          teamName,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
          textAlign: isHome ? TextAlign.left : TextAlign.right,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        if (score != null) ...[
          const SizedBox(height: 4),
          Text(
            score.toString(),
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary,
            ),
          ),
        ],
      ],
    );
  }
}

/// Score section
class _ScoreSection extends StatelessWidget {
  final int? homeScore;
  final int? awayScore;
  final bool isLive;

  const _ScoreSection({
    this.homeScore,
    this.awayScore,
    required this.isLive,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          if (homeScore != null && awayScore != null)
            Text(
              '$homeScore - $awayScore',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: isLive ? AppColors.live : theme.colorScheme.onSurface,
              ),
            )
          else
            Text(
              'VS',
              style: theme.textTheme.titleLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w500,
              ),
            ),
        ],
      ),
    );
  }
}

/// Match details section
class _MatchDetails extends StatelessWidget {
  final Match match;

  const _MatchDetails({required this.match});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (match.season != null)
          _DetailRow(
            icon: Icons.calendar_today,
            label: 'Season',
            value: match.season.toString(),
          ),
        if (match.round != null)
          _DetailRow(
            icon: Icons.roundabout_right,
            label: 'Round',
            value: match.round!,
          ),
        if (match.matchType != null)
          _DetailRow(
            icon: Icons.sports_soccer,
            label: 'Type',
            value: match.matchType!,
          ),
      ],
    );
  }
}

/// Detail row
class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 16, color: theme.colorScheme.onSurfaceVariant),
          const SizedBox(width: 8),
          Text(
            '$label: ',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          Text(
            value,
            style: theme.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

