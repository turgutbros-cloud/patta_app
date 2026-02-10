import 'package:get/get.dart';
import 'package:patta_shop/core/api/api_client.dart';
import 'package:patta_shop/core/api/api_endpoints.dart';

class NotificationsController extends GetxController {
  final isLoading = true.obs;

  /// category -> channel -> bool
  /// channel: fcm | email
  final prefs = <String, Map<String, bool>>{}.obs;

  @override
  void onInit() {
    super.onInit();
    fetchPreferences();
  }

  /// Backend’den prefs çek
  Future<void> fetchPreferences() async {
    try {
      isLoading.value = true;

      final res = await ApiClient.dio.get(
        ApiEndpoints.getPreferences,
      );

      prefs.clear();

      for (final p in res.data) {
        prefs[p['category']] = {
          'fcm': p['fcmEnabled'] ?? false,
          'email': p['emailEnabled'] ?? false,
        };
      }

      prefs.refresh();
    } catch (e) {
      Get.snackbar('Hata', 'Bildirim tercihleri alınamadı');
    } finally {
      isLoading.value = false;
    }
  }

  /// Toggle değişince backend + frontend
  Future<void> toggle({
    required String category,
    required String channel, // fcm | email
    required bool value,
  }) async {
    final prevValue = prefs[category]?[channel] ?? false;

    prefs[category]?[channel] = value;
    prefs.refresh();

    try {
      await ApiClient.dio.put(
        ApiEndpoints.updatePreferences(category),
        data: {
          channel == 'fcm' ? 'fcmEnabled' : 'emailEnabled': value,
        },
      );
    } catch (e) {
      // rollback
      prefs[category]?[channel] = prevValue;
      prefs.refresh();
      Get.snackbar('Hata', 'Tercih güncellenemedi');
    }
  }
}
