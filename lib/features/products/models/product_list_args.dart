/// Arguments passed when navigating to ProductListScreen
/// from menu, search, or other pages
class ProductListArgs {
  final String? categoryId;
  final String? brandId;
  final String? collectionId;
  final String? search;
  final String? title;

  const ProductListArgs({
    this.categoryId,
    this.brandId,
    this.collectionId,
    this.search,
    this.title,
  });

  /// Check if any filter is applied
  bool get hasFilters =>
      categoryId != null ||
      brandId != null ||
      collectionId != null ||
      search != null;

  /// Copy with method for immutability
  ProductListArgs copyWith({
    String? categoryId,
    String? brandId,
    String? collectionId,
    String? search,
    String? title,
  }) {
    return ProductListArgs(
      categoryId: categoryId ?? this.categoryId,
      brandId: brandId ?? this.brandId,
      collectionId: collectionId ?? this.collectionId,
      search: search ?? this.search,
      title: title ?? this.title,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'category_id': categoryId,
      'brand_id': brandId,
      'collection_id': collectionId,
      'search': search,
      'title': title,
    };
  }

  factory ProductListArgs.fromJson(Map<String, dynamic> json) {
    return ProductListArgs(
      categoryId: json['category_id'],
      brandId: json['brand_id'],
      collectionId: json['collection_id'],
      search: json['search'],
      title: json['title'],
    );
  }
}
