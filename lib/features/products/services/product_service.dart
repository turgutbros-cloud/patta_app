import 'package:dio/dio.dart';
import '../models/product_model.dart';
import '../../../core/api/api_endpoints.dart';
import '../../../core/models/api_error.dart';
import '../models/product_filter_model.dart';


class ProductService {
  final Dio _dio;

  ProductService({Dio? dio}) : _dio = dio ?? Dio();

  Future<List<ProductModel>> getProducts({
    required int page,
    int limit = 20,
    ProductFilter? filter,
  }) async {
    try {
      final Map<String, dynamic> query = {
        'page': page,
        'limit': limit,
      };

      if (filter != null) {
        // 1. Search
        if (filter.search != null && filter.search!.isNotEmpty) {
          query['search'] = filter.search;
        }

        // 2. Price Range
        if (filter.minPrice != null) {
          query['minPrice'] = filter.minPrice;
        }
        if (filter.maxPrice != null) {
          query['maxPrice'] = filter.maxPrice;
        }

        // 3. Categories - ARRAY olarak gönderilmeli
        if (filter.categoryId != null) {
          // Eğer API categories array bekliyorsa:
          query['categories'] = [int.parse(filter.categoryId!)];
          // Veya tek bir ID göndermek için:
          // query['category'] = filter.categoryId;
        }

        // 4. Brand - EKSİK OLAN
        if (filter.brandId != null) {
          // API brandId mi yoksa brands array mi bekliyor?
          // Eğer array bekliyorsa:
          query['brands'] = [int.parse(filter.brandId!)];
          // Tek ID için:
          // query['brand'] = filter.brandId;
        }

        // 5. Collection - EKSİK OLAN
        if (filter.collectionId != null) {
          query['collection'] = filter.collectionId;
        }

        // 6. In Stock - EKSİK OLAN
        if (filter.inStock != null) {
          query['inStock'] = filter.inStock;
        }

        // 7. Sort
        if (filter.sort != null) {
          switch (filter.sort) {
            case 'price_asc':
              query['sortBy'] = 'price';
              query['sortOrder'] = 'ASC';
              break;
            case 'price_desc':
              query['sortBy'] = 'price';
              query['sortOrder'] = 'DESC';
              break;
            case 'newest':
              query['sortBy'] = 'createdAt';
              query['sortOrder'] = 'DESC';
              break;
            case 'oldest':
              query['sortBy'] = 'createdAt';
              query['sortOrder'] = 'ASC';
              break;
            case 'name_asc':
              query['sortBy'] = 'name';
              query['sortOrder'] = 'ASC';
              break;
            case 'name_desc':
              query['sortBy'] = 'name';
              query['sortOrder'] = 'DESC';
              break;
          }
        }

        // 8. Colors, size, number, type filtreleri - EKSİK OLAN
        // Bunlar için ProductFilter modeline yeni alanlar eklemelisiniz
        // Örnek: filter.colors, filter.sizes, filter.numbers, filter.type
      }

      print('🚀 QUERY SENT TO API: $query');

      final response = await _dio.get(
        ApiEndpoints.getProducts,
        queryParameters: query,
      );

      if (response.statusCode == 200) {
        final List list = response.data['products'] ?? [];
        return list.map((e) => ProductModel.fromJson(e)).toList();
      } else {
        throw ApiError(
          message: 'Ürünler yüklenemedi',
          code: response.statusCode,
        );
      }
    } catch (e) {
      throw ApiError.fromException(e);
    }
  }
}
