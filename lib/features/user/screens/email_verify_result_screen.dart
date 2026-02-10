import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EmailVerifyResultScreen extends StatelessWidget {
  const EmailVerifyResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map<String, dynamic>?;

    final bool success = args?['success'] == true;
    final String message = args?['message'] ??
        (success
            ? 'E-posta adresin başarıyla doğrulandı.'
            : 'E-posta doğrulanamadı.');

    return Scaffold(
      appBar: AppBar(
        title: const Text('E-posta Doğrulama'),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              success ? Icons.check_circle_outline : Icons.error_outline,
              size: 96,
              color: success ? Colors.green : Colors.red,
            ),
            const SizedBox(height: 24),
            Text(
              success ? 'Başarılı' : 'Başarısız',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Get.offAllNamed('/profile');
                },
                child: const Text('Profile Dön'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
