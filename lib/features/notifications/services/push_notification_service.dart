import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import 'package:patta_shop/core/api/api_client.dart';
import 'package:patta_shop/core/api/api_endpoints.dart';
import 'package:patta_shop/features/auth/controllers/auth_controller.dart';

class PushNotificationService extends GetxService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  String? _currentToken;

  /// APP START
  Future<void> init() async {
    /// 1️⃣ Permission
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus != AuthorizationStatus.authorized) {
      print('❌ Notification permission denied');
      return;
    }

    print('✅ Notification permission granted');

    /// 2️⃣ Token al (AMA BACKEND’E GÖNDERME)
    await _fetchTokenOnly();

    /// 3️⃣ Token refresh
    _messaging.onTokenRefresh.listen((token) async {
      print('🔄 FCM token refreshed: $token');
      _currentToken = token;

      if (_isLoggedIn) {
        await registerTokenWithBackend();
      }
    });


    /// 4️⃣ Foreground message
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('📩 Foreground message');
      print('Title: ${message.notification?.title}');
      print('Body: ${message.notification?.body}');
      print('Data: ${message.data}');
    });

    /// 5️⃣ Background click
    FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationClick);

    /// 6️⃣ Terminated click
    final initialMessage = await _messaging.getInitialMessage();
    if (initialMessage != null) {
      _handleNotificationClick(initialMessage);
    }
  }

  /// SADECE TOKEN AL
  Future<void> _fetchTokenOnly() async {
    try {
      if (GetPlatform.isIOS) {
        final apns = await _messaging.getAPNSToken();
        print('🍏 APNS Token: $apns');
      }

      _currentToken = await _messaging.getToken();
      print('📱 FCM Token ready: $_currentToken');
    } catch (e) {
      print('❌ Token fetch error: $e');
    }
  }

  /// ✅ LOGIN SONRASI ÇAĞRILACAK
  Future<void> registerTokenWithBackend() async {
    if (_currentToken == null) {
      print('⚠️ No FCM token to register');
      return;
    }

    try {
      await ApiClient.dio.post(
        ApiEndpoints.subscribeFcm,
        data: {
          'token': _currentToken,
          'platform': GetPlatform.isIOS ? 'ios' : 'android',
        },
      );

      print('✅ FCM token registered to backend');
    } catch (e) {
      print('❌ Backend register error: $e');
    }
  }

  /// LOGOUT
  Future<void> clearToken() async {
    await _messaging.deleteToken();
    _currentToken = null;
    print('🧹 FCM token cleared');
  }

  bool get _isLoggedIn {
    if (!Get.isRegistered<AuthController>()) return false;
    return Get.find<AuthController>().isAuthenticated;
  }


  void _handleNotificationClick(RemoteMessage message) {
    final route = message.data['route'];
    if (route != null && route.isNotEmpty) {
      Get.toNamed(route);
    }
  }
}

