/// Filter model for product list
/// Contains all possible filter options
class ProductFilter {
  String? categoryId;
  String? brandId;
  String? collectionId;
  String? search;
  String? sort;
  double? minPrice;
  double? maxPrice;
  bool? inStock;

  ProductFilter({
    this.categoryId,
    this.brandId,
    this.collectionId,
    this.search,
    this.sort,
    this.minPrice,
    this.maxPrice,
    this.inStock,
  });

  /// Check if any filter is active
  bool get hasActiveFilters =>
      categoryId != null ||
      brandId != null ||
      collectionId != null ||
      search != null ||
      sort != null ||
      minPrice != null ||
      maxPrice != null ||
      inStock != null;

  /// Count active filters
  int get activeFilterCount {
    int count = 0;
    if (categoryId != null) count++;
    if (brandId != null) count++;
    if (collectionId != null) count++;
    if (search != null) count++;
    if (minPrice != null || maxPrice != null) count++;
    if (inStock != null) count++;
    return count;
  }

  /// Create a deep copy
  ProductFilter.from(ProductFilter other)
      : categoryId = other.categoryId,
        brandId = other.brandId,
        collectionId = other.collectionId,
        search = other.search,
        sort = other.sort,
        minPrice = other.minPrice,
        maxPrice = other.maxPrice,
        inStock = other.inStock;

  /// Copy with method
  ProductFilter copyWith({
    String? categoryId,
    String? brandId,
    String? collectionId,
    String? search,
    String? sort,
    double? minPrice,
    double? maxPrice,
    bool? inStock,
  }) {
    return ProductFilter(
      categoryId: categoryId ?? this.categoryId,
      brandId: brandId ?? this.brandId,
      collectionId: collectionId ?? this.collectionId,
      search: search ?? this.search,
      sort: sort ?? this.sort,
      minPrice: minPrice ?? this.minPrice,
      maxPrice: maxPrice ?? this.maxPrice,
      inStock: inStock ?? this.inStock,
    );
  }

  /// Reset all filters
  void reset() {
    categoryId = null;
    brandId = null;
    collectionId = null;
    search = null;
    sort = null;
    minPrice = null;
    maxPrice = null;
    inStock = null;
  }

  /// Convert to query parameters for API
  Map<String, dynamic> toQueryParams({int page = 1, int perPage = 20}) {
    final params = <String, dynamic>{
      'page': page,
      'per_page': perPage,
    };

    if (categoryId != null) params['category_id'] = categoryId;
    if (brandId != null) params['brand_id'] = brandId;
    if (collectionId != null) params['collection_id'] = collectionId;
    if (search != null && search!.isNotEmpty) params['search'] = search;
    if (sort != null) params['sort'] = sort;
    if (minPrice != null) params['min_price'] = minPrice;
    if (maxPrice != null) params['max_price'] = maxPrice;
    if (inStock != null) params['in_stock'] = inStock;

    return params;
  }

  Map<String, dynamic> toJson() {
    return {
      'category_id': categoryId,
      'brand_id': brandId,
      'collection_id': collectionId,
      'search': search,
      'sort': sort,
      'min_price': minPrice,
      'max_price': maxPrice,
      'in_stock': inStock,
    };
  }

  factory ProductFilter.fromJson(Map<String, dynamic> json) {
    return ProductFilter(
      categoryId: json['category_id'],
      brandId: json['brand_id'],
      collectionId: json['collection_id'],
      search: json['search'],
      sort: json['sort'],
      minPrice: json['min_price']?.toDouble(),
      maxPrice: json['max_price']?.toDouble(),
      inStock: json['in_stock'],
    );
  }
}

/// Sort options enum
enum ProductSortOption {
  newest('newest', 'En Yeni'),
  oldest('oldest', 'En Eski'),
  priceLowToHigh('price_asc', 'Fiyat: Düşükten Yükseğe'),
  priceHighToLow('price_desc', 'Fiyat: Yüksekten Düşüğe'),
  nameAZ('name_asc', 'İsim: A-Z'),
  nameZA('name_desc', 'İsim: Z-A'),
  popular('popular', 'En Popüler');

  final String value;
  final String label;

  const ProductSortOption(this.value, this.label);

  static ProductSortOption fromValue(String? value) {
    return ProductSortOption.values.firstWhere(
      (option) => option.value == value,
      orElse: () => ProductSortOption.newest,
    );
  }
}
