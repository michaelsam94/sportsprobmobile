# Data Models Usage Guide

## Overview

All data models use `json_serializable` for automatic JSON serialization. Models extend domain entities and provide mapping functions.

## Code Generation

**Important**: After creating or modifying models, run:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

This generates the `*.g.dart` files with `fromJson` and `toJson` implementations.

## Model Structure

### Domain Entities (Pure Dart)
- `lib/domain/entities/league.dart`
- `lib/domain/entities/team.dart`
- `lib/domain/entities/match.dart`
- `lib/domain/entities/match_stats.dart`
- `lib/domain/entities/historical_match.dart`
- `lib/domain/entities/probability_result.dart`

### Data Models (JSON Serializable)
- `lib/data/models/league_model.dart`
- `lib/data/models/team_model.dart`
- `lib/data/models/match_model.dart`
- `lib/data/models/match_stats_model.dart`
- `lib/data/models/historical_match_model.dart`
- `lib/data/models/probability_result_model.dart`

## Usage Examples

### 1. Parsing JSON Response

```dart
// Single object
final json = {
  'id': '1',
  'name': 'Premier League',
  'sport': 'football',
  'abbreviation': 'EPL',
  'country': 'England',
  'is_active': true,
};

final leagueModel = LeagueModel.fromJson(json);
final league = leagueModel.toEntity();
```

### 2. Parsing List Response

```dart
final jsonList = [
  {'id': '1', 'name': 'Team A', ...},
  {'id': '2', 'name': 'Team B', ...},
];

final teamModels = jsonList
    .map((json) => TeamModel.fromJson(json as Map<String, dynamic>))
    .toList();

final teams = teamModels.map((model) => model.toEntity()).toList();
```

### 3. Converting to JSON

```dart
// From entity
final match = Match(
  id: '1',
  homeTeamId: 'team1',
  homeTeamName: 'Team A',
  awayTeamId: 'team2',
  awayTeamName: 'Team B',
  scheduledTime: DateTime.now(),
);

final matchModel = MatchModel.fromEntity(match);
final json = matchModel.toJson();
```

### 4. Using with API Client

```dart
final response = await apiClient.get<List<MatchModel>>(
  '/api/v1/matches',
  parser: (data) {
    final List<dynamic> matches = data['data'] ?? data;
    return matches
        .map((json) => MatchModel.fromJson(json as Map<String, dynamic>))
        .toList();
  },
);

if (response.isSuccess && response.data != null) {
  final matches = response.data!
      .map((model) => model.toEntity())
      .toList();
  // Use matches (List<Match>)
}
```

### 5. Mapping Lists

```dart
import 'package:sportprobs/data/models/mappers/entity_mapper.dart';

// Models to entities
final entities = EntityMapper.toEntityList(
  models,
  (model) => model.toEntity(),
);

// Entities to models
final models = EntityMapper.toModelList(
  entities,
  (entity) => LeagueModel.fromEntity(entity),
);
```

## JSON Field Mapping

By default, `json_serializable` converts:
- `camelCase` → `snake_case` (e.g., `firstName` → `first_name`)
- Handles nullable fields automatically
- Converts `DateTime` to ISO 8601 strings

### Custom Field Names

If your API uses different field names, use `@JsonKey`:

```dart
@JsonSerializable()
class CustomModel {
  @JsonKey(name: 'api_field_name')
  final String myField;
  
  @JsonKey(name: 'created_at', fromJson: _dateTimeFromJson)
  final DateTime createdAt;
  
  static DateTime _dateTimeFromJson(String? date) {
    return date != null ? DateTime.parse(date) : DateTime.now();
  }
}
```

## Null Safety

All models are fully null-safe:
- Optional fields are nullable: `String?`, `int?`, `DateTime?`
- Required fields are non-nullable: `String`, `int`, `DateTime`
- JSON parsing handles missing/null fields gracefully

## Domain vs Data Separation

### Benefits:
1. **Domain Independence**: Domain entities have no dependencies
2. **Flexible Serialization**: Data models handle API format changes
3. **Easy Testing**: Test domain logic without JSON
4. **Type Safety**: Compile-time type checking

### Mapping Flow:
```
API JSON
  ↓
Data Model (fromJson)
  ↓
Domain Entity (toEntity)
  ↓
Business Logic
  ↓
Domain Entity
  ↓
Data Model (fromEntity)
  ↓
JSON (toJson)
```

## Complete Example

```dart
// 1. Fetch from API
final response = await apiClient.get<List<MatchModel>>(
  '/api/v1/matches',
  queryParameters: {'season': 2024},
  parser: (data) {
    final List<dynamic> matches = data['data'] ?? [];
    return matches
        .map((json) => MatchModel.fromJson(json))
        .toList();
  },
);

// 2. Convert to entities
if (response.isSuccess && response.data != null) {
  final matches = response.data!
      .map((model) => model.toEntity())
      .toList();
  
  // 3. Use in business logic (domain layer)
  final liveMatches = matches.where((m) => m.isLive).toList();
  
  // 4. Convert back to models for caching
  final modelsToCache = matches
      .map((entity) => MatchModel.fromEntity(entity))
      .toList();
  
  // 5. Cache as JSON
  final jsonList = modelsToCache.map((m) => m.toJson()).toList();
  await cacheService.cache('matches', jsonList);
}
```

