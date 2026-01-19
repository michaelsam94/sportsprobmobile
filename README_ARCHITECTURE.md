# Flutter Sports Analytics App - Architecture Summary

## Quick Start

### 1. Install Dependencies

```bash
flutter pub get
```

### 2. Generate Code

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

This generates:
- Riverpod providers (`.g.dart` files)
- JSON serialization code
- Hive adapters (if configured)

### 3. Run the App

```bash
# Development
flutter run --dart-define=ENV=dev

# Production
flutter run --dart-define=ENV=prod
```

## Architecture Overview

### Three-Layer Architecture

1. **Presentation Layer** - UI, State Management (Riverpod)
2. **Domain Layer** - Business Logic, Entities, Use Cases
3. **Data Layer** - API Calls (Dio), Local Storage (Hive)

### Key Technologies

- **Riverpod**: State management and dependency injection
- **Dio**: HTTP client for API calls
- **Hive**: Local database for caching
- **Dartz**: Functional programming (Either type for error handling)

## Data Flow

```
UI Widget
    ↓
Riverpod Provider
    ↓
Use Case
    ↓
Repository Interface (Domain)
    ↓
Repository Implementation (Data)
    ↓
Data Source (Remote/Local)
    ↓
Model → Entity
    ↓
State Update
    ↓
UI Rebuild
```

## Next Steps

1. **Run code generation**: `flutter pub run build_runner build`
2. **Create remaining entities**: Team, Match (models and entities)
3. **Implement remaining use cases**: GetTeams, GetMatches, etc.
4. **Add navigation**: Set up routing with go_router or similar
5. **Add error handling UI**: Create error widgets
6. **Add loading states**: Implement loading indicators
7. **Write tests**: Unit tests for use cases, widget tests for UI

## File Structure Created

```
lib/
├── core/
│   └── errors/          # Failures and exceptions
├── domain/
│   ├── entities/        # Player, Team, Match entities
│   ├── repositories/    # Repository interfaces
│   └── usecases/       # Business logic
├── data/
│   ├── datasources/    # Remote (Dio) and Local (Hive)
│   ├── models/         # JSON serializable models
│   └── repositories/   # Repository implementations
├── presentation/
│   └── features/       # Feature-based modules
├── di/                 # Dependency injection
└── config/             # Environment configuration
```

## Important Notes

1. **Code Generation Required**: Run `build_runner` after adding new providers
2. **Either Type**: All repository methods return `Either<Failure, T>`
3. **Error Handling**: Use `fold()` to handle success/failure
4. **Caching**: Implemented with Hive, automatic fallback on network errors
5. **Environment**: Configure via `--dart-define=ENV=dev|prod`

