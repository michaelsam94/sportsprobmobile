import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/state/async_state.dart' as app_state;
import '../../../../domain/entities/match.dart';
import '../providers/match_providers.dart';
import '../widgets/match_card.dart';
import '../widgets/error_widget.dart' as error_widget;
import '../widgets/loading_widget.dart';

/// Live Matches Screen
/// 
/// Displays live matches with pull-to-refresh functionality
class LiveMatchesPage extends ConsumerStatefulWidget {
  const LiveMatchesPage({super.key});

  @override
  ConsumerState<LiveMatchesPage> createState() => _LiveMatchesPageState();
}

class _LiveMatchesPageState extends ConsumerState<LiveMatchesPage> {
  @override
  void initState() {
    super.initState();
    // Load live matches when screen is initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(liveMatchesProvider.notifier).load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(liveMatchesProvider);
    final viewModel = ref.watch(matchViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Matches'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => viewModel.refreshLiveMatches(),
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => viewModel.refreshLiveMatches(),
        child: switch (state) {
          app_state.AsyncInitial() => const Center(
              child: Text('Pull to refresh to load live matches'),
            ),
          app_state.AsyncLoading() => const LoadingWidget(),
          app_state.AsyncSuccess<List<Match>>(:final data) => data.isEmpty
              ? const Center(
                  child: Text('No live matches at the moment'),
                )
              : ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    return MatchCard(match: data[index]);
                  },
                ),
          app_state.AsyncError(:final message, :final previousData) => previousData != null
              ? Column(
                  children: [
                    error_widget.ErrorBanner(message: message),
                    Expanded(
                      child: ListView.builder(
                        itemCount: previousData.length,
                        itemBuilder: (context, index) {
                          return MatchCard(match: previousData[index]);
                        },
                      ),
                    ),
                  ],
                )
              : error_widget.ErrorWidget(message: message),
          _ => const SizedBox.shrink(),
        },
      ),
    );
  }
}

