/// Cache metadata for TTL and versioning
class CacheMetadata {
  final DateTime cachedAt;
  final DateTime? expiresAt;
  final String version;
  final Map<String, dynamic>? additionalData;

  const CacheMetadata({
    required this.cachedAt,
    this.expiresAt,
    required this.version,
    this.additionalData,
  });

  /// Check if cache is expired
  bool get isExpired {
    if (expiresAt == null) return false;
    return DateTime.now().isAfter(expiresAt!);
  }

  /// Get time until expiration in seconds
  int? get secondsUntilExpiration {
    if (expiresAt == null) return null;
    final now = DateTime.now();
    if (now.isAfter(expiresAt!)) return 0;
    return expiresAt!.difference(now).inSeconds;
  }

  /// Create metadata with TTL
  factory CacheMetadata.withTTL({
    required String version,
    required Duration ttl,
    Map<String, dynamic>? additionalData,
  }) {
    final now = DateTime.now();
    return CacheMetadata(
      cachedAt: now,
      expiresAt: now.add(ttl),
      version: version,
      additionalData: additionalData,
    );
  }

  /// Create metadata without expiration
  factory CacheMetadata.withoutExpiration({
    required String version,
    Map<String, dynamic>? additionalData,
  }) {
    return CacheMetadata(
      cachedAt: DateTime.now(),
      expiresAt: null,
      version: version,
      additionalData: additionalData,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'cached_at': cachedAt.toIso8601String(),
      'expires_at': expiresAt?.toIso8601String(),
      'version': version,
      'additional_data': additionalData,
    };
  }

  /// Create from JSON
  factory CacheMetadata.fromJson(Map<String, dynamic> json) {
    return CacheMetadata(
      cachedAt: DateTime.parse(json['cached_at'] as String),
      expiresAt: json['expires_at'] != null
          ? DateTime.parse(json['expires_at'] as String)
          : null,
      version: json['version'] as String,
      additionalData: json['additional_data'] as Map<String, dynamic>?,
    );
  }
}

