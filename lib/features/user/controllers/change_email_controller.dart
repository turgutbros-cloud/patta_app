import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../services/user_security_service.dart';

class ChangeEmailController extends GetxController {
  final emailController = TextEditingController();
  final isLoading = false.obs;

  final _service = UserSecurityService();

  Future<void> submit() async {
    final email = emailController.text.trim();

    if (email.isEmpty || !email.contains('@')) {
      Get.snackbar('Hata', 'Geçerli bir e-posta gir');
      return;
    }

    try {
      isLoading.value = true;

      await _service.changeEmail(email);

      Get.snackbar(
        'Başarılı',
        'Doğrulama maili gönderildi',
      );

      Get.back();
    } catch (e) {
      Get.snackbar(
        'Hata',
        'E-posta değiştirilemedi',
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
