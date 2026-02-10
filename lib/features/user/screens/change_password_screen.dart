import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/change_password_controller.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ChangePasswordController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Şifre Değiştir'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Obx(() => Column(
          children: [
            TextField(
              controller: controller.currentPasswordController,
              obscureText: !controller.isCurrentVisible.value,
              decoration: InputDecoration(
                labelText: 'Mevcut Şifre',
                suffixIcon: IconButton(
                  icon: Icon(
                    controller.isCurrentVisible.value
                        ? Icons.visibility
                        : Icons.visibility_off,
                  ),
                  onPressed: () => controller.isCurrentVisible.toggle(),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller.newPasswordController,
              obscureText: !controller.isNewVisible.value,
              decoration: InputDecoration(
                labelText: 'Yeni Şifre',
                suffixIcon: IconButton(
                  icon: Icon(
                    controller.isNewVisible.value
                        ? Icons.visibility
                        : Icons.visibility_off,
                  ),
                  onPressed: () => controller.isNewVisible.toggle(),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller.confirmPasswordController,
              obscureText: !controller.isConfirmVisible.value,
              decoration: InputDecoration(
                labelText: 'Yeni Şifre (Tekrar)',
                suffixIcon: IconButton(
                  icon: Icon(
                    controller.isConfirmVisible.value
                        ? Icons.visibility
                        : Icons.visibility_off,
                  ),
                  onPressed: () =>
                      controller.isConfirmVisible.toggle(),
                ),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed:
                controller.isLoading.value ? null : controller.submit,
                child: controller.isLoading.value
                    ? const CircularProgressIndicator()
                    : const Text('Kaydet'),
              ),
            ),
          ],
        )),
      ),
    );
  }
}
