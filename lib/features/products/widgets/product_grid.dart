import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_list_controller.dart';
import '../models/product_list_state.dart';
import 'product_grid_item.dart';
import 'product_card.dart';
import 'product_loading_skeleton.dart';
import 'product_empty_state.dart';

/// Main product grid widget
/// Handles all states: loading, error, empty, loaded
class ProductGrid extends GetView<ProductListController> {
  const ProductGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final state = controller.state.value;

      // Loading state
      if (state == ProductListState.loading) {
        return const ProductLoadingSkeleton();
      }

      // Error state
      if (state == ProductListState.error) {
        return _ErrorState(
          error: controller.error.value?.message ?? 'Bir hata oluştu',
          onRetry: () => controller.refresh(),
        );
      }

      // Empty state
      if (state == ProductListState.empty || controller.products.isEmpty) {
        return const ProductEmptyState();
      }

      // Loaded state with products
      return RefreshIndicator(
        onRefresh: controller.refresh,
        child: NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            // Load more when reaching bottom
            if (notification is ScrollEndNotification) {
              if (notification.metrics.pixels >=
                  notification.metrics.maxScrollExtent - 200) {
                if (controller.hasMorePages && !controller.isLoadingMore) {
                  controller.loadMore();
                }
              }
            }
            return false;
          },
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // 2 sütun
              childAspectRatio: 0.62, // kartın yüksekliğine göre ayarla
              crossAxisSpacing: 12,
              mainAxisSpacing: 16,
            ),
            itemCount: controller.products.length,
            itemBuilder: (context, index) {
              final product = controller.products[index];
              return ProductCard(
                product: product,
                onQuickAdd: () {
                  // Quick add işlemi
                },
                onFavorite: () {
                  // Favori ekle
                },
              );
            },
          )

        ),
      );
    });
  }
}

/// Error state widget
class _ErrorState extends StatelessWidget {
  final String error;
  final VoidCallback onRetry;

  const _ErrorState({
    required this.error,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red[300],
            ),
            const SizedBox(height: 16),
            Text(
              'Bir Hata Oluştu',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              error,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Tekrar Dene'),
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
        ),
      ),
    );
  }
}

/// Loading item for pagination
class _LoadingItem extends StatelessWidget {
  const _LoadingItem();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: CircularProgressIndicator(
          strokeWidth: 2,
        ),
      ),
    );
  }
}
