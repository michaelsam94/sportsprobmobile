// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'injection_container.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$apiClientHash() => r'f947d8143ecd39403140288769112dc680f10145';

/// API Client Provider
///
/// Creates a singleton ApiClient instance with:
/// - Environment-based configuration
/// - Logging interceptor (if enabled)
/// - Retry interceptor
/// - Error handling interceptor
/// - Auth interceptor
///
/// Copied from [apiClient].
@ProviderFor(apiClient)
final apiClientProvider = AutoDisposeProvider<ApiClient>.internal(
  apiClient,
  name: r'apiClientProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$apiClientHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef ApiClientRef = AutoDisposeProviderRef<ApiClient>;
String _$playerRemoteDataSourceHash() =>
    r'03f26e3be679f91103c7f026e3562a18eceed898';

/// Remote Data Sources
///
/// Copied from [playerRemoteDataSource].
@ProviderFor(playerRemoteDataSource)
final playerRemoteDataSourceProvider =
    AutoDisposeProvider<PlayerRemoteDataSource>.internal(
  playerRemoteDataSource,
  name: r'playerRemoteDataSourceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$playerRemoteDataSourceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef PlayerRemoteDataSourceRef
    = AutoDisposeProviderRef<PlayerRemoteDataSource>;
String _$playerLocalDataSourceHash() =>
    r'5d42e2f9212b8fe9dd2033713c4c324d501ea67a';

/// Local Data Sources
///
/// Copied from [playerLocalDataSource].
@ProviderFor(playerLocalDataSource)
final playerLocalDataSourceProvider =
    AutoDisposeFutureProvider<PlayerLocalDataSource>.internal(
  playerLocalDataSource,
  name: r'playerLocalDataSourceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$playerLocalDataSourceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef PlayerLocalDataSourceRef
    = AutoDisposeFutureProviderRef<PlayerLocalDataSource>;
String _$playerRepositoryHash() => r'ccf60e4294e7224b1592d20046e79009cf9ba671';

/// Repositories
///
/// Copied from [playerRepository].
@ProviderFor(playerRepository)
final playerRepositoryProvider =
    AutoDisposeFutureProvider<PlayerRepository>.internal(
  playerRepository,
  name: r'playerRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$playerRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef PlayerRepositoryRef = AutoDisposeFutureProviderRef<PlayerRepository>;
String _$getPlayersHash() => r'b900d4fb3fb8a2147e498b8409dc2ea69a8a8512';

/// Use Cases
///
/// Copied from [getPlayers].
@ProviderFor(getPlayers)
final getPlayersProvider = AutoDisposeProvider<GetPlayers>.internal(
  getPlayers,
  name: r'getPlayersProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$getPlayersHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef GetPlayersRef = AutoDisposeProviderRef<GetPlayers>;
String _$cacheServiceHash() => r'09a04defa593be1e2a5e9f3f7210d8b6a6d4ef76';

/// Cache Service Provider
///
/// Copied from [cacheService].
@ProviderFor(cacheService)
final cacheServiceProvider = AutoDisposeFutureProvider<CacheService>.internal(
  cacheService,
  name: r'cacheServiceProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$cacheServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef CacheServiceRef = AutoDisposeFutureProviderRef<CacheService>;
String _$matchRemoteDataSourceHash() =>
    r'28cf24c327eb545b4753f8160bdaf541fed7afb0';

/// Match Remote Data Source Provider
///
/// Copied from [matchRemoteDataSource].
@ProviderFor(matchRemoteDataSource)
final matchRemoteDataSourceProvider =
    AutoDisposeProvider<MatchRemoteDataSource>.internal(
  matchRemoteDataSource,
  name: r'matchRemoteDataSourceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$matchRemoteDataSourceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef MatchRemoteDataSourceRef
    = AutoDisposeProviderRef<MatchRemoteDataSource>;
String _$matchRepositoryHash() => r'3de88165441126bd9c6ca57388b61e5f12010074';

/// Match Repository Provider
///
/// Copied from [matchRepository].
@ProviderFor(matchRepository)
final matchRepositoryProvider =
    AutoDisposeFutureProvider<MatchRepository>.internal(
  matchRepository,
  name: r'matchRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$matchRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef MatchRepositoryRef = AutoDisposeFutureProviderRef<MatchRepository>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
