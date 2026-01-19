# Architecture Examples

## Base Classes and Interfaces

### 1. Repository Interface (Domain Layer)

```dart
// lib/domain/repositories/base_repository.dart
import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';

/// Base repository interface
abstract class BaseRepository<T> {
  Future<Either<Failure, List<T>>> getAll();
  Future<Either<Failure, T>> getById(String id);
  Future<Either<Failure, T>> create(T entity);
  Future<Either<Failure, T>> update(T entity);
  Future<Either<Failure, void>> delete(String id);
}
```

### 2. Use Case Base Class

```dart
// lib/domain/usecases/base_usecase.dart
import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';

/// Base use case interface
abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

/// No parameters use case
abstract class UseCaseNoParams<Type> {
  Future<Either<Failure, Type>> call();
}

/// Example implementation
class GetPlayers implements UseCase<List<Player>, GetPlayersParams> {
  final PlayerRepository repository;

  GetPlayers(this.repository);

  @override
  Future<Either<Failure, List<Player>>> call(GetPlayersParams params) async {
    return await repository.getPlayers(
      teamId: params.teamId,
      leagueId: params.leagueId,
      season: params.season,
    );
  }
}

class GetPlayersParams {
  final String? teamId;
  final String? leagueId;
  final int? season;

  GetPlayersParams({
    this.teamId,
    this.leagueId,
    this.season,
  });
}
```

### 3. Data Source Interface

```dart
// lib/data/datasources/base_datasource.dart
/// Base remote data source
abstract class BaseRemoteDataSource<T> {
  Future<List<T>> getAll();
  Future<T> getById(String id);
  Future<T> create(T entity);
  Future<T> update(T entity);
  Future<void> delete(String id);
}

/// Base local data source
abstract class BaseLocalDataSource<T> {
  Future<List<T>> getCached();
  Future<void> cache(List<T> entities);
  Future<void> clearCache();
}
```

### 4. Model Base Class

```dart
// lib/data/models/base_model.dart
/// Base model interface
abstract class BaseModel<T> {
  /// Convert model to entity
  T toEntity();

  /// Create model from entity
  BaseModel fromEntity(T entity);

  /// Convert model to JSON
  Map<String, dynamic> toJson();

  /// Create model from JSON
  BaseModel fromJson(Map<String, dynamic> json);
}
```

## Complete Example: Get Players Flow

### 1. Entity (Domain)

```dart
// lib/domain/entities/player.dart
class Player {
  final String id;
  final String firstName;
  final String lastName;
  // ... other fields

  const Player({
    required this.id,
    required this.firstName,
    required this.lastName,
  });
}
```

### 2. Repository Interface (Domain)

```dart
// lib/domain/repositories/player_repository.dart
abstract class PlayerRepository {
  Future<Either<Failure, List<Player>>> getPlayers({
    String? teamId,
    String? leagueId,
    int? season,
  });
}
```

### 3. Use Case (Domain)

```dart
// lib/domain/usecases/get_players.dart
class GetPlayers {
  final PlayerRepository repository;

  GetPlayers(this.repository);

  Future<Either<Failure, List<Player>>> call({
    String? teamId,
    String? leagueId,
    int? season,
  }) async {
    return await repository.getPlayers(
      teamId: teamId,
      leagueId: leagueId,
      season: season,
    );
  }
}
```

### 4. Model (Data)

```dart
// lib/data/models/player_model.dart
class PlayerModel extends Player {
  PlayerModel({
    required super.id,
    required super.firstName,
    required super.lastName,
  });

  factory PlayerModel.fromJson(Map<String, dynamic> json) {
    return PlayerModel(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
    };
  }

  Player toEntity() {
    return Player(
      id: id,
      firstName: firstName,
      lastName: lastName,
    );
  }
}
```

### 5. Remote Data Source (Data)

```dart
// lib/data/datasources/remote/player_remote_datasource.dart
class PlayerRemoteDataSourceImpl implements PlayerRemoteDataSource {
  final ApiClient apiClient;

  @override
  Future<List<PlayerModel>> getPlayers({
    String? teamId,
    String? leagueId,
    int? season,
  }) async {
    final response = await apiClient.get(
      '/api/v1/players',
      queryParameters: {
        if (teamId != null) 'team_id': teamId,
        if (leagueId != null) 'league_id': leagueId,
        if (season != null) 'season': season,
      },
    );

    final List<dynamic> data = response.data['data'];
    return data.map((json) => PlayerModel.fromJson(json)).toList();
  }
}
```

### 6. Local Data Source (Data)

