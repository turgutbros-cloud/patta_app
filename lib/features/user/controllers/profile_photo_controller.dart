import 'dart:io';
import 'package:dio/dio.dart'; // ✅ Dio import
import 'package:image_picker/image_picker.dart';

// Get paketlerini alias ile import edin
import 'package:get/get.dart' as getx;
import 'package:get_storage/get_storage.dart' as storage;

// 👇 Project imports
import 'package:patta_shop/core/api/api_client.dart';
import 'package:patta_shop/core/api/api_endpoints.dart';
import 'package:patta_shop/features/user/controllers/user_controller.dart' as user_controller;

class ProfilePhotoController extends getx.GetxController {
  final ImagePicker _picker = ImagePicker();
  final getx.Rx<File?> selectedImage = getx.Rx<File?>(null);
  final getx.RxBool isLoading = false.obs;

  bool get hasImage => selectedImage.value != null;

  /// 📸 Foto seç
  Future<void> pickPhoto() async {
    final XFile? file = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (file != null) {
      selectedImage.value = File(file.path);
    }
  }

  /// ❌ Fotoğrafı kaldır (hem UI hem API)
  Future<void> removePhoto() async {
    if (!hasImage) return;

    isLoading.value = true;
    try {
      final token = storage.GetStorage().read('ACCESS_TOKEN') ?? '';
      final response = await ApiClient.dio.delete(
        ApiEndpoints.uploadAvatar,
        options: Options(
          headers: {'Authorization': 'Bearer $token'},
        ),
      );

      if (response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300) {
        print('✅ Photo uploaded');
        getx.Get.find<user_controller.UserController>().fetchProfile();
        getx.Get.back(result: true);
      } else {
        print('❌ Upload failed: ${response.statusCode}');
      }

    } catch (e) {
      print('❌ Remove error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  /// ⬆️ Upload
  Future<void> upload() async {
    if (selectedImage.value == null) return;

    isLoading.value = true;

    try {
      final token = storage.GetStorage().read('ACCESS_TOKEN') ?? '';
      // ✅ AÇIKÇA FormData kullan (Dio'dan geldiğini belirtmeye gerek yok çünkü GetConnect import edilmiyor)
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(selectedImage.value!.path),
      });

      final response = await ApiClient.dio.post(
        ApiEndpoints.uploadAvatar,
        data: formData,
        options: Options(
          headers: {'Authorization': 'Bearer $token'},
        ),
      );

      if (response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300) {
        print('✅ Photo uploaded');
        getx.Get.find<user_controller.UserController>().fetchProfile();
        getx.Get.back(result: true);
      } else {
        print('❌ Upload failed: ${response.statusCode}');
      }

    } catch (e) {
      print('❌ Upload error: $e');
    } finally {
      isLoading.value = false;
    }
  }
}