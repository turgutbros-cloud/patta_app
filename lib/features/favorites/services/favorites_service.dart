import 'package:dio/dio.dart';
import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';

class FavoritesService {
  final Dio _dio = ApiClient.dio; // ✅ DOĞRU

  Future<List<String>> getFavorites(String userId) async {
    final response = await _dio.get(
      ApiEndpoints.getFavorites(userId),
    );

    return List<String>.from(response.data);
  }

  Future<void> addFavorite(String userId, String productId) async {
    await _dio.post(
      ApiEndpoints.addFavorite(userId, productId),
    );
  }

  Future<void> removeFavorite(String userId, String productId) async {
    await _dio.delete(
      ApiEndpoints.removeFavorite(userId, productId),
    );
  }
}