```dart
// lib/data/datasources/local/player_local_datasource.dart
class PlayerLocalDataSourceImpl implements PlayerLocalDataSource {
  final Box<Map> playerBox;

  @override
  Future<List<PlayerModel>> getCachedPlayers() async {
    final cached = playerBox.get('players');
    if (cached == null) return [];
    
    final List<dynamic> data = cached['players'];
    return data.map((json) => PlayerModel.fromJson(json)).toList();
  }

  @override
  Future<void> cachePlayers(List<PlayerModel> players) async {
    await playerBox.put('players', {
      'players': players.map((p) => p.toJson()).toList(),
    });
  }
}
```

### 7. Repository Implementation (Data)

```dart
// lib/data/repositories/player_repository_impl.dart
class PlayerRepositoryImpl implements PlayerRepository {
  final PlayerRemoteDataSource remoteDataSource;
  final PlayerLocalDataSource localDataSource;

  @override
  Future<Either<Failure, List<Player>>> getPlayers({
    String? teamId,
    String? leagueId,
    int? season,
  }) async {
    try {
      // Try remote first
      final models = await remoteDataSource.getPlayers(
        teamId: teamId,
        leagueId: leagueId,
        season: season,
      );

      // Cache results
      await localDataSource.cachePlayers(models);

      // Convert to entities
      final players = models.map((m) => m.toEntity()).toList();
      return Right(players);
    } on NetworkException {
      // Fallback to cache
      final cached = await localDataSource.getCachedPlayers();
      return Right(cached.map((m) => m.toEntity()).toList());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
```

### 8. Provider (Presentation)

```dart
// lib/presentation/features/players/data/players_provider.dart
@riverpod
Future<List<Player>> players(PlayersRef ref) async {
  final getPlayers = ref.watch(getPlayersProvider);
  final result = await getPlayers();
  
  return result.fold(
    (failure) => throw failure,
    (players) => players,
  );
}
```

### 9. UI (Presentation)

```dart
// lib/presentation/features/players/presentation/pages/players_list_page.dart
class PlayersListPage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playersAsync = ref.watch(playersProvider());

    return Scaffold(
      body: playersAsync.when(
        data: (players) => ListView.builder(
          itemCount: players.length,
          itemBuilder: (context, index) => PlayerCard(player: players[index]),
        ),
        loading: () => CircularProgressIndicator(),
        error: (error, _) => ErrorWidget(error),
      ),
    );
  }
}
```

## Dependency Injection Setup

```dart
// lib/di/injection_container.dart
@riverpod
ApiClient apiClient(ApiClientRef ref) {
  return ApiClient();
}

@riverpod
PlayerRemoteDataSource playerRemoteDataSource(PlayerRemoteDataSourceRef ref) {
  return PlayerRemoteDataSourceImpl(
    apiClient: ref.watch(apiClientProvider),
  );
}

@riverpod
Future<PlayerLocalDataSource> playerLocalDataSource(
  PlayerLocalDataSourceRef ref,
) async {
  final box = await Hive.openBox<Map>('players');
  return PlayerLocalDataSourceImpl(playerBox: box);
}

@riverpod
Future<PlayerRepository> playerRepository(PlayerRepositoryRef ref) async {
  return PlayerRepositoryImpl(
    remoteDataSource: ref.watch(playerRemoteDataSourceProvider),
    localDataSource: await ref.watch(playerLocalDataSourceProvider.future),
  );
}

@riverpod
GetPlayers getPlayers(GetPlayersRef ref) {
  return GetPlayers(
    ref.watch(playerRepositoryProvider).value!,
  );
}
```

## Environment Configuration

```dart
// lib/config/env/env_config.dart
abstract class EnvConfig {
  static const String _env = String.fromEnvironment('ENV', defaultValue: 'dev');
  
  static EnvConfig get instance {
    return _env == 'prod' ? ProdEnv() : DevEnv();
  }
  
  String get baseUrl;
  String? get apiKey;
  bool get enableLogging;
}

class DevEnv implements EnvConfig {
  @override
  String get baseUrl => 'http://localhost:8000';
  
  @override
  String? get apiKey => null;
  
  @override
  bool get enableLogging => true;
}

class ProdEnv implements EnvConfig {
  @override
  String get baseUrl => 'https://api.yourdomain.com';
  
  @override
  String? get apiKey => null; // From env var
  
  @override
  bool get enableLogging => false;
}
```

## Testing Strategy

### Unit Tests
- Test use cases in isolation
- Test repository implementations with mocks
- Test data sources with mocked API responses

### Widget Tests
- Test UI components with mocked providers
- Test user interactions

### Integration Tests
- Test complete flows (UI → Use Case → Repository → Data Source)

