import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/category_controller.dart';
import '../models/category_model.dart';

class CategoryFilterWidget extends StatelessWidget {
  final Function(List<CategoryModel>)? onSelectionChanged;
  final bool multiSelect;
  final bool showOnlyMainCategories;

  const CategoryFilterWidget({
    super.key,
    this.onSelectionChanged,
    this.multiSelect = true,
    this.showOnlyMainCategories = false,
  });

  @override
  Widget build(BuildContext context) {
    Get.put(CategoryController());

    return GetBuilder<CategoryController>(
      builder: (controller) {

        if (controller.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        final categories = showOnlyMainCategories
            ? controller.mainCategories
            : controller.categories;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// SELECTED CHIPS
            if (controller.selectedCategories.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: controller.selectedCategories
                      .map(
                        (c) => Chip(
                      label: Text(c.name),
                      onDeleted: () {
                        controller.selectCategory(c);
                        onSelectionChanged
                            ?.call(controller.selectedCategories);
                      },
                    ),
                  )
                      .toList(),
                ),
              ),

            /// CATEGORY LIST
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];

                return _CategoryItem(
                  category: category,
                  depth: 0,
                  isSelected:
                  controller.selectedCategories.contains(category),
                  onSelect: (cat) {
                    controller.selectCategory(cat);
                    onSelectionChanged
                        ?.call(controller.selectedCategories);
                  },
                );
              },
            ),

            /// ACTIONS
            if (multiSelect && categories.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          controller.clearSelectedCategories();
                          onSelectionChanged?.call([]);
                        },
                        child: const Text('Temizle'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          controller.clearSelectedCategories();
                          for (final c in _getAllCategories(
                              controller.categories)) {
                            controller.selectCategory(c);
                          }
                          onSelectionChanged
                              ?.call(controller.selectedCategories);
                        },
                        child: const Text('Tümünü Seç'),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }

  List<CategoryModel> _getAllCategories(List<CategoryModel> categories) {
    final result = <CategoryModel>[];

    void collect(List<CategoryModel> list) {
      for (final c in list) {
        result.add(c);
        if (c.children.isNotEmpty) {
          collect(c.children);
        }
      }
    }

    collect(categories);
    return result;
  }
}

/// ------------------------------------------------------------------------

class _CategoryItem extends StatefulWidget {
  final CategoryModel category;
  final int depth;
  final bool isSelected;
  final Function(CategoryModel) onSelect;

  const _CategoryItem({
    required this.category,
    required this.depth,
    required this.isSelected,
    required this.onSelect,
  });

  @override
  State<_CategoryItem> createState() => _CategoryItemState();
}

class _CategoryItemState extends State<_CategoryItem> {
  bool expanded = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final controller = Get.find<CategoryController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.symmetric(vertical: 2),
          decoration: BoxDecoration(
            color: widget.isSelected
                ? theme.primaryColor.withOpacity(0.08)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              /// SELECT AREA
              Expanded(
                child: InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () => widget.onSelect(widget.category),
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      16 + widget.depth * 16,
                      12,
                      12,
                      12,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          widget.isSelected
                              ? Icons.check_circle
                              : Icons.circle_outlined,
                          size: 20,
                          color: widget.isSelected
                              ? theme.primaryColor
                              : Colors.grey,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            widget.category.name,
                            style: TextStyle(
                              fontWeight: widget.isSelected
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                              color: widget.isSelected
                                  ? theme.primaryColor
                                  : Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              /// EXPAND BUTTON
              if (widget.category.children.isNotEmpty)
                IconButton(
                  icon: Icon(
                    expanded
                        ? Icons.expand_less
                        : Icons.expand_more,
                  ),
                  onPressed: () {
                    setState(() => expanded = !expanded);
                  },
                ),
            ],
          ),
        ),

        /// CHILDREN
        if (expanded)
          ...widget.category.children.map(
                (child) => _CategoryItem(
              category: child,
              depth: widget.depth + 1,
              isSelected:
              controller.selectedCategories.contains(child),
              onSelect: widget.onSelect,
            ),
          ),
      ],
    );
  }
}
