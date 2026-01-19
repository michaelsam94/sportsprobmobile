# Hive Cache Layer Documentation

## Overview

Local persistence layer using Hive for caching matches and historical data with TTL-based invalidation, offline support, and data versioning.

## Features

✅ **TTL-based Cache Invalidation** - Automatic expiration of cached data
✅ **Offline Access** - Full offline support for cached data
✅ **Separate Boxes** - One box per entity type
✅ **Data Versioning** - Version-based cache invalidation
✅ **Automatic Cleanup** - Expired entries are automatically removed

## Architecture

```
CacheService (Unified Interface)
    ↓
Cache Repositories (Per Entity)
    ↓
BaseCacheRepository (TTL & Versioning)
    ↓
Hive Boxes (Storage)
```

## Box Structure

### Entity Boxes
- `leagues` - League data
- `teams` - Team data
- `matches` - Match data
- `match_stats` - Match statistics
- `historical_matches` - Historical match data
- `probability_results` - Probability calculations
- `players` - Player data

### Metadata Box
- `cache_metadata` - TTL and version information for all cached data

## Cache Repositories

### MatchCacheRepository
- Caches individual matches
- Caches match lists (live, upcoming, finished)
- Default TTL: 6 hours
- Live matches TTL: 5 minutes
- Finished matches TTL: 24 hours

### HistoricalCacheRepository
- Caches historical matches
- Caches team history
- Caches league/season history
- Caches head-to-head matches
- Default TTL: 7 days

## Usage

### Initialize Cache

```dart
// In app initialization
await initializeDependencies();
// This initializes Hive and opens all boxes
```

### Cache Matches

```dart
final cacheService = CacheService();
await cacheService.initialize();

// Cache single match
await cacheService.cacheMatch('match1', match);

// Cache match list
await cacheService.cacheMatches(matches);

// Cache live matches (5 min TTL)
await cacheService.cacheLiveMatches(liveMatches);

// Cache upcoming matches (1 hour TTL)
await cacheService.cacheUpcomingMatches(upcomingMatches);

// Cache finished matches (24 hour TTL)
await cacheService.cacheFinishedMatches(finishedMatches);
```

### Retrieve Cached Data

```dart
// Get cached match
final match = await cacheService.getCachedMatch('match1');

// Get cached matches
final matches = await cacheService.getCachedMatches();

// Get cached live matches
final liveMatches = await cacheService.getCachedLiveMatches();
```

### Cache Historical Data

```dart
// Cache team history
await cacheService.cacheTeamHistory('team1', historicalMatches);

// Cache league season history
await cacheService.cacheLeagueSeasonHistory('league1', 2024, matches);

// Cache head-to-head
await cacheService.cacheHeadToHead('team1', 'team2', h2hMatches);

// Retrieve
final teamHistory = await cacheService.getCachedTeamHistory('team1');
final leagueHistory = await cacheService.getCachedLeagueSeasonHistory('league1', 2024);
final h2h = await cacheService.getCachedHeadToHead('team1', 'team2');
```

### Offline Access

```dart
final offlineService = OfflineService();

// Check if data available offline
final available = await offlineService.isDataAvailableOffline('match1');

// Get all offline matches
final offlineMatches = await offlineService.getOfflineMatches();

// Get offline stats
final stats = await offlineService.getOfflineStats();
```

### Cache Management

```dart
// Clear specific cache
await cacheService.clearMatchCache();
await cacheService.clearHistoricalCache();

// Clear all cache
await cacheService.clearAllCache();

// Clean expired entries
final cleaned = await cacheService.cleanExpiredCache();

// Get cache statistics
final stats = cacheService.getCacheStats();
```

## TTL Configuration

### Default TTLs

- **Matches**: 6 hours
- **Live Matches**: 5 minutes
- **Upcoming Matches**: 1 hour
- **Finished Matches**: 24 hours
- **Historical Matches**: 7 days

### Custom TTL

```dart
// Cache with custom TTL
await cacheService.cacheMatch(
  'match1',
  match,
  ttl: Duration(hours: 12),
);
```

## Data Versioning

Cache entries include version information. When the cache version changes, old entries are automatically invalidated.

```dart
// Version is set in BaseCacheRepository
cacheVersion: '1.0.0'

// When you update models, increment version
cacheVersion: '1.1.0' // Old cache entries will be invalidated
```

## Cache Keys

### Entity Keys
- Single entity: `entity_type:id` (e.g., `match:123`)
- List: `list:entity_type` (e.g., `list:match`)
- Filtered list: `list:entity_type:filter` (e.g., `list:match:live`)

### Metadata Keys
- Entity metadata: `metadata:entity_type:id`
- List metadata: `metadata:list:entity_type`

## Integration with Repository

```dart
class MatchRepositoryImpl implements MatchRepository {
  final MatchRemoteDataSource remoteDataSource;
  final CacheService cacheService;

  @override
  Future<Either<Failure, List<Match>>> getMatches() async {
    try {
      // Try remote first
      final matches = await remoteDataSource.getMatches();
      
      // Cache the results
      await cacheService.cacheMatches(matches);
      
      return Right(matches);
    } on NetworkException {
      // Fallback to cache
      final cached = await cacheService.getCachedMatches();
      if (cached.isNotEmpty) {
        return Right(cached);
      }
      return Left(NetworkFailure('No internet and no cached data'));
    }
  }
}
```

## Best Practices

1. **Always initialize cache** before use
2. **Cache after successful API calls**
3. **Use appropriate TTLs** based on data freshness needs
4. **Clean expired cache** periodically
5. **Check cache version** when updating models
6. **Use offline service** for offline-first features

## Performance

- **Fast reads**: Hive provides fast key-value access
- **Efficient storage**: Binary format, compressed
- **Automatic cleanup**: Expired entries are removed on access
- **Memory efficient**: Only loads data when accessed

## Limitations

- **Box size**: Hive boxes can grow large; monitor cache size
- **Type adapters**: Complex types need custom adapters
- **Migration**: Version changes require cache invalidation

