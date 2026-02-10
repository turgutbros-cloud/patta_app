import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/profile_photo_controller.dart';
import '../controllers/user_controller.dart';
import 'package:patta_shop/core/api/api_endpoints.dart';

class ProfilePhotoEditScreen extends StatelessWidget {
  const ProfilePhotoEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfilePhotoController());
    final userController = Get.find<UserController>();
    final avatarUrl = userController.user.value?.profilePicture;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Fotoğrafı'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(
            () => Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 32),

              /// 🧑‍🦱 Preview
              CircleAvatar(
                radius: 64,
                backgroundImage: controller.hasImage
                    ? FileImage(controller.selectedImage.value!) as ImageProvider
                    : (avatarUrl != null ? NetworkImage(avatarUrl) : null),
                child: (!controller.hasImage && avatarUrl == null)
                    ? const Icon(Icons.person, size: 64)
                    : null,
              ),

              const SizedBox(height: 32),

              /// 📸 Select
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.photo_camera),
                  label: const Text('Fotoğraf Seç'),
                  onPressed: controller.pickPhoto,
                ),
              ),

              const SizedBox(height: 16),

              /// ❌ Remove
              if (controller.hasImage)
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.delete),
                    label: const Text('Fotoğrafı Kaldır'),
                    onPressed: controller.removePhoto,
                  ),
                ),

              const Spacer(),

              /// ⬆️ Upload
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: controller.hasImage && !controller.isLoading.value
                      ? controller.upload
                      : null,
                  child: controller.isLoading.value
                      ? const CircularProgressIndicator()
                      : const Text('Kaydet'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
