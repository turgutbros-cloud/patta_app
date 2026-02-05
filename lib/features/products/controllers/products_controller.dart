import 'package:get/get.dart';
import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';
import '../models/product_model.dart';
import '../models/product_query.dart';

class ProductsController extends GetxController {
  final RxBool isLoading = false.obs;
  final RxList<ProductModel> products = <ProductModel>[].obs;

  ProductQuery query;

  ProductsController({ProductQuery? initialQuery})
      : query = initialQuery ?? const ProductQuery();

  Future<void> fetchProducts({bool reset = false}) async {
    try {
      isLoading.value = true;

      if (reset) products.clear();

      final response = await ApiClient.dio.get(
        ApiEndpoints.getProducts,
        queryParameters: query.toQuery(),
      );

      if (response.statusCode == 200 && response.data != null) {
        final raw = response.data;

        if (raw is Map<String, dynamic> && raw['products'] is List) {
          final List list = raw['products'];

          products.addAll(
            list.map((e) => ProductModel.fromJson(e)).toList(),
          );
        }

        print('✅ PRODUCTS LOADED: ${products.length}');
      }
    } catch (e, s) {
      print('❌ PRODUCT ERROR: $e');
      print(s);
    } finally {
      isLoading.value = false;
    }
  }

  // 🔁 QUERY UPDATE
  void updateQuery(ProductQuery newQuery) {
    query = newQuery;
    fetchProducts(reset: true);
  }
}
