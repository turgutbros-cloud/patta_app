import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patta_shop/core/api/api_client.dart';
import 'package:patta_shop/core/routes/app_routes.dart';

class VerifyEmailWorkerScreen extends StatefulWidget {
  const VerifyEmailWorkerScreen({super.key});

  @override
  State<VerifyEmailWorkerScreen> createState() =>
      _VerifyEmailWorkerScreenState();
}

class _VerifyEmailWorkerScreenState extends State<VerifyEmailWorkerScreen> {
  @override
  void initState() {
    super.initState();
    _verify();
  }

  Future<void> _verify() async {
    final token = Get.parameters['token'];

    if (token == null) {
      Get.offAllNamed(
        AppRoutes.verifyEmailResult,
        arguments: {
          'success': false,
          'message': 'Geçersiz doğrulama linki',
        },
      );
      return;
    }

    try {
      await ApiClient.dio.get(
        '/users/verify-email',
        queryParameters: {'token': token},
      );

      Get.offAllNamed(
        AppRoutes.verifyEmailResult,
        arguments: {
          'success': true,
          'message': 'E-posta adresin başarıyla doğrulandı.',
        },
      );
    } catch (e) {
      Get.offAllNamed(
        AppRoutes.verifyEmailResult,
        arguments: {
          'success': false,
          'message': 'Doğrulama başarısız veya link süresi dolmuş.',
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
