import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/change_password_service.dart';

class ChangePasswordController extends GetxController {
  final ChangePasswordService _service = ChangePasswordService();

  final currentPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isLoading = false.obs;
  final isCurrentVisible = false.obs;
  final isNewVisible = false.obs;
  final isConfirmVisible = false.obs;

  Future<void> submit() async {
    final current = currentPasswordController.text.trim();
    final newPass = newPasswordController.text.trim();
    final confirm = confirmPasswordController.text.trim();

    if (current.isEmpty || newPass.isEmpty || confirm.isEmpty) {
      Get.snackbar('Hata', 'Tüm alanları doldur');
      return;
    }

    if (newPass.length < 6) {
      Get.snackbar('Hata', 'Yeni şifre en az 6 karakter olmalı');
      return;
    }

    if (newPass != confirm) {
      Get.snackbar('Hata', 'Şifreler eşleşmiyor');
      return;
    }

    try {
      isLoading.value = true;

      await _service.changePassword(
        currentPassword: current,
        newPassword: newPass,
      );

      Get.back();
      Get.snackbar('Başarılı', 'Şifren güncellendi');
    } catch (e) {
      Get.snackbar('Hata', 'Mevcut şifre hatalı olabilir');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
