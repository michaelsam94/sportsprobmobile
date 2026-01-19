/// Base async state class for handling loading, error, and data states
sealed class AsyncState<T> {
  const AsyncState();
}

/// Initial state - no data loaded yet
class AsyncInitial<T> extends AsyncState<T> {
  const AsyncInitial();
}

/// Loading state - data is being fetched
class AsyncLoading<T> extends AsyncState<T> {
  final T? previousData;
  const AsyncLoading({this.previousData});
}

/// Success state - data loaded successfully
class AsyncSuccess<T> extends AsyncState<T> {
  final T data;
  const AsyncSuccess(this.data);
}

/// Error state - an error occurred
class AsyncError<T> extends AsyncState<T> {
  final String message;
  final T? previousData;
  final Object? error;
  const AsyncError(
    this.message, {
    this.previousData,
    this.error,
  });
}

/// Extension methods for AsyncState
extension AsyncStateExtensions<T> on AsyncState<T> {
  /// Check if state is loading
  bool get isLoading => this is AsyncLoading<T>;

  /// Check if state has data
  bool get hasData => this is AsyncSuccess<T>;

  /// Check if state has error
  bool get hasError => this is AsyncError<T>;

  /// Get data if available
  T? get dataOrNull {
    return switch (this) {
      AsyncSuccess<T>(:final data) => data,
      AsyncLoading<T>(:final previousData) => previousData,
      AsyncError<T>(:final previousData) => previousData,
      _ => null,
    };
  }

  /// Get error message if available
  String? get errorMessage {
    return switch (this) {
      AsyncError<T>(:final message) => message,
      _ => null,
    };
  }

  /// Map the data if available
  R? mapData<R>(R Function(T data) mapper) {
    return dataOrNull != null ? mapper(dataOrNull as T) : null;
  }
}

