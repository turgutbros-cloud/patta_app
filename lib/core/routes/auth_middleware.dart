import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../features/auth/controllers/auth_controller.dart';
import '../../features/auth/models/auth_state.dart';
import 'app_routes.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  int? get priority => 1;

  @override
  RouteSettings? redirect(String? route) {
    final auth = Get.find<AuthController>();

    // ⏳ bootstrap devam ederken hiçbir yere atma
    if (auth.state.value == AuthState.unknown) {
      return null;
    }

    // 🔐 login değilse login’e at
    if (!auth.isAuthenticated) {
      return const RouteSettings(name: AppRoutes.login);
    }

    return null;
  }
}
