import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/product_list_controller.dart';
import '../../models/product_filter_model.dart';
import 'price_range_slider.dart';

import 'package:patta_shop/features/categories/controllers/category_controller.dart';
import 'package:patta_shop/features/categories/widgets/category_selection_sheet.dart';
import 'package:patta_shop/features/categories/widgets/category_filter.dart';




/// Main filter bottom sheet
class FilterBottomSheet extends GetView<ProductListController> {
  const FilterBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    // Create a temporary filter to modify
    // Create a temporary filter to modify
    final tempFilter = ProductFilter.from(controller.filter.value);


    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              margin: const EdgeInsets.only(top: 12, bottom: 8),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Filtreler',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      controller.clearAllFilters();
                      Get.back();
                    },
                    child: const Text('Temizle'),
                  ),
                ],
              ),
            ),

            // Filters
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Price Range
                    const Text(
                      'Fiyat Aralığı',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    PriceRangeSlider(
                      initialMin: tempFilter.minPrice,
                      initialMax: tempFilter.maxPrice,
                      onChanged: (min, max) {
                        tempFilter.minPrice = min;
                        tempFilter.maxPrice = max;
                      },
                    ),

                    const SizedBox(height: 32),

                    // Stock Status
                    const Text(
                      'Stok Durumu',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    CheckboxListTile(
                      value: tempFilter.inStock ?? false,
                      onChanged: (value) {
                        tempFilter.inStock = value == true ? true : null;
                      },
                      title: const Text('Sadece Stokta Olanlar'),
                      contentPadding: EdgeInsets.zero,
                      controlAffinity: ListTileControlAffinity.leading,
                      activeColor: Colors.black,
                    ),

                    const SizedBox(height: 24),



                    /// CATEGORY FILTER
                    const Text(
                      'Kategoriler',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),

                    CategoryFilterWidget(
                      multiSelect: true, // controller multi çalışıyor
                      onSelectionChanged: (categories) {
                        final ids = CategoryController.to.selectedCategoryIds;

                        tempFilter.categoryId = ids.isNotEmpty ? ids.first : null;
                      },
                    ),




                  ],
                ),
              ),
            ),

            // Apply button
            Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    controller.applyFilter(tempFilter);
                    Get.back();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Filtreleri Uygula',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
