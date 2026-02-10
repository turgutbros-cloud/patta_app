import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patta_shop/features/products/models/product_model.dart';
import '../../../shared/widgets/buttons/favorite_button.dart';
import '../../user/controllers/user_controller.dart';
import '../../../core/theme/app_colors.dart';

class FavoriteQuickAddSection extends StatelessWidget {
  final ProductModel product;
  final UserController userController;

  const FavoriteQuickAddSection({super.key, required this.product, required this.userController});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
        children: [
          FavoriteButton(productId: product.id, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                // TODO: Sepete ekleme
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.black,
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text('Add to Cart'),
            ),
          ),
        ],
      ),
    );
  }
}
