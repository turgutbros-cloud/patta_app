import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'app.dart';
import 'core/api/api_client.dart';

Future<void> main() async {
  // ⚠️ Burası runZonedGuarded içinde olmalı
  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized(); // ✅ burada olmalı

    // Initialize GetStorage
    await GetStorage.init();

    // Set system UI overlay style
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    // Set preferred orientations
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    // Initialize API Client
    ApiClient.init();

    // Run the app
    runApp(const App());
  }, (error, stack) {
    debugPrint('💥 GLOBAL ERROR: $error');
    debugPrint('$stack');
    // Snackbar burada güvenli değil, app henüz başlamadı
  });
}
