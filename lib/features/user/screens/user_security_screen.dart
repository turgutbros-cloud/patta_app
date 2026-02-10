import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/user_security_controller.dart';

class UserSecurityScreen extends StatelessWidget {
  const UserSecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(UserSecurityController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Güvenlik'),
      ),
      body: ListView(
        children: [
          const _SectionHeader(title: 'Hesap Güvenliği'),

          _SecurityItem(
            icon: Icons.lock_reset_outlined,
            title: 'Şifre Değiştir',
            subtitle: 'Hesap şifreni güncelle',
            onTap: () => Get.toNamed('/user/change-password'),
          ),

          _SecurityItem(
            icon: Icons.email_outlined,
            title: 'E-posta Değiştir',
            subtitle: 'Yeni e-posta adresi tanımla',
            onTap: () => Get.toNamed('/user/change-email'),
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

class _SecurityItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _SecurityItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
