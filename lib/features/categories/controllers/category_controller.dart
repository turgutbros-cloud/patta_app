import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:dio/dio.dart' as dio;

import 'package:patta_shop/core/api/api_client.dart';
import 'package:patta_shop/core/api/api_endpoints.dart';
import 'package:patta_shop/features/categories/models/category_model.dart';

class CategoryController extends GetxController {
  static CategoryController get to => Get.find();

  final _categories = <CategoryModel>[].obs;
  final _selectedCategories = <CategoryModel>[].obs;
  final _expandedCategories = <String>[].obs;
  final _isLoading = false.obs;

  final GetStorage _storage = GetStorage();

  /// GETTERS
  List<CategoryModel> get categories => _categories;
  List<CategoryModel> get selectedCategories => _selectedCategories;
  bool get isLoading => _isLoading.value;

  /// 🔥 CONTROLLER INIT (API ÇAĞRISI BURADA)
  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  /// Ana kategoriler
  List<CategoryModel> get mainCategories =>
      _categories.where((c) => c.parentId == null).toList();

  /// ID ile kategori bul (recursive)
  CategoryModel? findById(String id) {
    for (final category in _categories) {
      if (category.id == id) return category;
      final found = _findInChildren(category.children, id);
      if (found != null) return found;
    }
    return null;
  }

  CategoryModel? _findInChildren(List<CategoryModel> list, String id) {
    for (final item in list) {
      if (item.id == id) return item;
      final found = _findInChildren(item.children, id);
      if (found != null) return found;
    }
    return null;
  }

  /// Kategori seç / kaldır
  void selectCategory(CategoryModel category) {
    _selectedCategories.contains(category)
        ? _selectedCategories.remove(category)
        : _selectedCategories.add(category);
    update();
  }

  void clearSelectedCategories() {
    _selectedCategories.clear();
    update();
  }

  void toggleExpand(String id) {
    _expandedCategories.contains(id)
        ? _expandedCategories.remove(id)
        : _expandedCategories.add(id);
    update();
  }

  bool isExpanded(String id) => _expandedCategories.contains(id);

  /// 🔥 KATEGORİLERİ API'DEN ÇEK
  Future<void> fetchCategories({bool forceRefresh = false}) async {
    if (_categories.isNotEmpty && !forceRefresh) return;

    try {
      _isLoading.value = true;

      final dio.Response response = await ApiClient.dio.get(
        ApiEndpoints.productCategories,
      );

      print('🟡 CATEGORY STATUS: ${response.statusCode}');
      print('🟡 CATEGORY RAW DATA: ${response.data}');
      print('🟡 CATEGORY DATA TYPE: ${response.data.runtimeType}');

      if (response.statusCode == 200 &&
          response.data is Map<String, dynamic> &&
          response.data['data'] is List) {

        final List list = response.data['data'];

        _categories.assignAll(
          list.map((e) => CategoryModel.fromJson(e)).toList(),
        );

        await _storage.write('categories_cache', list);

        print('✅ CATEGORIES LOADED: ${_categories.length}');
      }
    } catch (e) {
      print('🔴 CATEGORY ERROR: $e');

      /// CACHE FALLBACK
      final cached = _storage.read('categories_cache');
      if (cached != null && cached is List) {
        _categories.assignAll(
          cached.map((e) => CategoryModel.fromJson(e)).toList(),
        );
      }
    } finally {
      _isLoading.value = false;
      update();
    }
  }


  /// Arama
  List<CategoryModel> searchCategories(String query) {
    if (query.isEmpty) return [];

    final result = <CategoryModel>[];

    void search(List<CategoryModel> list) {
      for (final item in list) {
        if (item.name.toLowerCase().contains(query.toLowerCase())) {
          result.add(item);
        }
        search(item.children);
      }
    }

    search(_categories);
    return result;
  }

  /// 🔑 Filtre için
  List<String> get selectedCategoryIds =>
      _selectedCategories.map((e) => e.id).toList();
}
