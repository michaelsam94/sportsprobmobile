// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'players_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$playersHash() => r'd8b0272654b93876d8a3a69ea23cf48f22fd5595';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// Players list provider
///
/// Copied from [players].
@ProviderFor(players)
const playersProvider = PlayersFamily();

/// Players list provider
///
/// Copied from [players].
class PlayersFamily extends Family<AsyncValue<List<Player>>> {
  /// Players list provider
  ///
  /// Copied from [players].
  const PlayersFamily();

  /// Players list provider
  ///
  /// Copied from [players].
  PlayersProvider call({
    String? teamId,
    String? leagueId,
    int? season,
  }) {
    return PlayersProvider(
      teamId: teamId,
      leagueId: leagueId,
      season: season,
    );
  }

  @override
  PlayersProvider getProviderOverride(
    covariant PlayersProvider provider,
  ) {
    return call(
      teamId: provider.teamId,
      leagueId: provider.leagueId,
      season: provider.season,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'playersProvider';
}

/// Players list provider
///
/// Copied from [players].
class PlayersProvider extends AutoDisposeFutureProvider<List<Player>> {
  /// Players list provider
  ///
  /// Copied from [players].
  PlayersProvider({
    String? teamId,
    String? leagueId,
    int? season,
  }) : this._internal(
          (ref) => players(
            ref as PlayersRef,
            teamId: teamId,
            leagueId: leagueId,
            season: season,
          ),
          from: playersProvider,
          name: r'playersProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$playersHash,
          dependencies: PlayersFamily._dependencies,
          allTransitiveDependencies: PlayersFamily._allTransitiveDependencies,
          teamId: teamId,
          leagueId: leagueId,
          season: season,
        );

  PlayersProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.teamId,
    required this.leagueId,
    required this.season,
  }) : super.internal();

  final String? teamId;
  final String? leagueId;
  final int? season;

  @override
  Override overrideWith(
    FutureOr<List<Player>> Function(PlayersRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: PlayersProvider._internal(
        (ref) => create(ref as PlayersRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        teamId: teamId,
        leagueId: leagueId,
        season: season,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<Player>> createElement() {
    return _PlayersProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is PlayersProvider &&
        other.teamId == teamId &&
        other.leagueId == leagueId &&
        other.season == season;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, teamId.hashCode);
    hash = _SystemHash.combine(hash, leagueId.hashCode);
    hash = _SystemHash.combine(hash, season.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin PlayersRef on AutoDisposeFutureProviderRef<List<Player>> {
  /// The parameter `teamId` of this provider.
  String? get teamId;

  /// The parameter `leagueId` of this provider.
  String? get leagueId;

  /// The parameter `season` of this provider.
  int? get season;
}

class _PlayersProviderElement
    extends AutoDisposeFutureProviderElement<List<Player>> with PlayersRef {
  _PlayersProviderElement(super.provider);

  @override
  String? get teamId => (origin as PlayersProvider).teamId;
  @override
  String? get leagueId => (origin as PlayersProvider).leagueId;
  @override
  int? get season => (origin as PlayersProvider).season;
}

String _$playerByIdHash() => r'3e0057bb393608f60f6f9e14eaf850052d0e9a82';

/// Player by ID provider
///
/// Copied from [playerById].
@ProviderFor(playerById)
const playerByIdProvider = PlayerByIdFamily();

/// Player by ID provider
///
/// Copied from [playerById].
class PlayerByIdFamily extends Family<AsyncValue<Player>> {
  /// Player by ID provider
  ///
  /// Copied from [playerById].
  const PlayerByIdFamily();

  /// Player by ID provider
  ///
  /// Copied from [playerById].
  PlayerByIdProvider call(
    String id,
  ) {
    return PlayerByIdProvider(
      id,
    );
  }

  @override
  PlayerByIdProvider getProviderOverride(
    covariant PlayerByIdProvider provider,
  ) {
    return call(
      provider.id,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'playerByIdProvider';
}

/// Player by ID provider
///
/// Copied from [playerById].
class PlayerByIdProvider extends AutoDisposeFutureProvider<Player> {
  /// Player by ID provider
  ///
  /// Copied from [playerById].
  PlayerByIdProvider(
    String id,
  ) : this._internal(
          (ref) => playerById(
            ref as PlayerByIdRef,
            id,
          ),
          from: playerByIdProvider,
          name: r'playerByIdProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$playerByIdHash,
          dependencies: PlayerByIdFamily._dependencies,
          allTransitiveDependencies:
              PlayerByIdFamily._allTransitiveDependencies,
          id: id,
        );

  PlayerByIdProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.id,
  }) : super.internal();

  final String id;

  @override
  Override overrideWith(
    FutureOr<Player> Function(PlayerByIdRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: PlayerByIdProvider._internal(
        (ref) => create(ref as PlayerByIdRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        id: id,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<Player> createElement() {
    return _PlayerByIdProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is PlayerByIdProvider && other.id == id;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, id.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin PlayerByIdRef on AutoDisposeFutureProviderRef<Player> {
  /// The parameter `id` of this provider.
  String get id;
}

class _PlayerByIdProviderElement
    extends AutoDisposeFutureProviderElement<Player> with PlayerByIdRef {
  _PlayerByIdProviderElement(super.provider);

  @override
  String get id => (origin as PlayerByIdProvider).id;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
