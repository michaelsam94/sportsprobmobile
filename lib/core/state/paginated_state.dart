import 'async_state.dart';

/// State for paginated data
class PaginatedState<T> {
  final List<T> items;
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasMore;
  final String? errorMessage;
  final int currentPage;
  final int pageSize;

  const PaginatedState({
    this.items = const [],
    this.isLoading = false,
    this.isLoadingMore = false,
    this.hasMore = true,
    this.errorMessage,
    this.currentPage = 0,
    this.pageSize = 20,
  });

  /// Initial state
  factory PaginatedState.initial({int pageSize = 20}) {
    return PaginatedState<T>(
      items: [],
      isLoading: false,
      isLoadingMore: false,
      hasMore: true,
      currentPage: 0,
      pageSize: pageSize,
    );
  }

  /// Loading state (initial load)
  PaginatedState<T> copyWithLoading() {
    return PaginatedState<T>(
      items: items,
      isLoading: true,
      isLoadingMore: false,
      hasMore: hasMore,
      currentPage: currentPage,
      pageSize: pageSize,
    );
  }

  /// Loading more state (pagination)
  PaginatedState<T> copyWithLoadingMore() {
    return PaginatedState<T>(
      items: items,
      isLoading: false,
      isLoadingMore: true,
      hasMore: hasMore,
      currentPage: currentPage,
      pageSize: pageSize,
    );
  }

  /// Success state
  PaginatedState<T> copyWithSuccess({
    required List<T> newItems,
    required bool hasMore,
    int? page,
  }) {
    return PaginatedState<T>(
      items: newItems,
      isLoading: false,
      isLoadingMore: false,
      hasMore: hasMore,
      currentPage: page ?? currentPage,
      pageSize: pageSize,
    );
  }

  /// Error state
  PaginatedState<T> copyWithError(String message) {
    return PaginatedState<T>(
      items: items,
      isLoading: false,
      isLoadingMore: false,
      hasMore: hasMore,
      errorMessage: message,
      currentPage: currentPage,
      pageSize: pageSize,
    );
  }

  /// Append items (for pagination)
  PaginatedState<T> appendItems({
    required List<T> newItems,
    required bool hasMore,
    int? page,
  }) {
    return PaginatedState<T>(
      items: [...items, ...newItems],
      isLoading: false,
      isLoadingMore: false,
      hasMore: hasMore,
      currentPage: page ?? (currentPage + 1),
      pageSize: pageSize,
    );
  }

  /// Refresh state (reset to initial)
  PaginatedState<T> refresh() {
    return PaginatedState<T>(
      items: [],
      isLoading: true,
      isLoadingMore: false,
      hasMore: true,
      currentPage: 0,
      pageSize: pageSize,
    );
  }

  /// Clear error
  PaginatedState<T> clearError() {
    return PaginatedState<T>(
      items: items,
      isLoading: isLoading,
      isLoadingMore: isLoadingMore,
      hasMore: hasMore,
      errorMessage: null,
      currentPage: currentPage,
      pageSize: pageSize,
    );
  }

  /// Check if can load more
  bool get canLoadMore => hasMore && !isLoading && !isLoadingMore;

  /// Check if has items
  bool get hasItems => items.isNotEmpty;

  /// Check if is empty
  bool get isEmpty => items.isEmpty && !isLoading && errorMessage == null;
}

