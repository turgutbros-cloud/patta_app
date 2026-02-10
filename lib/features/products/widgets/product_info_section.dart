import 'package:flutter/material.dart';
import 'package:patta_shop/features/products/models/product_model.dart';
import '../../../core/theme/app_colors.dart';

class ProductInfoSection extends StatelessWidget {
  final ProductModel product;

  const ProductInfoSection({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(product.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          if (product.brand.isNotEmpty)
            Text(product.brand, style: const TextStyle(fontSize: 14, color: AppColors.gray600)),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(product.displayPrice, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              if (product.hasDiscount)
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Text(product.displayComparePrice!, style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.gray500,
                    decoration: TextDecoration.lineThrough,
                  )),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
