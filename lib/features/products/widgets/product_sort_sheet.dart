import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_list_controller.dart';
import '../models/product_filter_model.dart';

class ProductSortSheet extends StatelessWidget {
  const ProductSortSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProductListController>();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Obx(() {
        final currentSort = controller.filter.value.sort;

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: ProductSortOption.values.map((option) {
            final isSelected = option.value == currentSort;
            return ListTile(
              title: Text(option.label),
              trailing: isSelected ? const Icon(Icons.check) : null,
              onTap: () {
                controller.applySort(option);
                Navigator.of(context).pop();
              },
            );
          }).toList(),
        );
      }),
    );
  }
}
