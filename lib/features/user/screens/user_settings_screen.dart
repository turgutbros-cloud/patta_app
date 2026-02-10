import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/user_settings_controller.dart';

class UserSettingsScreen extends StatelessWidget {
  const UserSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UserSettingsController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Hesap & Ayarlar'),
      ),
      body: ListView(
        children: [

          // ================== HESAP ==================
          _SectionHeader(title: 'Hesap'),

          _SettingsItem(
            icon: Icons.person_outline,
            title: 'Profil Bilgileri',
            onTap: () => Get.toNamed('/user/profile'),
          ),

          _SettingsItem(
            icon: Icons.lock_outline,
            title: 'Güvenlik',
            onTap: () => Get.toNamed('/user/security'),
          ),

          const SizedBox(height: 24),

          // ================== AYARLAR ==================
          _SectionHeader(title: 'Ayarlar'),

          Obx(() => SwitchListTile(
            secondary: const Icon(Icons.color_lens_outlined),
            title: const Text('Koyu Tema'),
            value: controller.isDarkTheme.value,
            onChanged: controller.toggleTheme,
          )),

          _SettingsItem(
            icon: Icons.notifications_outlined,
            title: 'Bildirimler',
            onTap: () => Get.toNamed('/user/notifications'),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title,
        style: Theme.of(context)
            .textTheme
            .titleSmall
            ?.copyWith(color: Colors.grey),
      ),
    );
  }
}

class _SettingsItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _SettingsItem({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
