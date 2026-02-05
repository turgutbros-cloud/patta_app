import 'package:get/get.dart';
import 'app_routes.dart';
import '../../features/home/screens/home_screen.dart';
import '../../features/home/controllers/home_controller.dart';
import 'package:patta_shop/features/shop/screens/shop_screen.dart';

class AppPages {
  static final routes = [
    // Home
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => HomeController());
      }),
      transition: Transition.fadeIn,
    ),

    // Shop
    GetPage(
      name: AppRoutes.shop, // 🔥 burayı düzelt
      page: () => const ShopScreen(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),

    // TODO: Add more routes as we build them
  ];
}
