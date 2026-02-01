import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../controllers/home_controller.dart';
import '../widgets/banner_slider.dart';
import '../widgets/product_card.dart';
import '../widgets/category_chip.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.black),
            );
          }

          return RefreshIndicator(
            onRefresh: controller.onRefresh,
            color: AppColors.black,
            child: CustomScrollView(
              slivers: [
                // App Bar
                _buildAppBar(),
                
                // Category Pills
                _buildCategories(),
                
                // Banner Slider
                _buildBannerSlider(),
                
                // Featured Products Grid
                _buildProductGrid(),
              ],
            ),
          );
        }),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ==================== APP BAR ====================
  Widget _buildAppBar() {
    return SliverAppBar(
      floating: true,
      backgroundColor: AppColors.white,
      elevation: 0,
      title: Text(
        'PATTA',
        style: AppTextStyles.displaySmall.copyWith(
          letterSpacing: 2,
        ),
      ),
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.menu, color: AppColors.black),
        onPressed: () {
          // TODO: Open drawer/menu
        },
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.search, color: AppColors.black),
          onPressed: () {
            // TODO: Open search
          },
        ),
        Stack(
          children: [
            IconButton(
              icon: const Icon(Icons.shopping_bag_outlined, color: AppColors.black),
              onPressed: () {
                Get.toNamed('/cart');
              },
            ),
            Positioned(
              right: 8,
              top: 8,
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.red,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ==================== CATEGORIES ====================
  Widget _buildCategories() {
    final categories = [
      'Patta Sports',
      'Patta Tops',
      'Patta Bottoms',
      'Accessories',
    ];

    return SliverToBoxAdapter(
      child: Container(
        height: 50,
        margin: const EdgeInsets.only(top: 12),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: categories.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            return CategoryChip(
              label: categories[index],
              isSelected: index == 0,
              onTap: () {
                // TODO: Filter by category
              },
            );
          },
        ),
      ),
    );
  }

  // ==================== BANNER SLIDER ====================
  Widget _buildBannerSlider() {
    return SliverToBoxAdapter(
      child: Obx(() {
        if (controller.sliders.isEmpty) {
          return const SizedBox.shrink();
        }

        return Container(
          margin: const EdgeInsets.symmetric(vertical: 20),
          child: BannerSlider(sliders: controller.sliders),
        );
      }),
    );
  }

  // ==================== PRODUCT GRID ====================
  Widget _buildProductGrid() {
    return SliverPadding(
      padding: const EdgeInsets.all(16),
      sliver: Obx(() {
        if (controller.featuredProducts.isEmpty) {
          return const SliverToBoxAdapter(
            child: Center(
              child: Text('No products available'),
            ),
          );
        }

        return SliverGrid(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.65,
          ),
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              final product = controller.featuredProducts[index];
              return ProductCard(product: product);
            },
            childCount: controller.featuredProducts.length,
          ),
        );
      }),
    );
  }

  // ==================== BOTTOM NAV ====================
  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(
          top: BorderSide(color: AppColors.gray200, width: 1),
        ),
      ),
      child: SafeArea(
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.home, 'Home', true),
              _buildNavItem(Icons.grid_view, 'Shop', false),
              _buildNavItem(Icons.favorite_border, 'Favorites', false),
              _buildNavItem(Icons.person_outline, 'Profile', false),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive) {
    return InkWell(
      onTap: () {
        // TODO: Navigate
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isActive ? AppColors.black : AppColors.gray400,
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: AppTextStyles.labelSmall.copyWith(
              color: isActive ? AppColors.black : AppColors.gray400,
            ),
          ),
        ],
      ),
    );
  }
}
