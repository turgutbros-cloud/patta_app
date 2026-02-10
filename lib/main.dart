import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:firebase_core/firebase_core.dart';

import 'app.dart';
import 'core/api/api_client.dart';
import 'features/auth/controllers/auth_controller.dart';
import 'features/user/controllers/user_controller.dart';
import 'features/notifications/services/push_notification_service.dart';
import 'firebase_options.dart';

Future<void> main() async {
  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();

    /// API
    ApiClient.init();

    /// Firebase
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    /// Storage
    await GetStorage.init();

    /// Push service (SADECE init)
    final pushService =
    Get.put(PushNotificationService(), permanent: true);
    await pushService.init();

    /// Controllers
    Get.put(AuthController(), permanent: true);
    Get.put(UserController(), permanent: true);

    /// UI config
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    runApp(const App());
  }, (error, stack) {
    debugPrint('💥 GLOBAL ERROR: $error');
    debugPrint('$stack');
  });
}
