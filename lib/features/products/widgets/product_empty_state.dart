import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_list_controller.dart';

/// Empty state widget when no products found
class ProductEmptyState extends GetView<ProductListController> {
  const ProductEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final hasFilters = controller.hasActiveFilters;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Empty icon
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                shape: BoxShape.circle,
              ),
              child: Icon(
                hasFilters ? Icons.search_off : Icons.inventory_2_outlined,
                size: 60,
                color: Colors.grey[400],
              ),
            ),

            const SizedBox(height: 24),

            // Title
            Text(
              hasFilters ? 'Ürün Bulunamadı' : 'Henüz Ürün Yok',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),

            const SizedBox(height: 8),

            // Description
            Text(
              hasFilters
                  ? 'Arama kriterlerinize uygun ürün bulunamadı.\nFiltreleri değiştirerek tekrar deneyin.'
                  : 'Bu kategoride henüz ürün bulunmuyor.\nDaha sonra tekrar kontrol edin.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                height: 1.5,
              ),
            ),

            // Clear filters button
            if (hasFilters) ...[
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: controller.clearAllFilters,
                icon: const Icon(Icons.clear_all),
                label: const Text('Filtreleri Temizle'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
