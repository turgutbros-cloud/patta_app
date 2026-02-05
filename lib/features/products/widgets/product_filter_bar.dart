import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_list_controller.dart';
import 'product_sort_sheet.dart';
import 'filters/filter_bottom_sheet.dart';

class ProductFilterBar extends GetView<ProductListController> {
  const ProductFilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _FilterButton(),
            const SizedBox(width: 12),
            _SortButton(),
            const SizedBox(width: 12),
            _InStockButton(),
          ],
        ),
      ),
    );
  }
}

class _FilterButton extends StatelessWidget {
  const _FilterButton({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProductListController>();
    return Obx(() {
      final hasFilters = controller.hasActiveFilters;
      final filterCount = controller.activeFilterCount;

      return InkWell(
        onTap: () => showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (_) => const FilterBottomSheet(),
        ),
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          height: 40,
          decoration: BoxDecoration(
            color: hasFilters ? Colors.black : Colors.grey[100],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: hasFilters ? Colors.black : Colors.grey[300]!,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.tune, size: 18, color: hasFilters ? Colors.white : Colors.black),
              const SizedBox(width: 8),
              Text(
                hasFilters ? 'Filtreler ($filterCount)' : 'Filtrele',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: hasFilters ? Colors.white : Colors.black,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}

class _SortButton extends StatelessWidget {
  const _SortButton({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProductListController>();
    return Obx(() {
      final hasSort = controller.filter.value.sort != null;

      return InkWell(
        onTap: () => showModalBottomSheet(
          context: context,
          backgroundColor: Colors.transparent,
          builder: (_) => const ProductSortSheet(),
        ),
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          height: 40,
          decoration: BoxDecoration(
            color: hasSort ? Colors.black : Colors.grey[100],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: hasSort ? Colors.black : Colors.grey[300]!,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.swap_vert, size: 18, color: hasSort ? Colors.white : Colors.black),
              const SizedBox(width: 8),
              Text(
                'Sırala',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: hasSort ? Colors.white : Colors.black,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}

class _InStockButton extends StatelessWidget {
  const _InStockButton({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProductListController>();
    return Obx(() {
      final isActive = controller.filter.value.inStock == true;

      return InkWell(
        onTap: controller.toggleInStockFilter,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          height: 40,
          width: 40,
          decoration: BoxDecoration(
            color: isActive ? Colors.green : Colors.grey[100],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isActive ? Colors.green : Colors.grey[300]!,
            ),
          ),
          child: Icon(
            Icons.check_circle,
            size: 20,
            color: isActive ? Colors.white : Colors.grey[600],
          ),
        ),
      );
    });
  }
}
