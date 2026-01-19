import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/state/async_state.dart' as app_state;
import '../../../../domain/entities/match.dart' as domain;
import '../providers/match_providers.dart';
import '../widgets/match_details_widget.dart';
import '../widgets/error_widget.dart' as error_widget;
import '../widgets/loading_widget.dart';

/// Match Details Screen
/// 
/// Displays detailed information about a specific match
class MatchDetailsPage extends ConsumerStatefulWidget {
  final String matchId;

  const MatchDetailsPage({
    super.key,
    required this.matchId,
  });

  @override
  ConsumerState<MatchDetailsPage> createState() => _MatchDetailsPageState();
}

class _MatchDetailsPageState extends ConsumerState<MatchDetailsPage> {
  @override
  void initState() {
    super.initState();
    // Load match details when screen is initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadMatchAndAnalysis();
    });
  }

  Future<void> _loadMatchAndAnalysis() async {
    // First load match details
    await ref.read(matchDetailsProvider(widget.matchId).notifier).load();
    
    // Wait for match to be loaded, then load Gemini analysis
    final matchState = ref.read(matchDetailsProvider(widget.matchId));
    if (matchState is app_state.AsyncSuccess<domain.Match>) {
      final match = matchState.data;
      final geminiProvider = geminiMatchAnalysisProvider(
        homeTeam: match.homeTeamName,
        awayTeam: match.awayTeamName,
        sport: 'football',
        league: match.leagueName,
        matchDate: match.scheduledTime.toIso8601String(),
      );
      ref.read(geminiProvider.notifier).load();
    }
  }

  Future<void> _refresh() async {
    await ref.read(matchDetailsProvider(widget.matchId).notifier).refresh();
    final matchState = ref.read(matchDetailsProvider(widget.matchId));
    if (matchState is app_state.AsyncSuccess<domain.Match>) {
      final match = matchState.data;
      final geminiProvider = geminiMatchAnalysisProvider(
        homeTeam: match.homeTeamName,
        awayTeam: match.awayTeamName,
        sport: 'football',
        league: match.leagueName,
        matchDate: match.scheduledTime.toIso8601String(),
      );
      await ref.read(geminiProvider.notifier).refresh();
    }
  }

  @override
  Widget build(BuildContext context) {
    final matchState = ref.watch(matchDetailsProvider(widget.matchId));

    // If match is loaded, watch Gemini provider at widget level
    if (matchState is app_state.AsyncSuccess<domain.Match>) {
      final match = matchState.data;
      final geminiProvider = geminiMatchAnalysisProvider(
        homeTeam: match.homeTeamName,
        awayTeam: match.awayTeamName,
        sport: 'football',
        league: match.leagueName,
        matchDate: match.scheduledTime.toIso8601String(),
      );
      final geminiState = ref.watch(geminiProvider);
      
      debugPrint('MatchDetailsPage - BUILD - Match: ${match.homeTeamName} vs ${match.awayTeamName}');
      debugPrint('MatchDetailsPage - BUILD - Gemini State: ${geminiState.runtimeType}');
      
      // Listen to Gemini state changes
      ref.listen<app_state.AsyncState<Map<String, dynamic>>>(
        geminiProvider,
        (previous, next) {
          debugPrint('MatchDetailsPage - LISTEN - ⚡ STATE CHANGED! ⚡');
          debugPrint('MatchDetailsPage - LISTEN - Previous: ${previous?.runtimeType}');
          debugPrint('MatchDetailsPage - LISTEN - Next: ${next.runtimeType}');
          if (next is app_state.AsyncSuccess<Map<String, dynamic>>) {
            debugPrint('MatchDetailsPage - LISTEN - ✅ Success! Keys: ${next.data.keys.toList()}');
            if (mounted) {
              Future.microtask(() {
                if (mounted) {
                  setState(() {
                    debugPrint('MatchDetailsPage - LISTEN - Forcing rebuild');
                  });
                }
              });
            }
          }
        },
      );
      
      // Auto-load if in initial state
      if (geminiState is app_state.AsyncInitial) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            debugPrint('MatchDetailsPage - PostFrameCallback - Triggering Gemini load');
            ref.read(geminiProvider.notifier).load();
          }
        });
      }
      
      return Scaffold(
        appBar: AppBar(
          title: const Text('Match Details'),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: _refresh,
              tooltip: 'Refresh',
            ),
          ],
        ),
        body: RefreshIndicator(
          onRefresh: _refresh,
          child: SingleChildScrollView(
            child: MatchDetailsWidget(
              match: match,
              analyticsState: geminiState,
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Match Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refresh,
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: switch (matchState) {
          app_state.AsyncInitial() => const Center(
              child: Text('Loading match details...'),
            ),
          app_state.AsyncLoading() => const LoadingWidget(),
          app_state.AsyncSuccess<domain.Match>() => const SizedBox.shrink(), // Should not reach here
          app_state.AsyncError(:final message) => error_widget.ErrorWidget(message: message),
        },
      ),
    );
  }
}

