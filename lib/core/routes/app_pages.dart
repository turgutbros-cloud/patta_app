import 'package:get/get.dart';
import 'app_routes.dart';
import 'auth_middleware.dart';
import 'package:flutter/material.dart'; // <<< Bunu ekle, yoksa Scaffold, Text vs bulunamaz

import '../../features/home/screens/home_screen.dart';
import '../../features/shop/screens/shop_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/splash_screen.dart';


import '../../features/home/controllers/home_controller.dart';
import '../../features/user/screens/user_screen.dart';
import '../../features/user/screens/profile_photo_edit_screen.dart';
import '../../features/user/screens/orders_screen.dart';
import '../../features/user/screens/order_detail_screen.dart';
import '../../features/user/screens/addresses_screen.dart';
import '../../features/user/models/address_model.dart';
import '../../features/user/screens/address_edit_screen.dart';
import '../../features/user/screens/favorites_screen.dart';
import '../../features/user/controllers/user_controller.dart';

import '../../features/products/screens/product_detail_screen.dart';
import '../../features/user/screens/user_settings_screen.dart';
import '../../features/user/screens/user_profile_screen.dart';
import '../../features/user/screens/user_security_screen.dart';
import '../../features/user/screens/change_password_screen.dart';
import '../../features/user/screens/change_email_screen.dart';
import '../../features/user/controllers/change_email_controller.dart';
import '../../features/user/screens/email_verify_result_screen.dart';
import '../../features/user/screens/verify_email_worker_screen.dart';
import '../../features/user/screens/notifications_screen.dart';



class AppPages {
  static final routes = [

    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
    ),

    /// PUBLIC
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => HomeController());
      }),
    ),

    GetPage(
      name: AppRoutes.login,
      page: () => const LoginScreen(),
    ),

    /// PROTECTED
    GetPage(
      name: AppRoutes.shop,
      page: () => const ShopScreen(),
    ),


    GetPage(
      name: AppRoutes.productDetail,
      page: () {
        final slug = Get.parameters['slug'];
        final id = Get.parameters['id'];

        if ((slug == null || slug.isEmpty) && (id == null || id.isEmpty)) {
          return const Scaffold(
            body: Center(child: Text('Product not found')),
          );
        }

        return ProductDetailScreen(
          productId: id,
          slug: slug,
        );
      },
    ),




    GetPage(
      name: AppRoutes.profile,
      page: () => const UserScreen(),
      middlewares: [AuthMiddleware()], // isteğe bağlı
    ),

    GetPage(
      name: AppRoutes.profilePhotoEdit,
      page: () => const ProfilePhotoEditScreen(),
    ),

    GetPage(
      name: '/orders',
      page: () => const OrdersScreen(),
      middlewares: [AuthMiddleware()],
    ),

    GetPage(
      name: '/orders/:id',
      page: () {
        final id = int.parse(Get.parameters['id']!);
        return OrderDetailScreen(orderId: id);
      },
      middlewares: [AuthMiddleware()],
    ),


    GetPage(
      name: '/addresses',
      page: () => const AddressesScreen(),
      middlewares: [AuthMiddleware()],
    ),

    GetPage(
      name: '/addresses/edit',
      page: () {
        // Düzenleme sayfası, Get.arguments ile adres objesini alacak
        final address = Get.arguments as AddressModel;
        return AddressEditScreen(address: address);
      },
      middlewares: [AuthMiddleware()],
    ),

    GetPage(
      name: AppRoutes.favorites,
      page: () {
        final userController = Get.find<UserController>();
        final userId = userController.user.value?.id ?? '';
        return FavoritesScreen(userId: userId);
      },
      middlewares: [AuthMiddleware()],
    ),

    GetPage(
      name: '/user/settings',
      page: () => const UserSettingsScreen(),
      middlewares: [AuthMiddleware()],
    ),

    GetPage(
      name: '/user/profile',
      page: () => const UserProfileScreen(),
      middlewares: [AuthMiddleware()],
    ),

    GetPage(
      name: '/user/security',
      page: () => const UserSecurityScreen(),
      middlewares: [AuthMiddleware()],
    ),

    GetPage(
      name: '/user/change-password',
      page: () => const ChangePasswordScreen(),
      middlewares: [AuthMiddleware()],
    ),


    GetPage(
      name: AppRoutes.changeEmail,
      page: () => const ChangeEmailScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ChangeEmailController>(
              () => ChangeEmailController(),
        );
      }),
      middlewares: [AuthMiddleware()],
    ),


    GetPage(
      name: AppRoutes.verifyEmail,
      page: () => const VerifyEmailWorkerScreen(),
    ),


    GetPage(
      name: AppRoutes.verifyEmailResult,
      page: () => const EmailVerifyResultScreen(),
    ),


    GetPage(
      name: AppRoutes.notifications,
      page: () => const NotificationsScreen(),
      middlewares: [AuthMiddleware()],
    ),


  ];
}
