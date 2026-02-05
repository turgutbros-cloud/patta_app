import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:patta_shop/features/categories/controllers/category_controller.dart';
import 'package:patta_shop/features/categories/models/category_model.dart';
import 'package:patta_shop/features/categories/widgets/category_filter.dart';

class CategorySelectionSheet extends StatelessWidget {
  final Function(List<CategoryModel>)? onSelected;

  const CategorySelectionSheet({super.key, this.onSelected});

  @override
  Widget build(BuildContext context) {
    /// CONTROLLER BURADA 1 KERE OLUŞUR
    final controller = Get.put(CategoryController());

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        children: [
          /// HEADER
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Kategori Seç',
                    style:
                    TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: Get.back,
                ),
              ],
            ),
          ),

          /// SELECTED CHIPS
          GetBuilder<CategoryController>(
            builder: (_) {
              if (controller.selectedCategories.isEmpty) {
                return const SizedBox.shrink();
              }

              return Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 16),
                child: Wrap(
                  spacing: 8,
                  children: controller.selectedCategories
                      .map(
                        (c) => Chip(
                      label: Text(c.name),
                      onDeleted: () =>
                          controller.selectCategory(c),
                    ),
                  )
                      .toList(),
                ),
              );
            },
          ),

          const SizedBox(height: 12),

          /// LIST
          Expanded(
            child: CategoryFilterWidget(
              multiSelect: true,
              onSelectionChanged: onSelected,
            ),
          ),

          /// ACTIONS
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      controller.clearSelectedCategories();
                      Get.back();
                    },
                    child: const Text('Temizle'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      onSelected
                          ?.call(controller.selectedCategories);
                      Get.back();
                    },
                    child: const Text('Uygula'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
