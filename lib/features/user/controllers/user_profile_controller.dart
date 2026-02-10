import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/user_profile_service.dart';

class UserProfileController extends GetxController {
  final UserProfileService _service = UserProfileService();

  final isLoading = false.obs;

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final phoneController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    fetchProfile();
  }

  Future<void> fetchProfile() async {
    try {
      isLoading.value = true;

      final data = await _service.getProfile();

      firstNameController.text = data['firstName'] ?? '';
      lastNameController.text = data['lastName'] ?? '';
      phoneController.text = data['phoneNumber'] ?? '';

    } catch (e) {
      Get.snackbar('Hata', 'Profil bilgileri alınamadı');
    } finally {
      isLoading.value = false;
    }
  }


  Future<void> saveProfile() async {
    try {
      isLoading.value = true;

      await _service.updateProfile(
        firstName: firstNameController.text.trim(),
        lastName: lastNameController.text.trim(),
        phone: phoneController.text.trim(),
      );

      Get.snackbar('Başarılı', 'Profil güncellendi');
    } catch (e) {
      Get.snackbar('Hata', 'Profil güncellenemedi');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    firstNameController.dispose();
    lastNameController.dispose();
    phoneController.dispose();
    super.onClose();
  }
}
