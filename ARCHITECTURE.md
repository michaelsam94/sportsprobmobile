# Flutter Sports Analytics App - Clean Architecture

## Overview

This Flutter application follows **Clean Architecture** principles with clear separation of concerns across three main layers: **Presentation**, **Domain**, and **Data**.

## Architecture Layers

```
┌─────────────────────────────────────────────────────────┐
│                   Presentation Layer                    │
│  (UI, Widgets, State Management with Riverpod)         │
└──────────────────┬──────────────────────────────────────┘
                   │
                   ▼
┌─────────────────────────────────────────────────────────┐
│                     Domain Layer                        │
│  (Entities, Use Cases, Repository Interfaces)          │
└──────────────────┬──────────────────────────────────────┘
                   │
                   ▼
┌─────────────────────────────────────────────────────────┐
│                      Data Layer                         │
│  (API Clients, Local Storage, Repository Impl)        │
└─────────────────────────────────────────────────────────┘
```

## Folder Structure

```
lib/
├── core/                          # Core utilities and shared code
│   ├── constants/                 # App constants
│   ├── errors/                    # Error handling
│   ├── extensions/                # Extension methods
│   ├── theme/                     # App theme
│   ├── utils/                     # Utility functions
│   └── widgets/                   # Reusable widgets
│
├── data/                          # Data Layer
│   ├── datasources/               # Data sources
│   │   ├── local/                 # Local data sources (Hive)
│   │   │   ├── player_local_datasource.dart
│   │   │   ├── team_local_datasource.dart
│   │   │   └── match_local_datasource.dart
│   │   └── remote/                # Remote data sources (API)
│   │       ├── api_client.dart    # Dio client setup
│   │       ├── player_remote_datasource.dart
│   │       ├── team_remote_datasource.dart
│   │       └── match_remote_datasource.dart
│   │
│   ├── models/                    # Data models (JSON serializable)
│   │   ├── player_model.dart
│   │   ├── team_model.dart
│   │   └── match_model.dart
│   │
│   └── repositories/              # Repository implementations
│       ├── player_repository_impl.dart
│       ├── team_repository_impl.dart
│       └── match_repository_impl.dart
│
├── domain/                        # Domain Layer
│   ├── entities/                  # Business entities
│   │   ├── player.dart
│   │   ├── team.dart
│   │   └── match.dart
│   │
│   ├── repositories/              # Repository interfaces
│   │   ├── player_repository.dart
│   │   ├── team_repository.dart
│   │   └── match_repository.dart
│   │
│   └── usecases/                  # Business logic (Use Cases)
│       ├── player/
│       │   ├── get_players.dart
│       │   ├── get_player_by_id.dart
│       │   └── search_players.dart
│       ├── team/
│       │   ├── get_teams.dart
│       │   └── get_team_by_id.dart
│       └── match/
│           ├── get_matches.dart
│           ├── get_match_by_id.dart
│           └── get_live_matches.dart
│
├── presentation/                  # Presentation Layer
│   ├── features/                  # Feature-based modules
│   │   ├── players/
│   │   │   ├── data/              # Feature-specific providers
│   │   │   │   └── players_provider.dart
│   │   │   ├── presentation/      # UI components
│   │   │   │   ├── pages/
│   │   │   │   │   ├── players_list_page.dart
│   │   │   │   │   └── player_detail_page.dart
│   │   │   │   └── widgets/
│   │   │   │       ├── player_card.dart
│   │   │   │       └── player_list_item.dart
│   │   │   └── controllers/       # State controllers
│   │   │       └── players_controller.dart
│   │   │
│   │   ├── teams/
│   │   │   ├── data/
│   │   │   ├── presentation/
│   │   │   └── controllers/
│   │   │
│   │   ├── matches/
│   │   │   ├── data/
│   │   │   ├── presentation/
│   │   │   └── controllers/
│   │   │
│   │   └── home/
│   │       ├── data/
│   │       ├── presentation/
│   │       └── controllers/
│   │
│   └── routes/                     # App routing
│       ├── app_router.dart
│       └── route_names.dart
│
├── di/                            # Dependency Injection
│   ├── injection_container.dart   # Riverpod providers setup
│   └── modules/                   # Feature modules
│       ├── data_module.dart
│       ├── domain_module.dart
│       └── presentation_module.dart
│
├── config/                        # Configuration
│   ├── env/                       # Environment configs
│   │   ├── env_config.dart
│   │   ├── dev_env.dart
│   │   └── prod_env.dart
│   └── app_config.dart
│
└── main.dart                     # App entry point
```

## Layer Responsibilities

### 1. Presentation Layer

**Responsibilities:**
- UI rendering and user interaction
- State management using Riverpod
- Navigation and routing
- Input validation and formatting
- Error display to users

