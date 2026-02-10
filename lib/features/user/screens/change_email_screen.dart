import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/change_email_controller.dart';

class ChangeEmailScreen extends StatelessWidget {
  const ChangeEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ChangeEmailController>();


    return Scaffold(
      appBar: AppBar(
        title: const Text('E-posta Değiştir'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller.emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Yeni E-posta',
              ),
            ),
            const Spacer(),
            Obx(
                  () => SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: controller.isLoading.value
                      ? null
                      : controller.submit,
                  child: controller.isLoading.value
                      ? const CircularProgressIndicator()
                      : const Text('Doğrulama Maili Gönder'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
