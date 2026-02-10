import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_detail_controller.dart';
import '../../../shared/widgets/buttons/favorite_button.dart';
import '../../user/controllers/user_controller.dart';
import '../widgets/product_images_slider.dart';
import '../widgets/product_info_section.dart';
import '../widgets/variant_selector.dart';
import '../widgets/favorite_quickadd_section.dart';

class ProductDetailScreen extends StatelessWidget {
  final String? productId;
  final String? slug;

  const ProductDetailScreen({super.key, this.productId, this.slug});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(
      ProductDetailController(productId: productId, slug: slug),
      tag: productId ?? slug,
    );

    final userController = Get.find<UserController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Product Detail')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final product = controller.product.value;
        if (product == null) {
          return const Center(child: Text('Ürün bulunamadı'));
        }

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProductImagesSlider(
                product: product,
                selectedOption: product.selectedVariant,
              ),

              ProductInfoSection(product: product),

              // Varyant seçici - GetX ile state yönetimi
              VariantSelector(
                product: product,
                selectedVariant: controller.selectedVariant.value, // ✅ GetX ile
                onVariantSelected: (variant) {
                  controller.selectedVariant.value = variant; // ✅ GetX ile
                },
              ),

              const SizedBox(height: 16), // Boşluk ekledim

              FavoriteQuickAddSection(
                product: product,
                userController: userController,
              ),
            ],
          ),
        );
      }),
    );
  }
}