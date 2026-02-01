import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'app.dart';
import 'core/api/api_client.dart';

Future<void> main() async {
  // Ensure Flutter bindings are initialized
  WidgetsFlutterBinding.ensureInitialized();
  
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
  
  // Global error handling
  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.presentError(details);
    _showGlobalError(details.exception, details.stack);
  };
  
  // Run app in error zone
  runZonedGuarded(() async {
    print('🚀 ====== PATTA SHOP STARTING ======');
    
    // Initialize API Client (must be first!)
    ApiClient.init();
    print('✅ API Client initialized');
    
    // Run the app
    runApp(const App());
    
  }, (error, stack) {
    _showGlobalError(error, stack);
  });
}

/// Global error handler - Show snackbar for unhandled errors
void _showGlobalError(Object error, StackTrace? stack) {
  debugPrint('💥 GLOBAL ERROR: $error');
  debugPrint('📌 STACKTRACE:\n$stack');
  
  // Show user-friendly error message
  if (Get.isRegistered<GetMaterialController>()) {
    Get.snackbar(
      'Error',
      error.toString(),
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red.shade700,
      colorText: Colors.white,
      duration: const Duration(seconds: 5),
      margin: const EdgeInsets.all(12),
    );
  }
}
