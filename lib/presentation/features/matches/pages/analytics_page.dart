import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/state/async_state.dart' as app_state;
import '../../../../domain/entities/match.dart' as domain;
import '../providers/match_providers.dart';
import '../widgets/analytics_widget.dart';
import '../widgets/error_widget.dart' as error_widget;
import '../widgets/loading_widget.dart';

/// Analytics View Screen
/// 
/// Displays comprehensive Gemini AI match analysis
class AnalyticsPage extends ConsumerStatefulWidget {
  final String matchId;

  const AnalyticsPage({
    super.key,
    required this.matchId,
  });

  @override
  ConsumerState<AnalyticsPage> createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends ConsumerState<AnalyticsPage> {
  bool _hasTriggeredLoad = false; // Prevent multiple loads
  String? _lastHomeTeam;
  String? _lastAwayTeam;
  
  @override
  void initState() {
    super.initState();
    debugPrint('AnalyticsPage - initState called');
    // Load match details first
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(matchDetailsProvider(widget.matchId).notifier).load();
      }
    });
  }
  
  @override
  void dispose() {
    debugPrint('AnalyticsPage - dispose called');
    _hasTriggeredLoad = false;
    super.dispose();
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
    
    // Show loading/error for match details first
    if (matchState is! app_state.AsyncSuccess<domain.Match>) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Match Analytics'),
        ),
        body: switch (matchState) {
          app_state.AsyncInitial() => const Center(
              child: Text('Loading match details...'),
            ),
          app_state.AsyncLoading() => const LoadingWidget(),
          app_state.AsyncError(:final message) => error_widget.ErrorWidget(message: message),
          // This case should never be reached due to the outer if condition,
          // but required for exhaustive pattern matching
          app_state.AsyncSuccess<domain.Match>() => const SizedBox.shrink(),
        },
      );
    }
    
    // Match is loaded, now watch Gemini provider
    final match = matchState.data;
    
    // Track match teams to detect changes
    final matchChanged = _lastHomeTeam != match.homeTeamName || _lastAwayTeam != match.awayTeamName;
    if (matchChanged) {
      _lastHomeTeam = match.homeTeamName;
      _lastAwayTeam = match.awayTeamName;
      _hasTriggeredLoad = false; // Reset when match changes
      debugPrint('AnalyticsPage - Match changed, resetting load flag');
    }
    
    // Create provider reference - MUST be at widget level, not inside Builder
    // This ensures Riverpod properly tracks it for rebuilds
    final geminiProvider = geminiMatchAnalysisProvider(
      homeTeam: match.homeTeamName,
      awayTeam: match.awayTeamName,
      sport: 'football',
      league: match.leagueName,
      matchDate: match.scheduledTime.toIso8601String(),
    );
    
    // CRITICAL: Watch the provider at widget level - this ensures rebuilds when state changes
    final geminiState = ref.watch(geminiProvider);
    
    debugPrint('AnalyticsPage - BUILD - Match: ${match.homeTeamName} vs ${match.awayTeamName}');
    debugPrint('AnalyticsPage - BUILD - Provider hash: ${geminiProvider.hashCode}');
    debugPrint('AnalyticsPage - BUILD - Gemini State: ${geminiState.runtimeType}');
    
    // Listen to state changes - this will fire when state changes
    ref.listen<app_state.AsyncState<Map<String, dynamic>>>(
      geminiProvider,
      (previous, next) {
        debugPrint('AnalyticsPage - LISTEN - ⚡⚡⚡ STATE CHANGED! ⚡⚡⚡');
        debugPrint('AnalyticsPage - LISTEN - Previous: ${previous?.runtimeType}');
        debugPrint('AnalyticsPage - LISTEN - Next: ${next.runtimeType}');
        if (next is app_state.AsyncSuccess<Map<String, dynamic>>) {
          debugPrint('AnalyticsPage - LISTEN - ✅ Success! Keys: ${next.data.keys.toList()}');
          debugPrint('AnalyticsPage - LISTEN - Data length: ${next.data.length}');
          // Force rebuild when we get success state
          if (mounted) {
            Future.microtask(() {
              if (mounted) {
                setState(() {
                  debugPrint('AnalyticsPage - LISTEN - Forcing setState() to rebuild widget');
                });
              }
            });
          }
        }
      },
    );
    
    // Auto-load if in initial state (only once)
    if (geminiState is app_state.AsyncInitial && !_hasTriggeredLoad) {
      _hasTriggeredLoad = true;
      debugPrint('AnalyticsPage - BUILD - Will trigger load');
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          debugPrint('AnalyticsPage - PostFrameCallback - Triggering load on provider: ${geminiProvider.hashCode}');
          final stateBeforeLoad = ref.read(geminiProvider);
          debugPrint('AnalyticsPage - PostFrameCallback - State before load: ${stateBeforeLoad.runtimeType}');
          
          ref.read(geminiProvider.notifier).load().then((_) {
            debugPrint('AnalyticsPage - PostFrameCallback - Load completed');
            if (mounted) {
              final stateAfterLoad = ref.read(geminiProvider);
              debugPrint('AnalyticsPage - PostFrameCallback - State after load: ${stateAfterLoad.runtimeType}');
              // Force rebuild to ensure UI updates
              if (mounted) {
                setState(() {
                  debugPrint('AnalyticsPage - PostFrameCallback - Forcing rebuild after load');
                });
              }
            }
          }).catchError((error) {
            debugPrint('AnalyticsPage - PostFrameCallback - Load error: $error');
          });
        } else {
          debugPrint('AnalyticsPage - PostFrameCallback - Widget not mounted, resetting flag');
          _hasTriggeredLoad = false;
        }
      });
    }
    
    // Reset flag if in terminal state
    if (geminiState is app_state.AsyncSuccess || geminiState is app_state.AsyncError) {
      if (_hasTriggeredLoad) {
        debugPrint('AnalyticsPage - BUILD - Resetting _hasTriggeredLoad flag');
        _hasTriggeredLoad = false;
      }
    }
    
    // Debug state details
    if (geminiState is app_state.AsyncSuccess<Map<String, dynamic>>) {
      debugPrint('AnalyticsPage - BUILD - ✅ SUCCESS! Data keys: ${geminiState.data.keys.toList()}');
      debugPrint('AnalyticsPage - BUILD - Data length: ${geminiState.data.length}');
    } else if (geminiState is app_state.AsyncLoading) {
      debugPrint('AnalyticsPage - BUILD - ⏳ Loading...');
    } else if (geminiState is app_state.AsyncError) {
      final errorState = geminiState as app_state.AsyncError;
      debugPrint('AnalyticsPage - BUILD - ❌ Error: ${errorState.message}');
    }
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gemini AI Analysis'),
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
        child: switch (geminiState) {
            app_state.AsyncInitial() => const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 16),
                    Text('Initializing Gemini AI analysis...'),
                  ],
                ),
              ),
            app_state.AsyncLoading() => const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 16),
                    Text('Loading Gemini AI analysis...'),
                    SizedBox(height: 8),
                    Text(
                      'This may take a few seconds',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            app_state.AsyncSuccess<Map<String, dynamic>>(:final data) => Builder(
                builder: (context) {
                  // Debug: Print data structure
                  debugPrint('AnalyticsPage - SWITCH - ✅✅✅ SUCCESS CASE TRIGGERED! ✅✅✅');
                  debugPrint('AnalyticsPage - SWITCH - Data keys: ${data.keys.toList()}');
                  debugPrint('AnalyticsPage - SWITCH - Data is empty: ${data.isEmpty}');
                  debugPrint('AnalyticsPage - SWITCH - Data length: ${data.length}');
                  
                  // If data is empty, show error
                  if (data.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.error_outline, size: 48, color: Theme.of(context).colorScheme.error),
                          const SizedBox(height: 16),
                          Text(
                            'No data received',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'The API returned an empty response.',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    );
                  }
                  
                  return SingleChildScrollView(
                    child: AnalyticsWidget(analytics: data),
                  );
                },
              ),
              app_state.AsyncError(:final message) => error_widget.ErrorWidget(message: message),
        },
      ),
    );
  }
}

