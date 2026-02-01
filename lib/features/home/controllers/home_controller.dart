import 'package:get/get.dart';
import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';
import '../models/slider_model.dart';
import '../../products/models/product_model.dart';

class HomeController extends GetxController {
  // Observables
  final RxBool isLoading = true.obs;
  final RxBool isSlidersLoading = true.obs;
  final RxList<SliderModel> sliders = <SliderModel>[].obs;
  final RxList<ProductModel> featuredProducts = <ProductModel>[].obs;
  final RxList<ProductModel> newArrivals = <ProductModel>[].obs;
  
  @override
  void onInit() {
    super.onInit();
    fetchHomeData();
  }

  /// Fetch all home screen data
  Future<void> fetchHomeData() async {
    isLoading.value = true;
    
    await Future.wait([
      fetchSliders(),
      fetchFeaturedProducts(),
    ]);
    
    isLoading.value = false;
  }

  /// Fetch sliders/banners
  Future<void> fetchSliders() async {
    try {
      isSlidersLoading.value = true;
      
      final response = await ApiClient.dio.get(ApiEndpoints.getSliders);
      
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data as List<dynamic>;
        sliders.value = data.map((json) => SliderModel.fromJson(json)).toList();
        
        // Sort by order
        sliders.sort((a, b) => a.order.compareTo(b.order));
        
        print('✅ Loaded ${sliders.length} sliders');
      }
    } catch (e) {
      print('❌ Error fetching sliders: $e');
      _showError('Failed to load banners');
    } finally {
      isSlidersLoading.value = false;
    }
  }

  /// Fetch featured products
  Future<void> fetchFeaturedProducts() async {
    try {
      final response = await ApiClient.dio.get(
        ApiEndpoints.getProducts,
        queryParameters: {
          'limit': 10,
          'isActive': true,
        },
      );
      
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data as List<dynamic>;
        featuredProducts.value = data.map((json) => ProductModel.fromJson(json)).toList();
        
        print('✅ Loaded ${featuredProducts.length} featured products');
      }
    } catch (e) {
      print('❌ Error fetching products: $e');
      _showError('Failed to load products');
    }
  }

  /// Pull to refresh
  Future<void> onRefresh() async {
    await fetchHomeData();
  }

  /// Show error message
  void _showError(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 3),
    );
  }
}
