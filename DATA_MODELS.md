# Data Models Summary

## Created Models

### Domain Entities
✅ **League** - Sports league information
✅ **Team** - Team information with league details
✅ **Match** - Match/game information with scores and status
✅ **MatchStats** - Match statistics (goals, shots, cards, etc.)
✅ **HistoricalMatch** - Aggregated historical match data
✅ **ProbabilityResult** - Match outcome probabilities and expected goals

### Data Models (JSON Serializable)
✅ **LeagueModel** - JSON serializable league model
✅ **TeamModel** - JSON serializable team model
✅ **MatchModel** - JSON serializable match model
✅ **MatchStatsModel** - JSON serializable match stats model
✅ **HistoricalMatchModel** - JSON serializable historical match model
✅ **ProbabilityResultModel** - JSON serializable probability result model

## Features

### ✅ JSON Serialization
- All models use `@JsonSerializable()` annotation
- Automatic code generation with `json_serializable`
- Snake_case field mapping (configurable)

### ✅ Null Safety
- All optional fields are nullable
- Required fields are non-nullable
- Safe JSON parsing

### ✅ Domain vs Data Separation
- Domain entities: Pure Dart, no dependencies
- Data models: Extend entities, handle JSON
- Mapping functions: `toEntity()` and `fromEntity()`

### ✅ Mapping Functions
- `toEntity()` - Convert model to domain entity
- `fromEntity()` - Create model from domain entity
- `EntityMapper` utility for list conversions

## Next Steps

1. **Run code generation**:
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

2. **Test models**:
   - Test JSON parsing
   - Test entity conversion
   - Test with API responses

3. **Use in repositories**:
   - Update data sources to use models
   - Convert to entities in repository implementations

## File Structure

```
lib/
├── domain/
│   └── entities/
│       ├── league.dart
│       ├── team.dart
│       ├── match.dart
│       ├── match_stats.dart
│       ├── historical_match.dart
│       └── probability_result.dart
│
└── data/
    └── models/
        ├── league_model.dart
        ├── team_model.dart
        ├── match_model.dart
        ├── match_stats_model.dart
        ├── historical_match_model.dart
        ├── probability_result_model.dart
        ├── mappers/
        │   └── entity_mapper.dart
        └── models_export.dart
```

## Example JSON Formats

### League
```json
{
  "id": "1",
  "name": "Premier League",
  "abbreviation": "EPL",
  "sport": "football",
  "country": "England",
  "is_active": true,
  "season": 2024
}
```

### Match
```json
{
  "id": "1",
  "home_team_id": "team1",
  "home_team_name": "Team A",
  "away_team_id": "team2",
  "away_team_name": "Team B",
  "scheduled_time": "2024-01-20T15:00:00Z",
  "status": "scheduled",
  "league_id": "league1",
  "home_score": null,
  "away_score": null
}
```

### ProbabilityResult
```json
{
  "match_id": "1",
  "home_win_probability": 0.45,
  "draw_probability": 0.30,
  "away_win_probability": 0.25,
  "home_expected_goals": 1.8,
  "away_expected_goals": 1.2,
  "calculated_at": "2024-01-20T10:00:00Z"
}
```

