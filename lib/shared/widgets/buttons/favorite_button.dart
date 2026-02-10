import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patta_shop/features/user/controllers/favorites_controller.dart';
import 'package:patta_shop/features/user/controllers/user_controller.dart';


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patta_shop/features/user/controllers/favorites_controller.dart';
import 'package:patta_shop/features/user/controllers/user_controller.dart';

class FavoriteButton extends StatelessWidget {
  final String productId;
  final double size;

  const FavoriteButton({
    super.key,
    required this.productId,
    this.size = 22,
  });

  @override
  Widget build(BuildContext context) {
    final userController = Get.find<UserController>();

    // Kullanıcı yoksa login
    if (!userController.hasUser) {
      return IconButton(
        icon: Icon(Icons.favorite_border, color: Colors.grey, size: size),
        onPressed: () => Get.toNamed('/login'),
      );
    }

    // Controller yoksa oluştur
    final favoritesController = Get.put(
      FavoritesController(userId: userController.user.value!.id),
    );

    return Obx(() {
      // 🔹 Yükleniyorsa disable icon
      if (favoritesController.isLoading.value) {
        return IconButton(
          icon: Icon(Icons.favorite_border, color: Colors.grey, size: size),
          onPressed: null,
        );
      }

      final isFav = favoritesController.isFavorite(productId);
      return IconButton(
        icon: Icon(
          isFav ? Icons.favorite : Icons.favorite_border,
          color: isFav ? Colors.red : Colors.grey,
          size: size,
        ),
        onPressed: () => favoritesController.toggleFavorite(productId),
      );
    });
  }
}
