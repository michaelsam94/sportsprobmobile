import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/match.dart';
import '../core/responsive/responsive.dart';
import '../widgets/match_card.dart';
import '../widgets/accessibility_wrapper.dart';

/// Live Matches Screen with Material 3 design
/// 
/// Widget Tree:
/// - Scaffold
///   - AppBar
///   - Body
///     - RefreshIndicator
///       - ListView/GridView (responsive)
///         - MatchCard (for each match)
class LiveMatchesScreen extends ConsumerWidget {
  final List<Match> matches;
  final VoidCallback? onRefresh;
  final Function(Match)? onMatchTap;

  const LiveMatchesScreen({
    super.key,
    required this.matches,
    this.onRefresh,
    this.onMatchTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final responsive = context.responsive;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Matches'),
        actions: [
          if (onRefresh != null)
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: onRefresh,
              tooltip: 'Refresh matches',
            ),
        ],
      ),
      body: matches.isEmpty
          ? _EmptyState(theme: theme)
          : RefreshIndicator(
              onRefresh: () async => onRefresh?.call(),
              child: responsive.isMobile
                  ? _MobileListView(
                      matches: matches,
                      onMatchTap: onMatchTap,
                    )
                  : _TabletGridView(
                      matches: matches,
                      onMatchTap: onMatchTap,
                    ),
            ),
    );
  }
}

/// Mobile list view
class _MobileListView extends StatelessWidget {
  final List<Match> matches;
  final Function(Match)? onMatchTap;

  const _MobileListView({
    required this.matches,
    this.onMatchTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: matches.length,
      itemBuilder: (context, index) {
        final match = matches[index];
        return AccessibleCard(
          label: 'Match: ${match.homeTeamName} vs ${match.awayTeamName}',
          hint: 'Tap to view match details',
          onTap: () => onMatchTap?.call(match),
          child: MatchCard(
            match: match,
            onTap: () => onMatchTap?.call(match),
          ),
        );
      },
    );
  }
}

/// Tablet/Desktop grid view
class _TabletGridView extends StatelessWidget {
  final List<Match> matches;
  final Function(Match)? onMatchTap;

  const _TabletGridView({
    required this.matches,
    this.onMatchTap,
  });

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    final crossAxisCount = responsive.gridColumnCount;

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.2,
      ),
      itemCount: matches.length,
      itemBuilder: (context, index) {
        final match = matches[index];
        return AccessibleCard(
          label: 'Match: ${match.homeTeamName} vs ${match.awayTeamName}',
          hint: 'Tap to view match details',
          onTap: () => onMatchTap?.call(match),
          child: MatchCard(
            match: match,
            onTap: () => onMatchTap?.call(match),
          ),
        );
      },
    );
  }
}

/// Empty state
class _EmptyState extends StatelessWidget {
  final ThemeData theme;

  const _EmptyState({required this.theme});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.sports_soccer,
            size: 64,
            color: theme.colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: 16),
          Text(
            'No Live Matches',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            'There are no live matches at the moment',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

