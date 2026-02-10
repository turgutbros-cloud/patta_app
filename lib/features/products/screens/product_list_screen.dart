import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../categories/controllers/category_controller.dart';
import '../controllers/product_list_controller.dart';
import '../models/product_list_args.dart';
import '../widgets/product_list_header.dart';
import '../widgets/product_filter_bar.dart';
import '../widgets/product_grid.dart';
import 'package:patta_shop/features/user/controllers/favorites_controller.dart';
import 'package:patta_shop/features/user/controllers/user_controller.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as ProductListArgs? ?? const ProductListArgs();

    final productController = Get.put(ProductListController());
    final categoryController = Get.put(CategoryController(), permanent: true);
    final userController = Get.find<UserController>();

    productController.init(args);

    // ✅ FAVORITES CONTROLLER (USER GELİNCE BAŞLAT)
    userController.user.listen((u) {
      if (u != null && !Get.isRegistered<FavoritesController>()) {
        Get.put(FavoritesController(userId: u.id));
      }
    });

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

