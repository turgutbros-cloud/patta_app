import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'package:patta_shop/features/auth/models/auth_state.dart';
import 'package:patta_shop/features/auth/services/auth_service.dart';
import 'package:patta_shop/core/api/api_client.dart';
import 'package:patta_shop/core/routes/app_routes.dart';
import 'package:patta_shop/features/notifications/services/push_notification_service.dart';

class AuthController extends GetxController {
  final GetStorage box = GetStorage();
  final AuthService _authService = AuthService();

  final Rx<AuthState> state = AuthState.unknown.obs;

  bool get isAuthenticated => state.value == AuthState.authenticated;

  static const _accessTokenKey = 'ACCESS_TOKEN';
  static const _rememberMeKey = 'rememberMe';

  @override
  void onInit() {
    super.onInit();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    final token = box.read(_accessTokenKey);
    final rememberMe = box.read(_rememberMeKey) ?? false;

    if (token != null && rememberMe == true) {
      ApiClient.setToken(token);

      state.value = AuthState.authenticated;

      /// ✅ APP RESTART → FCM REGISTER
      if (Get.isRegistered<PushNotificationService>()) {
        await Get.find<PushNotificationService>()
            .registerTokenWithBackend();
      }
    } else {
      state.value = AuthState.unauthenticated;
    }
  }

  Future<bool> login(
      String email,
      String password, {
        required bool rememberMe,
        String? redirectTo,
      }) async {
    final success = await _authService.login(email, password);

    if (success) {
      box.write(_rememberMeKey, rememberMe);

      final token = box.read(_accessTokenKey);
      if (token != null) {
        ApiClient.setToken(token);
      }

      state.value = AuthState.authenticated;

      /// ✅ LOGIN SONRASI FCM REGISTER
      if (Get.isRegistered<PushNotificationService>()) {
        await Get.find<PushNotificationService>()
            .registerTokenWithBackend();
      }

      return true;
    }

    state.value = AuthState.unauthenticated;
    return false;
  }

  Future<void> logout() async {
    /// ✅ FCM CLEAR
    if (Get.isRegistered<PushNotificationService>()) {
      await Get.find<PushNotificationService>().clearToken();
    }

    await _authService.logout();
    ApiClient.clearToken();

    state.value = AuthState.unauthenticated;
    Get.offAllNamed(AppRoutes.login);
  }
}
