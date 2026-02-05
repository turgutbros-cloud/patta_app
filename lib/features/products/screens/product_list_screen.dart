import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../categories/controllers/category_controller.dart';
import '../controllers/product_list_controller.dart';
import '../models/product_list_args.dart';
import '../widgets/product_list_header.dart';
import '../widgets/product_filter_bar.dart';
import '../widgets/product_grid.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as ProductListArgs? ?? const ProductListArgs();

    // 👇 CONTROLLER'LAR TEK YERDE
    final productController = Get.put(ProductListController());
    Get.put(CategoryController(), permanent: true);

    productController.init(args);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: ProductListHeader()),
            SliverToBoxAdapter(child: ProductFilterBar()),
            SliverFillRemaining(child: ProductGrid()),
          ],
        ),
      ),
    );
  }
}
