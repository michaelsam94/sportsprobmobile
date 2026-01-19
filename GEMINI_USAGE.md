# Gemini AI Analysis Integration Guide

This guide explains how to use the Gemini AI analysis endpoints in the mobile app.

## Overview

The mobile app now includes integration with the Gemini AI analysis endpoints for comprehensive sports statistics and match predictions.

## Available Endpoints

### 1. Analyze Match
Get comprehensive match analysis using Gemini AI.

**Provider:** `geminiMatchAnalysisProvider`

**Usage:**
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sportprobs/presentation/features/matches/providers/match_providers.dart';

// In your widget
final analysisProvider = geminiMatchAnalysisProvider(
  homeTeam: 'Arsenal',
  awayTeam: 'Chelsea',
  sport: 'football',
  league: 'Premier League',
  matchDate: '2024-01-15',
);

// Watch the provider
final analysisState = ref.watch(analysisProvider);

// Load analysis
ref.read(analysisProvider.notifier).load();

// Refresh
ref.read(analysisProvider.notifier).refresh();
```

**Response Structure:**
```dart
{
  "match_info": {
    "home_team": "Arsenal",
    "away_team": "Chelsea",
    "sport": "football",
    "league": "Premier League"
  },
  "team_performance": {
    "home": { ... },
    "away": { ... }
  },
  "predictions": {
    "probabilities": {
      "home_win": 0.45,
      "draw": 0.25,
      "away_win": 0.30
    },
    "expected_goals": {
      "home": 1.8,
      "away": 1.5
    }
  },
  "key_statistics": { ... },
  "advanced_metrics": { ... },
  "tactical_analysis": { ... }
}
```

### 2. Get Team Statistics
Get comprehensive team statistics using Gemini AI.

**Provider:** `geminiTeamStatisticsProvider`

**Usage:**
```dart
final teamStatsProvider = geminiTeamStatisticsProvider(
  teamName: 'Manchester United',
  sport: 'football',
  league: 'Premier League',
);

final statsState = ref.watch(teamStatsProvider);
ref.read(teamStatsProvider.notifier).load();
```

### 3. Analyze Match with Context
Analyze match using existing match data as context.

**Provider:** `geminiMatchAnalysisWithContextProvider`

**Usage:**
```dart
final matchData = {
  'home_team': 'Arsenal',
  'away_team': 'Chelsea',
  'league': 'Premier League',
  'match_date': '2024-01-15',
  // ... other match data
};

final contextAnalysisProvider = geminiMatchAnalysisWithContextProvider(matchData);
final analysisState = ref.watch(contextAnalysisProvider);
ref.read(contextAnalysisProvider.notifier).load();
```

## Example Widget

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sportprobs/presentation/features/matches/providers/match_providers.dart';
import 'package:sportprobs/core/state/async_state.dart' as app_state;

class GeminiAnalysisWidget extends ConsumerWidget {
  final String homeTeam;
  final String awayTeam;
  final String? league;

  const GeminiAnalysisWidget({
    Key? key,
    required this.homeTeam,
    required this.awayTeam,
    this.league,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final analysisProvider = geminiMatchAnalysisProvider(
      homeTeam: homeTeam,
      awayTeam: awayTeam,
      sport: 'football',
      league: league,
    );

    final analysisState = ref.watch(analysisProvider);

    return analysisState.when(
      initial: () => ElevatedButton(
        onPressed: () => ref.read(analysisProvider.notifier).load(),
        child: const Text('Analyze Match'),
      ),
      loading: () => const CircularProgressIndicator(),
      success: (analysis) => _buildAnalysisView(analysis),
      error: (error) => Text('Error: $error'),
    );
  }

  Widget _buildAnalysisView(Map<String, dynamic> analysis) {
    final predictions = analysis['predictions'] as Map<String, dynamic>?;
    final probabilities = predictions?['probabilities'] as Map<String, dynamic>?;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Match Analysis',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 16),
        if (probabilities != null) ...[
          Text('Probabilities:'),
          Text('Home Win: ${(probabilities['home_win'] as num? ?? 0) * 100}%'),
          Text('Draw: ${(probabilities['draw'] as num? ?? 0) * 100}%'),
          Text('Away Win: ${(probabilities['away_win'] as num? ?? 0) * 100}%'),
        ],
        // Add more analysis display widgets here
      ],
    );
  }
}
```

## Direct API Usage

You can also use the repository directly:

```dart
import 'package:sportprobs/di/injection_container.dart';

final repository = await ref.read(matchRepositoryProvider.future);

final result = await repository.analyzeMatch(
  homeTeam: 'Arsenal',
  awayTeam: 'Chelsea',
  sport: 'football',
  league: 'Premier League',
);

result.fold(
  (failure) => print('Error: ${failure.message}'),
  (analysis) => print('Analysis: $analysis'),
);
```

## Running Build Runner

After adding the providers, run:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

This will generate the necessary Riverpod provider code.

## Notes

- The Gemini analysis endpoints return comprehensive statistical data
- All responses are in JSON format (Map<String, dynamic>)
- The analysis includes predictions, team performance, tactical analysis, and more
- Use the providers for reactive state management with Riverpod
- The endpoints require authentication (API key)

