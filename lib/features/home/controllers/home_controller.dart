import 'package:get/get.dart';
import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';
import '../models/slider_model.dart';
import '../../products/controllers/products_controller.dart';
import '../../products/models/product_query.dart';

class HomeController extends GetxController {
  // ==================== STATE ====================
  final RxBool isLoading = true.obs;
  final RxBool isSlidersLoading = false.obs;

  final RxList<SliderModel> sliders = <SliderModel>[].obs;

  /// 🔥 HOME FEATURED PRODUCTS
  late final ProductsController featuredProductsController;

  // ==================== LIFECYCLE ====================
  @override
  void onInit() {
    super.onInit();

    /// 🔹 Home için özel ProductsController
    featuredProductsController = Get.put(
      ProductsController(
        initialQuery: const ProductQuery(
          page: 1,
          limit: 8,
          sortBy: 'createdAt',
          sortOrder: 'DESC',
        ),
      ),
      tag: 'home-featured',
    );

    fetchHomeData();
  }

  // ==================== HOME DATA ====================
  Future<void> fetchHomeData() async {
    try {
      isLoading.value = true;

      await Future.wait([
        fetchSliders(),
        featuredProductsController.fetchProducts(reset: true),
      ]);
    } finally {
      isLoading.value = false;
    }
  }

  // ==================== SLIDERS ====================
  Future<void> fetchSliders() async {
    try {
      isSlidersLoading.value = true;
      sliders.clear();

      /// 🔴 SABİT HOME SLIDER ID
      const String homeSliderId = 'b2878975-d347-4817-a3f7-1dd635ebe626';

      final response = await ApiClient.dio.get(
        ApiEndpoints.getSliderById(homeSliderId),
      );

      if (response.statusCode == 200 && response.data != null) {
        final data = response.data as Map<String, dynamic>;
        final List slides = data['slides'] ?? [];

        sliders.assignAll(
          slides.map(
                (slide) => SliderModel(
              id: data['id']?.toString() ?? '',
              title: data['title'] ?? '',
              subtitle: slide['text'],
              imageUrl: slide['image'] ?? '',
              link: slide['link'],
              isActive: data['isActive'] ?? true,
              createdAt: DateTime.now(),
            ),
          ),
        );

        print('✅ SLIDERS LOADED: ${sliders.length}');
      }
    } catch (e, s) {
      print('❌ SLIDER ERROR: $e');
      print(s);
      _showError('Bannerlar yüklenemedi');
    } finally {
      isSlidersLoading.value = false;
    }
  }

  // ==================== REFRESH ====================
  Future<void> onRefresh() async {
    await fetchHomeData();
  }

  // ==================== UI ERROR ====================
  void _showError(String message) {
    Get.snackbar(
      'Hata',
      message,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 3),
    );
  }
}