**Components:**
- **Pages**: Full-screen UI components
- **Widgets**: Reusable UI components
- **Controllers**: Riverpod providers that manage state
- **Routes**: Navigation configuration

**Dependencies:**
- Only depends on Domain layer
- Uses Riverpod for state management
- Uses Flutter widgets for UI

### 2. Domain Layer

**Responsibilities:**
- Business logic and rules
- Entity definitions (pure Dart classes)
- Use case definitions
- Repository interfaces (contracts)

**Components:**
- **Entities**: Pure Dart classes representing business objects
- **Use Cases**: Single-purpose business logic operations
- **Repository Interfaces**: Contracts for data operations

**Dependencies:**
- No dependencies on other layers
- Pure Dart code (no Flutter, no external packages)

### 3. Data Layer

**Responsibilities:**
- Data fetching from remote sources (API)
- Data persistence to local storage (Hive)
- Data transformation (Models ↔ Entities)
- Network error handling
- Caching strategies

**Components:**
- **Data Sources**: Remote (API) and Local (Hive) implementations
- **Models**: JSON serializable data classes
- **Repository Implementations**: Concrete implementations of domain interfaces

**Dependencies:**
- Depends on Domain layer
- Uses Dio for HTTP requests
- Uses Hive for local storage

## Data Flow

```
User Action (UI)
    ↓
Presentation Layer (Controller/Provider)
    ↓
Use Case (Domain Layer)
    ↓
Repository Interface (Domain Layer)
    ↓
Repository Implementation (Data Layer)
    ↓
Data Source (Remote/Local)
    ↓
API Response / Local Data
    ↓
Model (Data Layer)
    ↓
Entity (Domain Layer)
    ↓
State Update (Riverpod Provider)
    ↓
UI Rebuild (Presentation Layer)
```

### Example Flow: Fetching Players

1. **User Action**: User opens players list page
2. **Presentation**: `PlayersListPage` widget builds
3. **State Management**: `playersProvider` (Riverpod) is read
4. **Use Case**: `GetPlayers` use case is executed
5. **Repository**: `PlayerRepository` interface is called
6. **Implementation**: `PlayerRepositoryImpl` checks cache first
7. **Data Source**: 
   - If cached: Returns from Hive
   - If not: Fetches from API via Dio
8. **Model**: API response converted to `PlayerModel`
9. **Entity**: `PlayerModel` converted to `Player` entity
10. **State Update**: Riverpod provider updates with entities
11. **UI**: Widget rebuilds with new data

## Naming Conventions

### Files
- **Snake_case** for file names: `player_repository.dart`
- **Suffixes**:
  - `_model.dart` for data models
  - `_entity.dart` for domain entities (optional, can use just class name)
  - `_repository.dart` for repositories
  - `_datasource.dart` for data sources
  - `_usecase.dart` for use cases
  - `_provider.dart` for Riverpod providers
  - `_controller.dart` for state controllers
  - `_page.dart` for full-screen pages
  - `_widget.dart` for reusable widgets

### Classes
- **PascalCase** for class names: `PlayerRepository`
- **Suffixes**:
  - `Model` for data models: `PlayerModel`
  - `Entity` for domain entities: `Player` (or `PlayerEntity`)
  - `Repository` for repositories: `PlayerRepository`
  - `RepositoryImpl` for implementations: `PlayerRepositoryImpl`
  - `DataSource` for data sources: `PlayerRemoteDataSource`
  - `UseCase` for use cases: `GetPlayers`
  - `Provider` for Riverpod providers: `playersProvider`
  - `Controller` for controllers: `PlayersController`
  - `Page` for pages: `PlayersListPage`
  - `Widget` for widgets: `PlayerCard`

### Variables and Functions
- **camelCase** for variables and functions: `getPlayers()`, `playerList`

### Constants
- **lowerCamelCase** with `const`: `const apiBaseUrl = 'https://api.example.com'`
- Or **SCREAMING_SNAKE_CASE**: `const API_BASE_URL = 'https://api.example.com'`

## Dependency Rules

1. **Presentation** → **Domain** ✅
   - Can depend on domain entities and use cases
   - Cannot depend on data layer

2. **Domain** → **Nothing** ✅
   - Pure business logic, no dependencies

3. **Data** → **Domain** ✅
   - Implements domain interfaces
   - Cannot depend on presentation layer

## Key Principles

1. **Dependency Inversion**: High-level modules don't depend on low-level modules
2. **Single Responsibility**: Each class has one reason to change
3. **Interface Segregation**: Small, focused interfaces
4. **Open/Closed**: Open for extension, closed for modification
5. **Testability**: Easy to test each layer independently

