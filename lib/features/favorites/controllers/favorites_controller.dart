import 'package:get/get.dart';
import '../services/favorites_service.dart';

class FavoritesController extends GetxController {
  final FavoritesService _service = FavoritesService();

  final RxSet<String> favoriteIds = <String>{}.obs;

  late String userId;

  void init(String uid) {
    userId = uid;
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    final ids = await _service.getFavorites(userId);
    favoriteIds
      ..clear()
      ..addAll(ids);
  }

  bool isFavorite(String productId) {
    return favoriteIds.contains(productId);
  }

  Future<void> toggleFavorite(String productId) async {
    if (isFavorite(productId)) {
      await _service.removeFavorite(userId, productId);
      favoriteIds.remove(productId);
    } else {
      await _service.addFavorite(userId, productId);
      favoriteIds.add(productId);
    }
  }
}
