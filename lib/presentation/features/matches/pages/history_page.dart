import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/state/paginated_state.dart';
import '../../../../domain/entities/historical_match.dart';
import '../providers/match_providers.dart';
import '../viewmodels/match_view_model.dart';
import '../widgets/historical_match_card.dart';
import '../widgets/error_widget.dart';
import '../widgets/loading_widget.dart';

/// History Screen
/// 
/// Displays historical matches with pagination and pull-to-refresh
class HistoryPage extends ConsumerStatefulWidget {
  final String? teamId;
  final String? leagueId;
  final int? season;

  const HistoryPage({
    super.key,
    this.teamId,
    this.leagueId,
    this.season,
  });

  @override
  ConsumerState<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends ConsumerState<HistoryPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Load historical matches when screen is initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(
        historicalMatchesProvider(
          teamId: widget.teamId,
          leagueId: widget.leagueId,
          season: widget.season,
        ).notifier,
      ).load();
    });

    // Setup scroll listener for pagination
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.8) {
      // Load more when user scrolls to 80% of the list
      final viewModel = ref.read(matchViewModelProvider);
      viewModel.loadMoreHistoricalMatches(
        teamId: widget.teamId,
        leagueId: widget.leagueId,
        season: widget.season,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(
      historicalMatchesProvider(
        teamId: widget.teamId,
        leagueId: widget.leagueId,
        season: widget.season,
      ),
    );
    final viewModel = ref.watch(matchViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Match History'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => viewModel.refreshHistoricalMatches(
              teamId: widget.teamId,
              leagueId: widget.leagueId,
              season: widget.season,
            ),
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => viewModel.refreshHistoricalMatches(
          teamId: widget.teamId,
          leagueId: widget.leagueId,
          season: widget.season,
        ),
        child: _buildBody(state, viewModel),
      ),
    );
  }

  Widget _buildBody(PaginatedState<HistoricalMatch> state, MatchViewModel viewModel) {
    if (state.isEmpty && !state.isLoading) {
      return const Center(
        child: Text('No historical matches found'),
      );
    }

    if (state.isLoading && state.items.isEmpty) {
      return const LoadingWidget();
    }

    return ListView.builder(
      controller: _scrollController,
      itemCount: state.items.length + (state.hasMore ? 1 : 0) + (state.errorMessage != null ? 1 : 0),
      itemBuilder: (context, index) {
        // Show error banner if there's an error
        if (state.errorMessage != null && index == 0) {
          return ErrorBanner(message: state.errorMessage!);
        }

        // Adjust index for error banner
        final itemIndex = state.errorMessage != null ? index - 1 : index;

        // Show loading indicator at the end if loading more
        if (itemIndex == state.items.length) {
          if (state.isLoadingMore) {
            return const Padding(
              padding: EdgeInsets.all(16.0),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          if (state.hasMore) {
            return const SizedBox.shrink();
          }
          return const SizedBox.shrink();
        }

        // Show match card
        return HistoricalMatchCard(match: state.items[itemIndex]);
      },
    );
  }
}

