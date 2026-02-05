import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patta_shop/core/theme/app_colors.dart';
import 'package:patta_shop/core/theme/app_text_styles.dart';
import 'package:patta_shop/shared/models/menu_item_model.dart';
import 'package:patta_shop/features/products/models/product_list_args.dart';

class NestedMenu extends StatefulWidget {
  final VoidCallback onClose;
  final List<MenuItemModel> items;

  const NestedMenu({
    super.key,
    required this.onClose,
    required this.items,
  });

  @override
  State<NestedMenu> createState() => _NestedMenuState();
}

class _NestedMenuState extends State<NestedMenu>
    with SingleTickerProviderStateMixin {
  final PageController _pageController = PageController();
  final List<MenuItemModel> _history = [];

  late List<MenuItemModel> _currentItems;
  late AnimationController _itemsController;

  int _currentPage = 0;

  bool _isInitialOpen = true;
  bool _isForward = true;

  @override
  void initState() {
    super.initState();
    _currentItems = _childrenOf(null);

    _itemsController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    )..forward();
  }

  @override
  void dispose() {
    _itemsController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  // ================= TREE =================
  List<MenuItemModel> _childrenOf(String? parentId) {
    return widget.items
        .where((e) => e.parentId == parentId)
        .toList()
      ..sort((a, b) => a.order.compareTo(b.order));
  }

  void _push(MenuItemModel item) {
    final children = _childrenOf(item.id);

    if (children.isNotEmpty) {
      setState(() {
        _isForward = true;
        _isInitialOpen = false;

        _history.add(item);
        _currentItems = children;
        _currentPage++;

        _itemsController
          ..reset()
          ..forward();

        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 420),
          curve: Curves.easeOutCubic,
        );
      });
    } else {
      widget.onClose();

      Get.toNamed(
        '/shop',
        arguments: ProductListArgs(
          categoryId: item.type == 'category' ? item.linkedId : null,
          brandId: item.type == 'brand' ? item.linkedId : null,
          collectionId: item.type == 'collection' ? item.linkedId : null,
          title: item.title,
        ),
      );
    }

  }

  void _pop() {
    if (_history.isNotEmpty) {
      setState(() {
        _isForward = false;

        _history.removeLast();
        final parentId =
        _history.isNotEmpty ? _history.last.id : null;

        _currentItems = _childrenOf(parentId);
        _currentPage--;

        _itemsController
          ..reset()
          ..forward();

        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 420),
          curve: Curves.easeOutCubic,
        );
      });
    } else {
      widget.onClose();
    }
  }

  // ================= HEADER =================
  Widget _header(String title) {
    final isRoot = _history.isEmpty;

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        child: Row(
          children: [
            if (!isRoot)
              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: _pop,
              ),
            Expanded(
              child: Text(
                title,
                textAlign: isRoot ? TextAlign.left : TextAlign.center,
                style: AppTextStyles.headingLarge,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.close),
              onPressed: widget.onClose,
            ),
          ],
        ),
      ),
    );
  }

  // ================= ITEM =================
  Widget _menuItem(MenuItemModel item, int index) {
    final hasChildren = _childrenOf(item.id).isNotEmpty;

    final animation = CurvedAnimation(
      parent: _itemsController,
      curve: Interval(
        (index * 0.08).clamp(0.0, 1.0),
        1,
        curve: Curves.easeOutCubic,
      ),
    );

    Offset beginOffset;

    if (_isInitialOpen) {
      beginOffset = const Offset(0, -0.12);
    } else {
      beginOffset = _isForward
          ? const Offset(0.12, 0)
          : const Offset(-0.12, 0);
    }

    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: beginOffset,
          end: Offset.zero,
        ).animate(animation),
        child: ListTile(
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          title: Text(
            item.title,
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.w600,
              letterSpacing: -0.3,
            ),
          ),
          trailing: hasChildren
              ? const Icon(Icons.chevron_right,
              size: 20, color: AppColors.gray400)
              : const Icon(Icons.arrow_outward,
              size: 18, color: AppColors.gray400),
          onTap: () => _push(item),
        ),
      ),
    );
  }

  Widget _page(List<MenuItemModel> items, String title) {
    return Column(
      children: [
        _header(title),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.zero,
            itemCount: items.length,
            separatorBuilder: (_, __) => Divider(
              height: 1,
              color: AppColors.gray100,
              indent: 20,
              endIndent: 20,
            ),
            itemBuilder: (_, i) => _menuItem(items[i], i),
          ),
        ),
      ],
    );
  }

  // ================= BUILD =================
  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          _page(_currentItems, 'Menu'),
          ..._history.map(
                (item) => _page(_childrenOf(item.id), item.title),
          ),
        ],
      ),
    );
  }
}
