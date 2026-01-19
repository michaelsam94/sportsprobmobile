// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'match_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$matchViewModelHash() => r'cdd0d7f1107ae42bed2636e8ed6668adb5c0b519';

/// Match view model provider
///
/// Copied from [matchViewModel].
@ProviderFor(matchViewModel)
final matchViewModelProvider = AutoDisposeProvider<MatchViewModel>.internal(
  matchViewModel,
  name: r'matchViewModelProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$matchViewModelHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef MatchViewModelRef = AutoDisposeProviderRef<MatchViewModel>;
String _$liveMatchesHash() => r'5c743c40dd0f7ade5070bcf517b7682253ceb9a2';

/// Live matches provider
///
/// Copied from [LiveMatches].
@ProviderFor(LiveMatches)
final liveMatchesProvider = AutoDisposeNotifierProvider<LiveMatches,
    app_state.AsyncState<List<Match>>>.internal(
  LiveMatches.new,
  name: r'liveMatchesProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$liveMatchesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$LiveMatches = AutoDisposeNotifier<app_state.AsyncState<List<Match>>>;
String _$matchDetailsHash() => r'99b2a06a9d9aa9dfdc85bfdde651d910dd512a6a';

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

abstract class _$MatchDetails
    extends BuildlessAutoDisposeNotifier<app_state.AsyncState<Match>> {
  late final String matchId;

  app_state.AsyncState<Match> build(
    String matchId,
  );
}

/// Match details provider
///
/// Copied from [MatchDetails].
@ProviderFor(MatchDetails)
const matchDetailsProvider = MatchDetailsFamily();

/// Match details provider
///
/// Copied from [MatchDetails].
class MatchDetailsFamily extends Family<app_state.AsyncState<Match>> {
  /// Match details provider
  ///
  /// Copied from [MatchDetails].
  const MatchDetailsFamily();

  /// Match details provider
  ///
  /// Copied from [MatchDetails].
  MatchDetailsProvider call(
    String matchId,
  ) {
    return MatchDetailsProvider(
      matchId,
    );
  }

  @override
  MatchDetailsProvider getProviderOverride(
    covariant MatchDetailsProvider provider,
  ) {
    return call(
      provider.matchId,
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
  String? get name => r'matchDetailsProvider';
}

/// Match details provider
///
/// Copied from [MatchDetails].
class MatchDetailsProvider extends AutoDisposeNotifierProviderImpl<MatchDetails,
    app_state.AsyncState<Match>> {
  /// Match details provider
  ///
  /// Copied from [MatchDetails].
  MatchDetailsProvider(
    String matchId,
  ) : this._internal(
          () => MatchDetails()..matchId = matchId,
          from: matchDetailsProvider,
          name: r'matchDetailsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$matchDetailsHash,
          dependencies: MatchDetailsFamily._dependencies,
          allTransitiveDependencies:
              MatchDetailsFamily._allTransitiveDependencies,
          matchId: matchId,
        );

  MatchDetailsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.matchId,
  }) : super.internal();

  final String matchId;

  @override
  app_state.AsyncState<Match> runNotifierBuild(
    covariant MatchDetails notifier,
  ) {
    return notifier.build(
      matchId,
    );
  }

  @override
  Override overrideWith(MatchDetails Function() create) {
    return ProviderOverride(
      origin: this,
      override: MatchDetailsProvider._internal(
        () => create()..matchId = matchId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        matchId: matchId,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<MatchDetails, app_state.AsyncState<Match>>
      createElement() {
    return _MatchDetailsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is MatchDetailsProvider && other.matchId == matchId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, matchId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin MatchDetailsRef
    on AutoDisposeNotifierProviderRef<app_state.AsyncState<Match>> {
  /// The parameter `matchId` of this provider.
  String get matchId;
}

class _MatchDetailsProviderElement extends AutoDisposeNotifierProviderElement<
    MatchDetails, app_state.AsyncState<Match>> with MatchDetailsRef {
  _MatchDetailsProviderElement(super.provider);

  @override
  String get matchId => (origin as MatchDetailsProvider).matchId;
}

String _$matchAnalyticsHash() => r'4d9b8539c8b5a799bd7da56265da89e44779c5e9';

abstract class _$MatchAnalytics extends BuildlessAutoDisposeNotifier<
    app_state.AsyncState<Map<String, dynamic>>> {
  late final String matchId;

  app_state.AsyncState<Map<String, dynamic>> build(
    String matchId,
  );
}

/// Match analytics provider
///
/// Copied from [MatchAnalytics].
@ProviderFor(MatchAnalytics)
const matchAnalyticsProvider = MatchAnalyticsFamily();

/// Match analytics provider
///
/// Copied from [MatchAnalytics].
class MatchAnalyticsFamily
    extends Family<app_state.AsyncState<Map<String, dynamic>>> {
  /// Match analytics provider
  ///
  /// Copied from [MatchAnalytics].
  const MatchAnalyticsFamily();

  /// Match analytics provider
  ///
  /// Copied from [MatchAnalytics].
  MatchAnalyticsProvider call(
    String matchId,
  ) {
    return MatchAnalyticsProvider(
      matchId,
    );
  }

  @override
  MatchAnalyticsProvider getProviderOverride(
    covariant MatchAnalyticsProvider provider,
  ) {
    return call(
      provider.matchId,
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
  String? get name => r'matchAnalyticsProvider';
}

/// Match analytics provider
///
/// Copied from [MatchAnalytics].
class MatchAnalyticsProvider extends AutoDisposeNotifierProviderImpl<
    MatchAnalytics, app_state.AsyncState<Map<String, dynamic>>> {
  /// Match analytics provider
  ///
  /// Copied from [MatchAnalytics].
  MatchAnalyticsProvider(
    String matchId,
  ) : this._internal(
          () => MatchAnalytics()..matchId = matchId,
          from: matchAnalyticsProvider,
          name: r'matchAnalyticsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$matchAnalyticsHash,
          dependencies: MatchAnalyticsFamily._dependencies,
          allTransitiveDependencies:
              MatchAnalyticsFamily._allTransitiveDependencies,
          matchId: matchId,
        );

  MatchAnalyticsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.matchId,
  }) : super.internal();

  final String matchId;

  @override
  app_state.AsyncState<Map<String, dynamic>> runNotifierBuild(
    covariant MatchAnalytics notifier,
  ) {
    return notifier.build(
      matchId,
    );
  }

  @override
  Override overrideWith(MatchAnalytics Function() create) {
    return ProviderOverride(
      origin: this,
      override: MatchAnalyticsProvider._internal(
        () => create()..matchId = matchId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        matchId: matchId,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<MatchAnalytics,
      app_state.AsyncState<Map<String, dynamic>>> createElement() {
    return _MatchAnalyticsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is MatchAnalyticsProvider && other.matchId == matchId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, matchId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin MatchAnalyticsRef on AutoDisposeNotifierProviderRef<
    app_state.AsyncState<Map<String, dynamic>>> {
  /// The parameter `matchId` of this provider.
  String get matchId;
}

class _MatchAnalyticsProviderElement extends AutoDisposeNotifierProviderElement<
    MatchAnalytics,
    app_state.AsyncState<Map<String, dynamic>>> with MatchAnalyticsRef {
  _MatchAnalyticsProviderElement(super.provider);

  @override
  String get matchId => (origin as MatchAnalyticsProvider).matchId;
}

String _$historicalMatchesHash() => r'175faad87204473187a81773feafa801f814551e';

abstract class _$HistoricalMatches
    extends BuildlessAutoDisposeNotifier<PaginatedState<HistoricalMatch>> {
  late final String? teamId;
  late final String? leagueId;
  late final int? season;

  PaginatedState<HistoricalMatch> build({
    String? teamId,
    String? leagueId,
    int? season,
  });
}

/// Historical matches provider (paginated)
///
/// Copied from [HistoricalMatches].
@ProviderFor(HistoricalMatches)
const historicalMatchesProvider = HistoricalMatchesFamily();

/// Historical matches provider (paginated)
///
/// Copied from [HistoricalMatches].
class HistoricalMatchesFamily extends Family<PaginatedState<HistoricalMatch>> {
  /// Historical matches provider (paginated)
  ///
  /// Copied from [HistoricalMatches].
  const HistoricalMatchesFamily();

  /// Historical matches provider (paginated)
  ///
  /// Copied from [HistoricalMatches].
  HistoricalMatchesProvider call({
    String? teamId,
    String? leagueId,
    int? season,
  }) {
    return HistoricalMatchesProvider(
      teamId: teamId,
      leagueId: leagueId,
      season: season,
    );
  }

  @override
  HistoricalMatchesProvider getProviderOverride(
    covariant HistoricalMatchesProvider provider,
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
  String? get name => r'historicalMatchesProvider';
}

/// Historical matches provider (paginated)
///
/// Copied from [HistoricalMatches].
class HistoricalMatchesProvider extends AutoDisposeNotifierProviderImpl<
    HistoricalMatches, PaginatedState<HistoricalMatch>> {
  /// Historical matches provider (paginated)
  ///
  /// Copied from [HistoricalMatches].
  HistoricalMatchesProvider({
    String? teamId,
    String? leagueId,
    int? season,
  }) : this._internal(
          () => HistoricalMatches()
            ..teamId = teamId
            ..leagueId = leagueId
            ..season = season,
          from: historicalMatchesProvider,
          name: r'historicalMatchesProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$historicalMatchesHash,
          dependencies: HistoricalMatchesFamily._dependencies,
          allTransitiveDependencies:
              HistoricalMatchesFamily._allTransitiveDependencies,
          teamId: teamId,
          leagueId: leagueId,
          season: season,
        );

  HistoricalMatchesProvider._internal(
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
  PaginatedState<HistoricalMatch> runNotifierBuild(
    covariant HistoricalMatches notifier,
  ) {
    return notifier.build(
      teamId: teamId,
      leagueId: leagueId,
      season: season,
    );
  }

  @override
  Override overrideWith(HistoricalMatches Function() create) {
    return ProviderOverride(
      origin: this,
      override: HistoricalMatchesProvider._internal(
        () => create()
          ..teamId = teamId
          ..leagueId = leagueId
          ..season = season,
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
  AutoDisposeNotifierProviderElement<HistoricalMatches,
      PaginatedState<HistoricalMatch>> createElement() {
    return _HistoricalMatchesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is HistoricalMatchesProvider &&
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

mixin HistoricalMatchesRef
    on AutoDisposeNotifierProviderRef<PaginatedState<HistoricalMatch>> {
  /// The parameter `teamId` of this provider.
  String? get teamId;

  /// The parameter `leagueId` of this provider.
  String? get leagueId;

  /// The parameter `season` of this provider.
  int? get season;
}

class _HistoricalMatchesProviderElement
    extends AutoDisposeNotifierProviderElement<HistoricalMatches,
        PaginatedState<HistoricalMatch>> with HistoricalMatchesRef {
  _HistoricalMatchesProviderElement(super.provider);

  @override
  String? get teamId => (origin as HistoricalMatchesProvider).teamId;
  @override
  String? get leagueId => (origin as HistoricalMatchesProvider).leagueId;
  @override
  int? get season => (origin as HistoricalMatchesProvider).season;
}

String _$geminiMatchAnalysisHash() =>
    r'4c2ca6ac50f938a682096ee816f9fd7bc15f2f82';

abstract class _$GeminiMatchAnalysis extends BuildlessAutoDisposeNotifier<
    app_state.AsyncState<Map<String, dynamic>>> {
  late final String homeTeam;
  late final String awayTeam;
  late final String? sport;
  late final String? league;
  late final String? matchDate;

  app_state.AsyncState<Map<String, dynamic>> build({
    required String homeTeam,
    required String awayTeam,
    String? sport,
    String? league,
    String? matchDate,
  });
}

/// Gemini AI Match Analysis Provider
///
/// Copied from [GeminiMatchAnalysis].
@ProviderFor(GeminiMatchAnalysis)
const geminiMatchAnalysisProvider = GeminiMatchAnalysisFamily();

/// Gemini AI Match Analysis Provider
///
/// Copied from [GeminiMatchAnalysis].
class GeminiMatchAnalysisFamily
    extends Family<app_state.AsyncState<Map<String, dynamic>>> {
  /// Gemini AI Match Analysis Provider
  ///
  /// Copied from [GeminiMatchAnalysis].
  const GeminiMatchAnalysisFamily();

  /// Gemini AI Match Analysis Provider
  ///
  /// Copied from [GeminiMatchAnalysis].
  GeminiMatchAnalysisProvider call({
    required String homeTeam,
    required String awayTeam,
    String? sport,
    String? league,
    String? matchDate,
  }) {
    return GeminiMatchAnalysisProvider(
      homeTeam: homeTeam,
      awayTeam: awayTeam,
      sport: sport,
      league: league,
      matchDate: matchDate,
    );
  }

  @override
  GeminiMatchAnalysisProvider getProviderOverride(
    covariant GeminiMatchAnalysisProvider provider,
  ) {
    return call(
      homeTeam: provider.homeTeam,
      awayTeam: provider.awayTeam,
      sport: provider.sport,
      league: provider.league,
      matchDate: provider.matchDate,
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
  String? get name => r'geminiMatchAnalysisProvider';
}

/// Gemini AI Match Analysis Provider
///
/// Copied from [GeminiMatchAnalysis].
class GeminiMatchAnalysisProvider extends AutoDisposeNotifierProviderImpl<
    GeminiMatchAnalysis, app_state.AsyncState<Map<String, dynamic>>> {
  /// Gemini AI Match Analysis Provider
  ///
  /// Copied from [GeminiMatchAnalysis].
  GeminiMatchAnalysisProvider({
    required String homeTeam,
    required String awayTeam,
    String? sport,
    String? league,
    String? matchDate,
  }) : this._internal(
          () => GeminiMatchAnalysis()
            ..homeTeam = homeTeam
            ..awayTeam = awayTeam
            ..sport = sport
            ..league = league
            ..matchDate = matchDate,
          from: geminiMatchAnalysisProvider,
          name: r'geminiMatchAnalysisProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$geminiMatchAnalysisHash,
          dependencies: GeminiMatchAnalysisFamily._dependencies,
          allTransitiveDependencies:
              GeminiMatchAnalysisFamily._allTransitiveDependencies,
          homeTeam: homeTeam,
          awayTeam: awayTeam,
          sport: sport,
          league: league,
          matchDate: matchDate,
        );

  GeminiMatchAnalysisProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.homeTeam,
    required this.awayTeam,
    required this.sport,
    required this.league,
    required this.matchDate,
  }) : super.internal();

  final String homeTeam;
  final String awayTeam;
  final String? sport;
  final String? league;
  final String? matchDate;

  @override
  app_state.AsyncState<Map<String, dynamic>> runNotifierBuild(
    covariant GeminiMatchAnalysis notifier,
  ) {
    return notifier.build(
      homeTeam: homeTeam,
      awayTeam: awayTeam,
      sport: sport,
      league: league,
      matchDate: matchDate,
    );
  }

  @override
  Override overrideWith(GeminiMatchAnalysis Function() create) {
    return ProviderOverride(
      origin: this,
      override: GeminiMatchAnalysisProvider._internal(
        () => create()
          ..homeTeam = homeTeam
          ..awayTeam = awayTeam
          ..sport = sport
          ..league = league
          ..matchDate = matchDate,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        homeTeam: homeTeam,
        awayTeam: awayTeam,
        sport: sport,
        league: league,
        matchDate: matchDate,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<GeminiMatchAnalysis,
      app_state.AsyncState<Map<String, dynamic>>> createElement() {
    return _GeminiMatchAnalysisProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GeminiMatchAnalysisProvider &&
        other.homeTeam == homeTeam &&
        other.awayTeam == awayTeam &&
        other.sport == sport &&
        other.league == league &&
        other.matchDate == matchDate;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, homeTeam.hashCode);
    hash = _SystemHash.combine(hash, awayTeam.hashCode);
    hash = _SystemHash.combine(hash, sport.hashCode);
    hash = _SystemHash.combine(hash, league.hashCode);
    hash = _SystemHash.combine(hash, matchDate.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin GeminiMatchAnalysisRef on AutoDisposeNotifierProviderRef<
    app_state.AsyncState<Map<String, dynamic>>> {
  /// The parameter `homeTeam` of this provider.
  String get homeTeam;

  /// The parameter `awayTeam` of this provider.
  String get awayTeam;

  /// The parameter `sport` of this provider.
  String? get sport;

  /// The parameter `league` of this provider.
  String? get league;

  /// The parameter `matchDate` of this provider.
  String? get matchDate;
}

class _GeminiMatchAnalysisProviderElement
    extends AutoDisposeNotifierProviderElement<GeminiMatchAnalysis,
        app_state.AsyncState<Map<String, dynamic>>>
    with GeminiMatchAnalysisRef {
  _GeminiMatchAnalysisProviderElement(super.provider);

  @override
  String get homeTeam => (origin as GeminiMatchAnalysisProvider).homeTeam;
  @override
  String get awayTeam => (origin as GeminiMatchAnalysisProvider).awayTeam;
  @override
  String? get sport => (origin as GeminiMatchAnalysisProvider).sport;
  @override
  String? get league => (origin as GeminiMatchAnalysisProvider).league;
  @override
  String? get matchDate => (origin as GeminiMatchAnalysisProvider).matchDate;
}

String _$geminiTeamStatisticsHash() =>
    r'e75deb2905c596ec22ee37e5a781153d20dc33e6';

abstract class _$GeminiTeamStatistics extends BuildlessAutoDisposeNotifier<
    app_state.AsyncState<Map<String, dynamic>>> {
  late final String teamName;
  late final String? sport;
  late final String? league;

  app_state.AsyncState<Map<String, dynamic>> build({
    required String teamName,
    String? sport,
    String? league,
  });
}

/// Gemini AI Team Statistics Provider
///
/// Copied from [GeminiTeamStatistics].
@ProviderFor(GeminiTeamStatistics)
const geminiTeamStatisticsProvider = GeminiTeamStatisticsFamily();

/// Gemini AI Team Statistics Provider
///
/// Copied from [GeminiTeamStatistics].
class GeminiTeamStatisticsFamily
    extends Family<app_state.AsyncState<Map<String, dynamic>>> {
  /// Gemini AI Team Statistics Provider
  ///
  /// Copied from [GeminiTeamStatistics].
  const GeminiTeamStatisticsFamily();

  /// Gemini AI Team Statistics Provider
  ///
  /// Copied from [GeminiTeamStatistics].
  GeminiTeamStatisticsProvider call({
    required String teamName,
    String? sport,
    String? league,
  }) {
    return GeminiTeamStatisticsProvider(
      teamName: teamName,
      sport: sport,
      league: league,
    );
  }

  @override
  GeminiTeamStatisticsProvider getProviderOverride(
    covariant GeminiTeamStatisticsProvider provider,
  ) {
    return call(
      teamName: provider.teamName,
      sport: provider.sport,
      league: provider.league,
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
  String? get name => r'geminiTeamStatisticsProvider';
}

/// Gemini AI Team Statistics Provider
///
/// Copied from [GeminiTeamStatistics].
class GeminiTeamStatisticsProvider extends AutoDisposeNotifierProviderImpl<
    GeminiTeamStatistics, app_state.AsyncState<Map<String, dynamic>>> {
  /// Gemini AI Team Statistics Provider
  ///
  /// Copied from [GeminiTeamStatistics].
  GeminiTeamStatisticsProvider({
    required String teamName,
    String? sport,
    String? league,
  }) : this._internal(
          () => GeminiTeamStatistics()
            ..teamName = teamName
            ..sport = sport
            ..league = league,
          from: geminiTeamStatisticsProvider,
          name: r'geminiTeamStatisticsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$geminiTeamStatisticsHash,
          dependencies: GeminiTeamStatisticsFamily._dependencies,
          allTransitiveDependencies:
              GeminiTeamStatisticsFamily._allTransitiveDependencies,
          teamName: teamName,
          sport: sport,
          league: league,
        );

  GeminiTeamStatisticsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.teamName,
    required this.sport,
    required this.league,
  }) : super.internal();

  final String teamName;
  final String? sport;
  final String? league;

  @override
  app_state.AsyncState<Map<String, dynamic>> runNotifierBuild(
    covariant GeminiTeamStatistics notifier,
  ) {
    return notifier.build(
      teamName: teamName,
      sport: sport,
      league: league,
    );
  }

  @override
  Override overrideWith(GeminiTeamStatistics Function() create) {
    return ProviderOverride(
      origin: this,
      override: GeminiTeamStatisticsProvider._internal(
        () => create()
          ..teamName = teamName
          ..sport = sport
          ..league = league,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        teamName: teamName,
        sport: sport,
        league: league,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<GeminiTeamStatistics,
      app_state.AsyncState<Map<String, dynamic>>> createElement() {
    return _GeminiTeamStatisticsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GeminiTeamStatisticsProvider &&
        other.teamName == teamName &&
        other.sport == sport &&
        other.league == league;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, teamName.hashCode);
    hash = _SystemHash.combine(hash, sport.hashCode);
    hash = _SystemHash.combine(hash, league.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin GeminiTeamStatisticsRef on AutoDisposeNotifierProviderRef<
    app_state.AsyncState<Map<String, dynamic>>> {
  /// The parameter `teamName` of this provider.
  String get teamName;

  /// The parameter `sport` of this provider.
  String? get sport;

  /// The parameter `league` of this provider.
  String? get league;
}

class _GeminiTeamStatisticsProviderElement
    extends AutoDisposeNotifierProviderElement<GeminiTeamStatistics,
        app_state.AsyncState<Map<String, dynamic>>>
    with GeminiTeamStatisticsRef {
  _GeminiTeamStatisticsProviderElement(super.provider);

  @override
  String get teamName => (origin as GeminiTeamStatisticsProvider).teamName;
  @override
  String? get sport => (origin as GeminiTeamStatisticsProvider).sport;
  @override
  String? get league => (origin as GeminiTeamStatisticsProvider).league;
}

String _$geminiMatchAnalysisWithContextHash() =>
    r'5f04a765a1dc63bc247ded91da265eb2efa2d942';

abstract class _$GeminiMatchAnalysisWithContext
    extends BuildlessAutoDisposeNotifier<
        app_state.AsyncState<Map<String, dynamic>>> {
  late final Map<String, dynamic> matchData;

  app_state.AsyncState<Map<String, dynamic>> build(
    Map<String, dynamic> matchData,
  );
}

/// Gemini AI Match Analysis with Context Provider
///
/// Copied from [GeminiMatchAnalysisWithContext].
@ProviderFor(GeminiMatchAnalysisWithContext)
const geminiMatchAnalysisWithContextProvider =
    GeminiMatchAnalysisWithContextFamily();

/// Gemini AI Match Analysis with Context Provider
///
/// Copied from [GeminiMatchAnalysisWithContext].
class GeminiMatchAnalysisWithContextFamily
    extends Family<app_state.AsyncState<Map<String, dynamic>>> {
  /// Gemini AI Match Analysis with Context Provider
  ///
  /// Copied from [GeminiMatchAnalysisWithContext].
  const GeminiMatchAnalysisWithContextFamily();

  /// Gemini AI Match Analysis with Context Provider
  ///
  /// Copied from [GeminiMatchAnalysisWithContext].
  GeminiMatchAnalysisWithContextProvider call(
    Map<String, dynamic> matchData,
  ) {
    return GeminiMatchAnalysisWithContextProvider(
      matchData,
    );
  }

  @override
  GeminiMatchAnalysisWithContextProvider getProviderOverride(
    covariant GeminiMatchAnalysisWithContextProvider provider,
  ) {
    return call(
      provider.matchData,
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
  String? get name => r'geminiMatchAnalysisWithContextProvider';
}

/// Gemini AI Match Analysis with Context Provider
///
/// Copied from [GeminiMatchAnalysisWithContext].
class GeminiMatchAnalysisWithContextProvider
    extends AutoDisposeNotifierProviderImpl<GeminiMatchAnalysisWithContext,
        app_state.AsyncState<Map<String, dynamic>>> {
  /// Gemini AI Match Analysis with Context Provider
  ///
  /// Copied from [GeminiMatchAnalysisWithContext].
  GeminiMatchAnalysisWithContextProvider(
    Map<String, dynamic> matchData,
  ) : this._internal(
          () => GeminiMatchAnalysisWithContext()..matchData = matchData,
          from: geminiMatchAnalysisWithContextProvider,
          name: r'geminiMatchAnalysisWithContextProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$geminiMatchAnalysisWithContextHash,
          dependencies: GeminiMatchAnalysisWithContextFamily._dependencies,
          allTransitiveDependencies:
              GeminiMatchAnalysisWithContextFamily._allTransitiveDependencies,
          matchData: matchData,
        );

  GeminiMatchAnalysisWithContextProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.matchData,
  }) : super.internal();

  final Map<String, dynamic> matchData;

  @override
  app_state.AsyncState<Map<String, dynamic>> runNotifierBuild(
    covariant GeminiMatchAnalysisWithContext notifier,
  ) {
    return notifier.build(
      matchData,
    );
  }

  @override
  Override overrideWith(GeminiMatchAnalysisWithContext Function() create) {
    return ProviderOverride(
      origin: this,
      override: GeminiMatchAnalysisWithContextProvider._internal(
        () => create()..matchData = matchData,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        matchData: matchData,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<GeminiMatchAnalysisWithContext,
      app_state.AsyncState<Map<String, dynamic>>> createElement() {
    return _GeminiMatchAnalysisWithContextProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GeminiMatchAnalysisWithContextProvider &&
        other.matchData == matchData;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, matchData.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin GeminiMatchAnalysisWithContextRef on AutoDisposeNotifierProviderRef<
    app_state.AsyncState<Map<String, dynamic>>> {
  /// The parameter `matchData` of this provider.
  Map<String, dynamic> get matchData;
}

class _GeminiMatchAnalysisWithContextProviderElement
    extends AutoDisposeNotifierProviderElement<GeminiMatchAnalysisWithContext,
        app_state.AsyncState<Map<String, dynamic>>>
    with GeminiMatchAnalysisWithContextRef {
  _GeminiMatchAnalysisWithContextProviderElement(super.provider);

  @override
  Map<String, dynamic> get matchData =>
      (origin as GeminiMatchAnalysisWithContextProvider).matchData;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
