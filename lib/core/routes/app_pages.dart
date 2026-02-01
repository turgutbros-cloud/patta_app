import 'package:get/get.dart';
import 'app_routes.dart';
import '../../features/home/screens/home_screen.dart';
import '../../features/home/controllers/home_controller.dart';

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
    
    // TODO: Add more routes as we build them
  ];
}
