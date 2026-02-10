// lib/shared/widgets/main_app_bar.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patta_shop/core/theme/app_colors.dart';
import 'package:patta_shop/core/theme/app_text_styles.dart';
import 'package:patta_shop/shared/widgets/menu/modal_menu_manager.dart';
import 'package:patta_shop/features/auth/controllers/auth_controller.dart';

class MainAppBar extends StatelessWidget {
  final String title;
  final bool showBackButton;
  final bool showMenuButton;
  final bool showSearchButton;
  final bool showCartButton;
  final VoidCallback? onBackPressed;
  final VoidCallback? onMenuPressed;
  final VoidCallback? onSearchPressed;
  final VoidCallback? onCartPressed;
  final Widget? leading;
  final List<Widget>? actions;

  const MainAppBar({
    Key? key,
    this.title = 'PATTA',
    this.showBackButton = false,
    this.showMenuButton = true,
    this.showSearchButton = true,
    this.showCartButton = true,
    this.onBackPressed,
    this.onMenuPressed,
    this.onSearchPressed,
    this.onCartPressed,
    this.leading,
    this.actions,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      floating: true,
      backgroundColor: AppColors.white,
      elevation: 0,
      centerTitle: true,
      title: Text(
        title,
        style: AppTextStyles.displaySmall.copyWith(letterSpacing: 2),
      ),
      leading: leading ?? _buildLeading(context), // Context'i geç
      actions: actions ?? _buildActions(),
    );
  }

// lib/shared/widgets/main_app_bar.dart içinde değiştir:
  Widget? _buildLeading(BuildContext context) {
    if (showBackButton) {
      return IconButton(
        icon: const Icon(Icons.arrow_back, color: AppColors.black),
        onPressed: onBackPressed ?? () => Get.back(),
      );
    } else if (showMenuButton) {
      return GestureDetector(
        onTap: () {
          print('🎯 GESTURE DETECTOR TAPPED!'); // Debug
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Menu butonu çalışıyor!')),
          );
          ModalMenuManager.show(context);
        },
        child: Container(
          padding: EdgeInsets.all(8),
          child: Icon(Icons.menu, color: AppColors.black),
        ),
      );
    }
    return null;
  }

// lib/shared/widgets/main_app_bar.dart
  List<Widget> _buildActions() {
    final List<Widget> actionWidgets = [];

    if (showSearchButton) {
      actionWidgets.add(
        IconButton(
          icon: const Icon(Icons.search, color: AppColors.black),
          onPressed: onSearchPressed ?? () {},
        ),
      );
    }

    if (showCartButton) {
      actionWidgets.add(
        Stack(
          children: [
            IconButton(
              icon: const Icon(Icons.shopping_bag_outlined, color: AppColors.black),
              onPressed: onCartPressed ?? () => Get.toNamed('/cart'),
            ),
            Positioned(
              right: 8,
              top: 8,
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: const BoxDecoration(
                  color: AppColors.red,
                  shape: BoxShape.circle,
                ),
                constraints: const BoxConstraints(
                  minWidth: 14,
                  minHeight: 14,
                ),
                child: const Text(
                  '0',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 8,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      );
    }

    // 💡 User (profil) butonu
    actionWidgets.add(
      IconButton(
        icon: const Icon(Icons.person_outline, color: AppColors.black),
        onPressed: () {
          // AuthController üzerinden auth kontrolü yapılabilir
          final auth = Get.find<AuthController>();
          if (auth.isAuthenticated) {
            Get.toNamed('/profile'); // UserScreen route
          } else {
            Get.toNamed('/login');
          }
        },
      ),
    );

    return actionWidgets;
  }

}