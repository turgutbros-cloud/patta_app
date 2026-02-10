import 'package:get/get.dart';
import '../models/user_model.dart';
import '../services/user_service.dart';
import 'package:patta_shop/features/user/controllers/favorites_controller.dart';

class UserController extends GetxController {
  final UserService _service = UserService();

  final Rx<UserModel?> user = Rx<UserModel?>(null);
  final RxBool isLoading = false.obs;

  bool get hasUser => user.value != null;

  @override
  void onInit() {
    super.onInit();
    fetchProfile();
  }

  Future<void> fetchProfile() async {
    try {
      isLoading.value = true;
      user.value = await _service.getProfile();

      // 🔥 Avatar logla
      print('✅ Avatar URL: ${user.value?.profilePicture}');


      // 🔥 Kullanıcı yüklendiğinde FavoritesController oluştur
      if (!Get.isRegistered<FavoritesController>()) {
        Get.put(FavoritesController(userId: user.value!.id));
      }

    } catch (e) {
      print('❌ User fetch error: $e');
    } finally {
      isLoading.value = false;
    }
  }


  void clear() {
    user.value = null;
  }
}
