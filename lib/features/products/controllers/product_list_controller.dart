import 'dart:async';
import 'package:get/get.dart';
import '../models/product_model.dart';
import '../models/product_filter_model.dart';
import '../models/product_list_args.dart';
import '../models/product_list_state.dart';
import '../models/product_pagination.dart';
import '../services/product_service.dart';
import '../../../core/models/api_error.dart';

class ProductListController extends GetxController {
  final ProductService _service = ProductService();

  // Observable state
  final state = ProductListState.initial.obs;
  final products = <ProductModel>[].obs;
  final error = Rxn<ApiError>();

  // Pagination
  final pagination = Rxn<ProductPagination>();

  // Filter
  late Rx<ProductFilter> filter;
  ProductFilter? _initialFilter;

  // Search debounce
  Timer? _debounce;

  // Cache for performance
  static final Map<String, List<ProductModel>> _cache = {};

  // Page title
  final pageTitle = 'Ürünler'.obs;

  @override
  void onClose() {
    _debounce?.cancel();
    super.onClose();
  }

  /// Initialize controller with arguments
  void init(ProductListArgs args) {
    // 🔒 her zaman önce
    filter = ProductFilter().obs;

    filter.value = ProductFilter(
      categoryId: args.categoryId,
      brandId: args.brandId,
      collectionId: args.collectionId,
      search: args.search,
    );

    if (args.title != null) {
      pageTitle.value = args.title!;
    }

    _initialFilter = ProductFilter.from(filter.value);
    loadProducts(reset: true);
  }



  /// Load products from API
  Future<void> loadProducts({bool reset = false}) async {
    try {
      if (reset) {
        state.value = ProductListState.loading;
        products.clear();
        pagination.value = null;
        error.value = null;
      } else {
        if (pagination.value?.hasNextPage != true) return;
        state.value = ProductListState.loadingMore;
      }

      final cacheKey = _getCacheKey();
      final currentPage = reset ? 1 : (pagination.value?.nextPage ?? 1);

      if (_cache.containsKey(cacheKey) && reset) {
        products.value = _cache[cacheKey]!;
        state.value = products.isEmpty
            ? ProductListState.empty
            : ProductListState.loaded;
        return;
      }

      // API call
      final newProducts = await _service.getProducts(
        page: currentPage,
        limit: 20,
        filter: filter.value,
      );



      final newPagination = ProductPagination(
        currentPage: currentPage,
        totalPages: newProducts.length < 20 ? currentPage : currentPage + 1,
        totalItems: (pagination.value?.totalItems ?? 0) + newProducts.length,
        perPage: 20,
      );

      if (reset) {
        products.value = newProducts;
        _cache[cacheKey] = newProducts;
      } else {
        products.addAll(newProducts);
      }

      pagination.value = newPagination;
      state.value = products.isEmpty ? ProductListState.empty : ProductListState.loaded;
      error.value = null;
    } catch (e) {
      error.value = ApiError.fromException(e);
      state.value = ProductListState.error;
    }
  }

  /// Load more products (pagination)
  Future<void> loadMore() async {
    if (state.value == ProductListState.loadingMore) return;
    if (pagination.value?.hasNextPage != true) return;

    await loadProducts(reset: false);
  }

  /// Refresh products
  Future<void> refresh() async {
    state.value = ProductListState.refreshing;
    _clearCache();
    await loadProducts(reset: true);
  }

  void _applyMenuFilter({
    required String? type,
    required String? linkedId,
    String? title,
  }) {
    if (type == null || linkedId == null) return;

    if (title != null) {
      pageTitle.value = title;
    }

    switch (type) {
      case 'category':
        filter = ProductFilter(
          categoryId: linkedId,
        ).obs;
        break;

      case 'brand':
        filter = ProductFilter(
          brandId: linkedId,
        ).obs;
        break;

      case 'collection':
        filter = ProductFilter(
          collectionId: linkedId,
        ).obs;
        break;
    }

    _initialFilter = ProductFilter.from(filter.value);
  }


  /// Apply filter
  void applyFilter(ProductFilter newFilter) {
    filter.value = newFilter;
    _clearCache();
    loadProducts(reset: true);
  }

  /// Apply sort
  void applySort(ProductSortOption sortOption) {
    filter.update((val) {
      val?.sort = sortOption.value;
    });
    _clearCache();
    loadProducts(reset: true);
  }

  /// Search products with debounce
  void onSearchChanged(String query) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      filter.update((val) {
        val?.search = query.isEmpty ? null : query;
      });
      pageTitle.value = query.isEmpty ? 'Ürünler' : 'Arama: $query';
      _clearCache();
      loadProducts(reset: true);
    });
  }

  /// Reset filters to initial state
  void resetFilters() {
    if (_initialFilter != null) {
      filter.value = ProductFilter.from(_initialFilter!);
      _clearCache();
      loadProducts(reset: true);
    }
  }

  /// Clear all filters
  void clearAllFilters() {
    filter.update((val) => val?.reset());
    _clearCache();
    loadProducts(reset: true);
  }

  /// Toggle in-stock filter
  void toggleInStockFilter() {
    filter.update((val) {
      val?.inStock = val?.inStock == true ? null : true;
    });
    _clearCache();
    loadProducts(reset: true);
  }

  /// Set price range
  void setPriceRange(double? min, double? max) {
    filter.update((val) {
      val?.minPrice = min;
      val?.maxPrice = max;
    });
    _clearCache();
    loadProducts(reset: true);
  }

  /// Navigate to product detail
  void goToProductDetail(ProductModel product) {
    print('Navigate to product: ${product.id}');
  }

  /// Get cache key for current filter
  String _getCacheKey() {
    final f = filter.value;
    return '${f.categoryId ?? ""}_${f.brandId ?? ""}_${f.collectionId ?? ""}_${f.search ?? ""}_${f.sort ?? ""}';
  }

  /// Clear cache
  void _clearCache() {
    _cache.clear();
  }

  // Getters for UI
  bool get hasProducts => products.isNotEmpty;
  bool get isLoading => state.value.isLoading;
  bool get isLoadingMore => state.value.isLoadingMore;
  bool get isRefreshing => state.value.isRefreshing;
  bool get isError => state.value.isError;
  bool get isEmpty => state.value.isEmpty;
  bool get hasError => error.value != null;
  bool get hasMorePages => pagination.value?.hasNextPage ?? false;
  bool get hasActiveFilters => filter.value.hasActiveFilters;
  int get activeFilterCount => filter.value.activeFilterCount;




}


