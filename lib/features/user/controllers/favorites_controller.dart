import 'package:get/get.dart';
import 'package:patta_shop/features/products/models/product_model.dart';
import 'package:patta_shop/core/api/api_client.dart';
import 'package:patta_shop/core/api/api_endpoints.dart';

class FavoritesController extends GetxController {
  final RxList<ProductModel> favorites = <ProductModel>[].obs;
  final RxBool isLoading = false.obs; // ✅ loading flag
  final String userId;

  FavoritesController({required this.userId});

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  /// Favorileri API'dan çek
  void loadFavorites() async {
    try {
      isLoading.value = true;
      final response = await ApiClient.dio.get(ApiEndpoints.getFavorites(userId));
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data; // örn: [10, 12, 15]
        final List<ProductModel> temp = [];
        for (var id in data) {
          final res = await ApiClient.dio.get(ApiEndpoints.getProductById(id.toString()));
          if (res.statusCode == 200) {
            temp.add(ProductModel.fromJson(res.data));
          }
        }
        favorites.value = temp;
      } else {
        print("Favoriler yüklenemedi: ${response.statusCode}");
      }
    } catch (e) {
      print("Favoriler yüklenirken hata: $e");
    } finally {
      isLoading.value = false;
    }
  }

  bool isFavorite(String productId) {
    return favorites.any((p) => p.id == productId);
  }

  void toggleFavorite(String productId) async {
    final exists = isFavorite(productId);
    try {
      if (exists) {
        final response = await ApiClient.dio.delete(ApiEndpoints.removeFavorite(userId, productId));
        if (response.statusCode == 200 || response.statusCode == 204) {
          favorites.removeWhere((p) => p.id == productId);
        }
      } else {
        final res = await ApiClient.dio.get(ApiEndpoints.getProductById(productId));
        if (res.statusCode == 200) {
          final product = ProductModel.fromJson(res.data);
          await ApiClient.dio.post(ApiEndpoints.addFavorite(userId, productId));
          favorites.add(product);
        }
      }
    } catch (e) {
      print("Favori toggle hatası: $e");
    }
  }
}
