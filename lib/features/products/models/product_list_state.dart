/// State enum for product list
enum ProductListState {
  /// Initial state, no data loaded yet
  initial,

  /// Loading first page
  loading,

  /// Data loaded successfully
  loaded,

  /// Loading more items (pagination)
  loadingMore,

  /// Error occurred
  error,

  /// No products found (empty state)
  empty,

  /// Refreshing data
  refreshing;

  bool get isLoading => this == ProductListState.loading;
  bool get isLoadingMore => this == ProductListState.loadingMore;
  bool get isRefreshing => this == ProductListState.refreshing;
  bool get isError => this == ProductListState.error;
  bool get isEmpty => this == ProductListState.empty;
  bool get isLoaded => this == ProductListState.loaded;
  bool get isInitial => this == ProductListState.initial;

  /// Check if any loading is in progress
  bool get isAnyLoading =>
      isLoading || isLoadingMore || isRefreshing;
}
