# Riverpod State Management Documentation

## Overview

Complete Riverpod state management implementation for the sports analytics app with async state handling, error states, pull-to-refresh, and pagination.

## Architecture

```
Presentation Layer
    ↓
ViewModels (Business Logic)
    ↓
Providers (State Management)
    ↓
Repositories (Data Layer)
```

## State Classes

### AsyncState

Generic state class for async operations:

- `AsyncInitial<T>` - Initial state, no data loaded
- `AsyncLoading<T>` - Loading state, data being fetched
- `AsyncSuccess<T>` - Success state with data
- `AsyncError<T>` - Error state with message and optional previous data

### PaginatedState

State class for paginated data:

- `items` - List of items
- `isLoading` - Initial load state
- `isLoadingMore` - Loading more items
- `hasMore` - Whether more items are available
- `errorMessage` - Error message if any
- `currentPage` - Current page number
- `pageSize` - Items per page

## Providers

### LiveMatches Provider

Manages live matches state:

```dart
final liveMatchesState = ref.watch(liveMatchesProvider);

// Load matches
await ref.read(liveMatchesProvider.notifier).load();

// Refresh matches
await ref.read(liveMatchesProvider.notifier).refresh();
```

### MatchDetails Provider

Manages match details state (parameterized):

```dart
final matchDetailsState = ref.watch(matchDetailsProvider(matchId));

// Load details
await ref.read(matchDetailsProvider(matchId).notifier).load();

// Refresh details
await ref.read(matchDetailsProvider(matchId).notifier).refresh();
```

### MatchAnalytics Provider

Manages match analytics state (parameterized):

```dart
final analyticsState = ref.watch(matchAnalyticsProvider(matchId));

// Load analytics
await ref.read(matchAnalyticsProvider(matchId).notifier).load();
```

### HistoricalMatches Provider

Manages paginated historical matches:

```dart
final historyState = ref.watch(
  historicalMatchesProvider(
    teamId: teamId,
    leagueId: leagueId,
    season: season,
  ),
);

// Load initial data
await ref.read(
  historicalMatchesProvider(...).notifier,
).load();

// Load more (pagination)
await ref.read(
  historicalMatchesProvider(...).notifier,
).loadMore();

// Refresh
await ref.read(
  historicalMatchesProvider(...).notifier,
).refresh();
```

## View Models

### MatchViewModel

Centralized view model for match operations:

```dart
final viewModel = ref.watch(matchViewModelProvider);

// Live matches
await viewModel.loadLiveMatches();
await viewModel.refreshLiveMatches();
final state = viewModel.liveMatchesState;

// Match details
await viewModel.loadMatchDetails(matchId);
await viewModel.refreshMatchDetails(matchId);
final detailsState = viewModel.getMatchDetailsState(matchId);

// Analytics
await viewModel.loadMatchAnalytics(matchId);
final analyticsState = viewModel.getMatchAnalyticsState(matchId);

// Historical matches
await viewModel.loadHistoricalMatches(teamId: teamId);
await viewModel.loadMoreHistoricalMatches(teamId: teamId);
await viewModel.refreshHistoricalMatches(teamId: teamId);
final historyState = viewModel.getHistoricalMatchesState(teamId: teamId);
```

## Screens

### Live Matches Page

- Displays live matches
- Pull-to-refresh support
- Loading and error states
- Empty state handling

### Match Details Page

- Displays match details
- Shows analytics
- Pull-to-refresh support
- Loading and error states

### Analytics Page

- Displays match analytics
- Pull-to-refresh support
- Loading and error states

### History Page

- Displays historical matches
- Pagination support (scroll to load more)
- Pull-to-refresh support
- Loading and error states

## Usage Examples

### Basic Usage

```dart
class MyWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(liveMatchesProvider);
    
    return switch (state) {
      AsyncInitial() => Text('Initial'),
      AsyncLoading() => CircularProgressIndicator(),
      AsyncSuccess(:final data) => ListView(...),
      AsyncError(:final message) => Text('Error: $message'),
    };
  }
}
```

### With View Model

```dart
class MyWidget extends ConsumerStatefulWidget {
  @override
  ConsumerState<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends ConsumerState<MyWidget> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(matchViewModelProvider).loadLiveMatches();
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = ref.watch(matchViewModelProvider);
    final state = viewModel.liveMatchesState;
    
    return RefreshIndicator(
      onRefresh: () => viewModel.refreshLiveMatches(),
      child: // ... build UI based on state
    );
  }
}
```

### Pagination

```dart
class HistoryWidget extends ConsumerStatefulWidget {
  @override
  ConsumerState<HistoryWidget> createState() => _HistoryWidgetState();
}

class _HistoryWidgetState extends ConsumerState<HistoryWidget> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.8) {
      ref.read(matchViewModelProvider).loadMoreHistoricalMatches();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(
      historicalMatchesProvider(teamId: teamId),
    );
    
    return ListView.builder(
      controller: _scrollController,
      itemCount: state.items.length + (state.hasMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == state.items.length) {
          return CircularProgressIndicator();
        }
        return MatchCard(match: state.items[index]);
      },
    );
  }
}
```

## Features

✅ **Async State Handling** - Loading, success, and error states
✅ **Error Recovery** - Previous data shown on error
✅ **Pull-to-Refresh** - RefreshIndicator support
✅ **Pagination** - Load more on scroll
✅ **Cache Integration** - Automatic cache fallback
✅ **Type Safety** - Strongly typed state classes

## Best Practices

1. **Use View Models** - Centralize business logic in view models
2. **Handle All States** - Always handle initial, loading, success, and error states
3. **Show Previous Data** - Display cached data on error when available
4. **Debounce Pagination** - Prevent multiple simultaneous load more requests
5. **Clean Up** - Dispose scroll controllers and cancel subscriptions

