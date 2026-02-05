// lib/features/home/screens/home_screen.dart (güncellenmiş)
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import 'package:patta_shop/shared/widgets/appbar/appbar.dart';
import '../controllers/home_controller.dart';
import '../widgets/banner_slider.dart';
import '../widgets/category_chip.dart';
import '../widgets/product_card.dart';
import '../../../core/routes/app_routes.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final productsController = controller.featuredProductsController;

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
                // ESKİ: _buildAppBar()
                // YENİ:
                MainAppBar(
                  onMenuPressed: () {
                    // Buraya menü açma kodu gelecek
                  },
                  onSearchPressed: () {
                    // Arama sayfasına git
                    Get.toNamed('/search');
                  },
                ),

                _buildCategories(),
                _buildBannerSlider(),
                _buildProductGrid(productsController),
              ],
            ),
          );
        }),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ESKİ _buildAppBar() metodunu SİL:
  // Widget _buildAppBar() { ... }

  // Diğer metodlar aynı kalacak (_buildCategories, _buildBannerSlider, vs.)
  // ==================== CATEGORIES ====================
  Widget _buildCategories() {
    final categories = [
      'Patta Sports',
      'Patta Tops',
      'Patta Bottoms',
      'Accessories',
    ];

    return SliverToBoxAdapter(
      child: SizedBox(
        height: 50,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: categories.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (_, index) {
            return CategoryChip(
              label: categories[index],
              isSelected: index == 0,
              onTap: () {
                // ileride ProductsController.query update edilecek
              },
            );
          },
        ),
      ),
    );
  }

  // ==================== BANNER ====================
  Widget _buildBannerSlider() {
    return SliverToBoxAdapter(
      child: Obx(() {
        if (controller.sliders.isEmpty) {
          return const SizedBox.shrink();
        }

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: BannerSlider(sliders: controller.sliders),
        );
      }),
    );
  }

  // ==================== PRODUCTS ====================
  Widget _buildProductGrid(dynamic productsController) {
    return SliverPadding(
      padding: const EdgeInsets.all(16),
      sliver: Obx(() {
        final products = productsController.products;

        if (productsController.isLoading.value && products.isEmpty) {
          return const SliverToBoxAdapter(
            child: Center(
              child: CircularProgressIndicator(color: AppColors.black),
            ),
          );
        }

        if (products.isEmpty) {
          return const SliverToBoxAdapter(
            child: Center(child: Text('Ürün bulunamadı')),
          );
        }

        return SliverGrid(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.65,
          ),
          delegate: SliverChildBuilderDelegate(
                (_, index) {
              return ProductCard(product: products[index]);
            },
            childCount: products.length,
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
        border: Border(top: BorderSide(color: AppColors.gray200)),
      ),
      child: SafeArea(
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(Icons.home, 'Home', true, onTap: () {
                Get.toNamed(AppRoutes.home);
              }),
              _navItem(Icons.grid_view, 'Shop', false, onTap: () {
                Get.toNamed(AppRoutes.shop);
              }),
              _navItem(Icons.favorite_border, 'Favorites', false, onTap: () {
                Get.toNamed(AppRoutes.favorites);
              }),
              _navItem(Icons.person_outline, 'Profile', false, onTap: () {
                Get.toNamed(AppRoutes.profile);
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, bool active, {required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: active ? AppColors.black : AppColors.gray400),
          const SizedBox(height: 4),
          Text(
            label,
            style: AppTextStyles.labelSmall.copyWith(
              color: active ? AppColors.black : AppColors.gray400,
            ),
          ),
        ],
      ),
    );
  }



}