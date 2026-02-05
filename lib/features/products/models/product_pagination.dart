/// Pagination model for product list
class ProductPagination {
  final int currentPage;
  final int totalPages;
  final int totalItems;
  final int perPage;

  const ProductPagination({
    required this.currentPage,
    required this.totalPages,
    required this.totalItems,
    this.perPage = 20,
  });

  /// Check if there are more pages to load
  bool get hasNextPage => currentPage < totalPages;

  /// Check if this is the first page
  bool get isFirstPage => currentPage == 1;

  /// Check if this is the last page
  bool get isLastPage => currentPage >= totalPages;

  /// Get next page number
  int get nextPage => hasNextPage ? currentPage + 1 : currentPage;

  /// Get previous page number
  int get previousPage => currentPage > 1 ? currentPage - 1 : 1;

  /// Calculate offset for API
  int get offset => (currentPage - 1) * perPage;

  factory ProductPagination.fromJson(Map<String, dynamic> json) {
    return ProductPagination(
      currentPage: json['current_page'] ?? json['page'] ?? 1,
      totalPages: json['total_pages'] ?? json['last_page'] ?? 1,
      totalItems: json['total'] ?? json['total_items'] ?? 0,
      perPage: json['per_page'] ?? json['limit'] ?? 20,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'current_page': currentPage,
      'total_pages': totalPages,
      'total_items': totalItems,
      'per_page': perPage,
    };
  }

  ProductPagination copyWith({
    int? currentPage,
    int? totalPages,
    int? totalItems,
    int? perPage,
  }) {
    return ProductPagination(
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      totalItems: totalItems ?? this.totalItems,
      perPage: perPage ?? this.perPage,
    );
  }

  /// Create initial pagination
  factory ProductPagination.initial({int perPage = 20}) {
    return ProductPagination(
      currentPage: 1,
      totalPages: 1,
      totalItems: 0,
      perPage: perPage,
    );
  }
}
