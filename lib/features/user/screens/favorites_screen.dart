import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patta_shop/features/user/controllers/favorites_controller.dart';
import 'package:patta_shop/features/products/widgets/product_card.dart';
import 'package:patta_shop/features/products/models/product_model.dart';

class FavoritesScreen extends StatelessWidget {
  final String userId;

  FavoritesScreen({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FavoritesController(userId: userId));

    return Scaffold(
      appBar: AppBar(title: const Text("Favorilerim")),
      body: Obx(() {
        if (controller.favorites.isEmpty) {
          return const Center(child: Text("Favori ürün bulunamadı"));
        }

        return ListView.builder(
          itemCount: controller.favorites.length,
          itemBuilder: (context, index) {
            final product = controller.favorites[index];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
              child: ProductCard(product: product), // 👈 Burada ProductCard kullanıyoruz
            );
          },
        );
      }),
    );
  }
}
