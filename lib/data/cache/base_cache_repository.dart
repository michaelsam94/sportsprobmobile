import 'package:hive_flutter/hive_flutter.dart';
import 'cache_metadata.dart';

/// Base cache repository with TTL and versioning support
abstract class BaseCacheRepository<T> {
  final Box<Map> box;
  final Box<Map> metadataBox;
  final String entityType;
  final Duration defaultTTL;
  final String cacheVersion;

  BaseCacheRepository({
    required this.box,
    required this.metadataBox,
    required this.entityType,
    this.defaultTTL = const Duration(hours: 24),
    this.cacheVersion = '1.0.0',
  });

  /// Get cache key for entity
  String getCacheKey(String id) => '$entityType:$id';

  /// Get metadata key
  String getMetadataKey(String id) => 'metadata:$entityType:$id';

  /// Get all cache keys for this entity type
  String getListCacheKey() => 'list:$entityType';

  /// Get list metadata key
  String getListMetadataKey() => 'metadata:list:$entityType';

  /// Cache single entity
  Future<void> cacheEntity(String id, T entity, {Duration? ttl}) async {
    final key = getCacheKey(id);
    final metadataKey = getMetadataKey(id);

    // Convert entity to JSON
    final json = entityToJson(entity);

    // Store entity
    await box.put(key, json);

    // Store metadata
    final metadata = CacheMetadata.withTTL(
      version: cacheVersion,
      ttl: ttl ?? defaultTTL,
    );
    await metadataBox.put(metadataKey, metadata.toJson());
  }

  /// Cache list of entities
  Future<void> cacheList(
    List<T> entities, {
    Duration? ttl,
    String? customKey,
  }) async {
    final key = customKey ?? getListCacheKey();
    final metadataKey = getListMetadataKey();

    // Convert entities to JSON
    final jsonList = entities.map((e) => entityToJson(e)).toList();

    // Store list
    await box.put(key, {'items': jsonList});

    // Store metadata
    final metadata = CacheMetadata.withTTL(
      version: cacheVersion,
      ttl: ttl ?? defaultTTL,
    );
    await metadataBox.put(metadataKey, metadata.toJson());
  }

  /// Get cached entity
  Future<T?> getCachedEntity(String id) async {
    final key = getCacheKey(id);
    final metadataKey = getMetadataKey(id);

    // Check metadata
    final metadataJson = metadataBox.get(metadataKey);
    if (metadataJson == null) return null;

    final metadata = CacheMetadata.fromJson(Map<String, dynamic>.from(metadataJson));
    if (metadata.isExpired) {
      // Cache expired, remove it
      await box.delete(key);
      await metadataBox.delete(metadataKey);
      return null;
    }

    // Check version
    if (metadata.version != cacheVersion) {
      // Version mismatch, clear cache
      await box.delete(key);
      await metadataBox.delete(metadataKey);
      return null;
    }

    // Get entity
    final json = box.get(key);
    if (json == null) return null;

    return jsonToEntity(Map<String, dynamic>.from(json));
  }

  /// Get cached list
  Future<List<T>> getCachedList({String? customKey}) async {
    final key = customKey ?? getListCacheKey();
    final metadataKey = getListMetadataKey();

    // Check metadata
    final metadataJson = metadataBox.get(metadataKey);
    if (metadataJson == null) return [];

    final metadata = CacheMetadata.fromJson(Map<String, dynamic>.from(metadataJson));
    if (metadata.isExpired) {
      // Cache expired, remove it
      await box.delete(key);
      await metadataBox.delete(metadataKey);
      return [];
    }

    // Check version
    if (metadata.version != cacheVersion) {
      // Version mismatch, clear cache
      await box.delete(key);
      await metadataBox.delete(metadataKey);
      return [];
    }

    // Get list
    final data = box.get(key);
    if (data == null) return [];

    final List<dynamic> jsonList = data['items'] ?? [];
    return jsonList.map((json) => jsonToEntity(Map<String, dynamic>.from(json))).toList();
  }

  /// Clear cached entity
  Future<void> clearEntity(String id) async {
    final key = getCacheKey(id);
    final metadataKey = getMetadataKey(id);
    await box.delete(key);
    await metadataBox.delete(metadataKey);
  }

  /// Clear cached list
  Future<void> clearList({String? customKey}) async {
    final key = customKey ?? getListCacheKey();
    final metadataKey = getListMetadataKey();
    await box.delete(key);
    await metadataBox.delete(metadataKey);
  }

  /// Clear all cache for this entity type
  Future<void> clearAll() async {
    // Clear all entities
    final keysToDelete = <String>[];
    for (final key in box.keys) {
      if (key.toString().startsWith('$entityType:')) {
        keysToDelete.add(key.toString());
      }
    }
    for (final key in keysToDelete) {
      await box.delete(key);
      await metadataBox.delete('metadata:$key');
    }

    // Clear list cache
    await clearList();
  }

  /// Get cache metadata
  Future<CacheMetadata?> getCacheMetadata(String id) async {
    final metadataKey = getMetadataKey(id);
    final metadataJson = metadataBox.get(metadataKey);
    if (metadataJson == null) return null;
    return CacheMetadata.fromJson(Map<String, dynamic>.from(metadataJson));
  }

  /// Check if entity is cached and valid
  Future<bool> isCached(String id) async {
    final metadata = await getCacheMetadata(id);
    if (metadata == null) return false;
    if (metadata.isExpired) return false;
    if (metadata.version != cacheVersion) return false;
    return box.containsKey(getCacheKey(id));
  }

  /// Clean expired cache entries
  Future<int> cleanExpired() async {
    int cleaned = 0;
    final keysToDelete = <String>[];

    for (final key in metadataBox.keys) {
      if (key.toString().startsWith('metadata:$entityType:')) {
        final metadataJson = metadataBox.get(key);
        if (metadataJson != null) {
          final metadata = CacheMetadata.fromJson(Map<String, dynamic>.from(metadataJson));
          if (metadata.isExpired || metadata.version != cacheVersion) {
            keysToDelete.add(key.toString());
          }
        }
      }
    }

    for (final metadataKey in keysToDelete) {
      // Extract entity ID from metadata key
      final entityId = metadataKey.replaceFirst('metadata:$entityType:', '');
      final entityKey = getCacheKey(entityId);
      
      await box.delete(entityKey);
      await metadataBox.delete(metadataKey);
      cleaned++;
    }

    return cleaned;
  }

  /// Convert entity to JSON (to be implemented by subclasses)
  Map<String, dynamic> entityToJson(T entity);

  /// Convert JSON to entity (to be implemented by subclasses)
  T jsonToEntity(Map<String, dynamic> json);
}

