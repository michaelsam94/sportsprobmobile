/// Mapper utility for converting between domain entities and data models
class EntityMapper {
  /// Convert list of models to list of entities
  static List<TEntity> toEntityList<TModel, TEntity>(
    List<TModel> models,
    TEntity Function(TModel) mapper,
  ) {
    return models.map(mapper).toList();
  }

  /// Convert list of entities to list of models
  static List<TModel> toModelList<TEntity, TModel>(
    List<TEntity> entities,
    TModel Function(TEntity) mapper,
  ) {
    return entities.map(mapper).toList();
  }
}

