import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';

import '../../products/controllers/product_list_controller.dart';
import '../../products/models/product_list_args.dart';
import '../../products/widgets/product_list_header.dart';
import '../../products/widgets/product_filter_bar.dart';
import '../../products/widgets/product_grid.dart';

class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get arguments
    final args = Get.arguments as ProductListArgs? ?? const ProductListArgs();

    // Controller
    final controller = Get.put(ProductListController());
    controller.init(args);

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Header
            const SliverToBoxAdapter(child: ProductListHeader()),

            // Filter bar
            const SliverToBoxAdapter(child: ProductFilterBar()),

            // Product grid
            SliverFillRemaining(
              child: ProductGrid(),
            ),
          ],
        ),
      ),
    );
  }
}
