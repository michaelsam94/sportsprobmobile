import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../config/env/env_config.dart';
import '../data/cache/hive_initializer.dart';
import '../data/cache/cache_service.dart';
import '../data/datasources/local/player_local_datasource.dart';
import '../data/datasources/remote/api_client.dart';
import '../data/datasources/remote/player_remote_datasource.dart';
import '../data/datasources/remote/match_remote_datasource.dart';
import '../data/repositories/player_repository_impl.dart';
import '../data/repositories/match_repository_impl.dart';
import '../domain/repositories/player_repository.dart';
import '../domain/repositories/match_repository.dart';
import '../domain/usecases/get_players.dart';

part 'injection_container.g.dart';

/// Initialize dependency injection
Future<void> initializeDependencies() async {
  // Initialize Hive and open boxes
  await HiveInitializer.initialize();
  await HiveInitializer.openBoxes();
}

/// API Client Provider
/// 
/// Creates a singleton ApiClient instance with:
/// - Environment-based configuration
/// - Logging interceptor (if enabled)
/// - Retry interceptor
/// - Error handling interceptor
/// - Auth interceptor
@riverpod
ApiClient apiClient(ApiClientRef ref) {
  final config = EnvConfig.instance;
  
  final apiClient = ApiClient(
    baseUrl: config.baseUrl,
    enableLogging: config.enableLogging,
    enableRetry: true,
    maxRetries: 3,
  );
  
  // Set API key if available from environment
  if (config.apiKey != null && config.apiKey!.isNotEmpty) {
    print('✅ Setting API key from EnvConfig: ${config.apiKey!.substring(0, 10)}...');
    apiClient.setApiKey(config.apiKey);
  } else {
    print('⚠️ WARNING: No API key found in EnvConfig! Make sure to run with --dart-define=API_KEY=...');
    print('   Current apiKey value: ${config.apiKey}');
  }
  
  return apiClient;
}

/// Remote Data Sources
@riverpod
PlayerRemoteDataSource playerRemoteDataSource(
  PlayerRemoteDataSourceRef ref,
) {
  return PlayerRemoteDataSourceImpl(
    apiClient: ref.watch(apiClientProvider),
  );
}

/// Local Data Sources
@riverpod
Future<PlayerLocalDataSource> playerLocalDataSource(
  PlayerLocalDataSourceRef ref,
) async {
  final playerBox = await Hive.openBox<Map>('players');
  return PlayerLocalDataSourceImpl(playerBox: playerBox);
}

/// Repositories
@riverpod
Future<PlayerRepository> playerRepository(PlayerRepositoryRef ref) async {
  return PlayerRepositoryImpl(
    remoteDataSource: ref.watch(playerRemoteDataSourceProvider),
    localDataSource: await ref.watch(playerLocalDataSourceProvider.future),
  );
}

/// Use Cases
@riverpod
GetPlayers getPlayers(GetPlayersRef ref) {
  return GetPlayers(
    ref.watch(playerRepositoryProvider).value!,
  );
}

/// Cache Service Provider
@riverpod
Future<CacheService> cacheService(CacheServiceRef ref) async {
  final service = CacheService();
  await service.initialize();
  return service;
}

/// Match Remote Data Source Provider
@riverpod
MatchRemoteDataSource matchRemoteDataSource(MatchRemoteDataSourceRef ref) {
  return MatchRemoteDataSourceImpl(
    apiClient: ref.watch(apiClientProvider),
  );
}

/// Match Repository Provider
@riverpod
Future<MatchRepository> matchRepository(MatchRepositoryRef ref) async {
  final cacheService = await ref.watch(cacheServiceProvider.future);
  return MatchRepositoryImpl(
    remoteDataSource: ref.watch(matchRemoteDataSourceProvider),
    cacheService: cacheService,
  );
}

