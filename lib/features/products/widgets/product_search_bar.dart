import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_list_controller.dart';

class ProductSearchBar extends GetView<ProductListController> {
  const ProductSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Obx(() {
        final searchText = controller.filter.value.search ?? '';
        return Container(
          height: 44,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextField(
            onChanged: controller.onSearchChanged,
            controller: TextEditingController(text: searchText)
              ..selection = TextSelection.fromPosition(
                  TextPosition(offset: searchText.length)),
            decoration: InputDecoration(
              hintText: 'Ürün ara...',
              hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
              prefixIcon: Icon(Icons.search, color: Colors.grey[400], size: 20),
              suffixIcon: searchText.isEmpty
                  ? null
                  : IconButton(
                icon: Icon(Icons.clear, color: Colors.grey[400], size: 20),
                onPressed: () => controller.onSearchChanged(''),
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            style: const TextStyle(fontSize: 14),
          ),
        );
      }),
    );
  }
}
