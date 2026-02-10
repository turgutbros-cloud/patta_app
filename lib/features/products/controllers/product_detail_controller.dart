import 'package:get/get.dart';
import 'package:patta_shop/core/api/api_client.dart';
import 'package:patta_shop/core/api/api_endpoints.dart';
import '../models/product_model.dart';
import '../models/variant_model.dart';



class ProductDetailController extends GetxController {
  final String? productId;
  final String? slug;
  final _client = GetConnect();

  var isLoading = true.obs;
  var product = Rxn<ProductModel>();
  var selectedVariant = Rxn<VariantModel>(); // ✅ Yeni eklendi

  ProductDetailController({this.productId, this.slug});

  @override
  void onInit() {
    fetchProduct();
    super.onInit();
  }

  Future<void> fetchProduct() async {
    try {
      isLoading(true);

      String url;
      if (productId != null) {
        url = ApiEndpoints.getProductById(productId!);
      } else if (slug != null) {
        url = ApiEndpoints.getProductBySlug(slug!);
      } else {
        Get.snackbar('Hata', 'Ürün ID veya Slug gerekli');
        return;
      }

      final response = await _client.get(url);

      if (response.statusCode == 200 && response.body != null) {
        ProductModel productModel = ProductModel.fromJson(response.body);

        // Varyantları çek
        final variantResponse = await _client.get(
          ApiEndpoints.getProductVariants(productModel.id.toString()),
        );

        List<VariantModel> variants = [];
        if (variantResponse.statusCode == 200 && variantResponse.body != null) {
          variants = (variantResponse.body as List)
              .map((v) => VariantModel.fromJson(v))
              .toList();
        }

        // Varyantları ekle
        productModel = productModel.copyWith(variants: variants);
        product.value = productModel;

        // ✅ İlk varyantı seç
        if (variants.isNotEmpty) {
          selectedVariant.value = variants.first;
          print('🎯 İlk varyant seçildi: ${selectedVariant.value?.id}');
        }
      } else {
        Get.snackbar('Hata', 'Ürün bulunamadı');
      }
    } catch (e) {
      Get.snackbar('Hata', 'Ürün yüklenemedi');
      print('❌ fetchProduct error: $e');
    } finally {
      isLoading(false);
    }
  }
}