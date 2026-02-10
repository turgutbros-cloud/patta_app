import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserMenu extends StatelessWidget {
  const UserMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildMenuItem(
          icon: Icons.shopping_bag_outlined,
          title: 'Siparişlerim',
          route: '/orders',
        ),
        _buildMenuItem(
          icon: Icons.favorite_border,
          title: 'Favorilerim',
          route: '/favorites',
        ),
        _buildMenuItem(
          icon: Icons.location_on_outlined,
          title: 'Adreslerim',
          route: '/addresses',
        ),
        _buildMenuItem(
          icon: Icons.settings_outlined,
          title: 'Hesap & Ayarlar',
          route: '/user/settings',
        ),
        _buildMenuItem(
          icon: Icons.info_outline,
          title: 'Hakkımızda',
          route: '/about',
        ),
      ],
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required String route,
  }) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: Colors.black87),
          title: Text(title),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () => Get.toNamed(route),
        ),
        const Divider(height: 1),
      ],
    );
  }
}
