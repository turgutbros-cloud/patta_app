import 'package:get/get.dart';

class NavigationHelper {
  /// Redirect user after login/register
  /// Eğer redirectTo verilmişse oraya, yoksa defaultRoute'a gönderir
  static void redirectAfterAuth({String? redirectTo, String defaultRoute = '/'}) {
    if (redirectTo != null && redirectTo.isNotEmpty) {
      Get.offAllNamed(redirectTo);
    } else {
      Get.offAllNamed(defaultRoute);
    }
  }

  /// Sayfa geçişi, optional arguments ile
  static void navigateTo(String routeName, {Map<String, dynamic>? arguments}) {
    Get.toNamed(routeName, arguments: arguments);
  }

  /// Replace current page
  static void replaceWith(String routeName, {Map<String, dynamic>? arguments}) {
    Get.offNamed(routeName, arguments: arguments);
  }
}
