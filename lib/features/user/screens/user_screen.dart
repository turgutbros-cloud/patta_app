import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../auth/controllers/auth_controller.dart';
import '../widgets/user_profile_header.dart';
import '../widgets/user_menu.dart';
import '../controllers/user_controller.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(UserController(), permanent: true);
    final auth = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('User Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: auth.logout,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: const [
            UserProfileHeader(),
            SizedBox(height: 16),
            UserMenu(), // Menü widget'i çağrılıyor
          ],
        ),
      ),
    );
  }
}
