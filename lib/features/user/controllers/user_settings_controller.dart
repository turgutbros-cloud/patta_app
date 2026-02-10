import 'package:get/get.dart';
import '../services/user_settings_service.dart';

class UserSettingsController extends GetxController {
  final UserSettingsService _service = UserSettingsService();

  final RxBool isDarkTheme = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchTheme();
  }

  Future<void> fetchTheme() async {
    try {
      final theme = await _service.getTheme();
      isDarkTheme.value = theme == 'dark';
    } catch (e) {
      print('❌ Theme fetch error: $e');
    }
  }

  Future<void> toggleTheme(bool value) async {
    isDarkTheme.value = value;

    try {
      await _service.updateTheme(value ? 'dark' : 'light');
    } catch (e) {
      print('❌ Theme update error: $e');
    }
  }
}
