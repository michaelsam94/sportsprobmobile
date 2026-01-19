# Data Models Documentation

## Overview

Data models with JSON serialization using `json_serializable` for all sports analytics entities.

## Models

### 1. LeagueModel
- **Entity**: `League`
- **Fields**: id, name, abbreviation, sport, country, logoUrl, season, isActive, timestamps
- **JSON keys**: Snake_case (e.g., `created_at`, `updated_at`)

### 2. TeamModel
- **Entity**: `Team`
- **Fields**: id, name, abbreviation, city, league info, stadium info, stats
- **JSON keys**: Snake_case

### 3. MatchModel
- **Entity**: `Match`
- **Fields**: id, teams, scores, status, league, season, weather, odds, stats
- **JSON keys**: Snake_case

### 4. MatchStatsModel
- **Entity**: `MatchStats`
- **Fields**: id, matchId, teamId, goals, shots, cards, possession, additional stats
- **JSON keys**: Snake_case

### 5. HistoricalMatchModel
- **Entity**: `HistoricalMatch`
- **Fields**: id, teams, scores, result, season, aggregated stats
- **JSON keys**: Snake_case

### 6. ProbabilityResultModel
- **Entity**: `ProbabilityResult`
- **Fields**: matchId, probabilities (home/draw/away), expected goals, calculatedAt
- **JSON keys**: Snake_case

## Usage

### From JSON

```dart
// Single object
final json = {'id': '1', 'name': 'Premier League', ...};
final league = LeagueModel.fromJson(json);
final entity = league.toEntity();

// List of objects
final List<dynamic> jsonList = [...];
final leagues = jsonList
    .map((json) => LeagueModel.fromJson(json as Map<String, dynamic>))
    .toList();
final entities = leagues.map((model) => model.toEntity()).toList();
```

### To JSON

```dart
// From entity
final league = League(id: '1', name: 'Premier League', ...);
final model = LeagueModel.fromEntity(league);
final json = model.toJson();

// From model
final model = LeagueModel(...);
final json = model.toJson();
```

### Mapping Lists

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

## Code Generation

After creating or modifying models, run:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

This generates:
- `*_model.g.dart` files with JSON serialization code
- `fromJson` and `toJson` implementations

## JSON Field Mapping

The models use `@JsonSerializable()` which by default:
- Converts camelCase to snake_case
- Handles nullable fields
- Supports custom field names via `@JsonKey`

### Custom Field Names

If your API uses different field names, use `@JsonKey`:

```dart
@JsonSerializable()
class CustomModel {
  @JsonKey(name: 'api_field_name')
  final String myField;
  
  // ...
}
```

## Null Safety

All models are fully null-safe:
- Optional fields are nullable (`String?`, `int?`, etc.)
- Required fields are non-nullable
- JSON parsing handles missing fields gracefully

## Domain vs Data Separation

- **Domain entities** (`lib/domain/entities/`): Pure Dart classes, no dependencies
- **Data models** (`lib/data/models/`): JSON serializable, extends entities
- **Mapping**: `toEntity()` and `fromEntity()` methods for conversion

This separation ensures:
- Domain layer remains independent
- Data layer handles serialization
- Easy testing of domain logic
- Flexible API response handling

