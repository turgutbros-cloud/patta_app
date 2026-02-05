class ProductQuery {
  final int page;
  final int limit;
  final String? search;
  final List<int>? categories;
  final List<int>? colors;
  final double? minPrice;
  final double? maxPrice;
  final String? sortBy;
  final String? sortOrder;

  const ProductQuery({
    this.page = 1,
    this.limit = 10,
    this.search,
    this.categories,
    this.colors,
    this.minPrice,
    this.maxPrice,
    this.sortBy,
    this.sortOrder,
  });

  Map<String, dynamic> toQuery() {
    final Map<String, dynamic> query = {
      'page': page,
      'limit': limit,
    };

    if (search != null) query['search'] = search;
    if (categories?.isNotEmpty == true) query['categories'] = categories;
    if (colors?.isNotEmpty == true) query['colors'] = colors;
    if (minPrice != null) query['minPrice'] = minPrice;
    if (maxPrice != null) query['maxPrice'] = maxPrice;
    if (sortBy != null) query['sortBy'] = sortBy;
    if (sortOrder != null) query['sortOrder'] = sortOrder;

    return query;
  }
}
