class ApiEndpoints {
  static const String baseUrl = 'http://192.168.1.125:4000';

  // ================= SETTINGS =================
  static const String settings = '$baseUrl/settings';

  // ================= AUTH =================
  static const String login = '$baseUrl/auth/login';
  static const String register = '$baseUrl/auth/register';
  static const String refresh = '$baseUrl/auth/refresh';
  static const String logout = '$baseUrl/auth/logout';
  static const String validate = '$baseUrl/auth/validate';
  static const String verifyEmail = '$baseUrl/auth/verify-email';
  static const String googleLogin = '$baseUrl/auth/google-login';
  static const String facebookLogin = '$baseUrl/auth/facebook-login';

  // ================= MENUS =================
  static String getMenus({required String type}) =>
      '$baseUrl/menus?type=$type';



  // ================= USER =================
  static const String getProfile = '$baseUrl/users/me/profile';
  static const String updateProfile = '$baseUrl/users/me/profile';
  static const String uploadAvatar = '$baseUrl/users/me/avatar';
  static const String changePassword = '$baseUrl/users/change-password';
  static const String getTheme = '$baseUrl/users/me/theme';
  static const String updateTheme = '$baseUrl/users/me/theme';
  static const String verifyUserEmail = '$baseUrl/users/verify-email';

  // ================= USER ADDRESSES =================
  static const String getAddresses = '$baseUrl/users/me/addresses';
  static const String addAddress = '$baseUrl/users/me/addresses';
  static String updateAddress(int id) => '$baseUrl/users/me/addresses/$id';
  static String deleteAddress(int id) => '$baseUrl/users/me/addresses/$id';

  // ================= NOTIFICATIONS =================
  static const String notificationsBase = '$baseUrl/notifications';

  static const String getPreferences = '$notificationsBase/preferences';
  static String updatePreferences(String category) => '$notificationsBase/preferences/$category';
  static const String subscribeWebPush = '$notificationsBase/subscribe/webpush';
  static const String subscribeFcm = '$notificationsBase/subscribe/fcm';
  static const String userNotifications = '$notificationsBase/user';
  static String markAsRead(String id) => '$notificationsBase/$id/read';
  static const String markAllAsRead = '$notificationsBase/read-all';
  static String deleteNotification(String id) => '$notificationsBase/$id';
  static const String deleteAllNotifications = '$notificationsBase';
  static const String checkDevice = '$notificationsBase/devices/check';
  static String unregisterDevice(String id) => '$notificationsBase/devices/$id';



  // ================= PRODUCTS =================
  static const String getProducts = '$baseUrl/products';
  static String getProductBySlug(String slug) => '$baseUrl/products/slug/$slug';
  static String getProductById(String id) => '$baseUrl/products/$id';
  static String getProductOptions(String id) => '$baseUrl/products/$id/options';

  // ================= VARIANTS =================
  static String getProductVariants(String productId) => '$baseUrl/products/$productId/variants';
  static String patchProductVariants(String productId) => '$baseUrl/products/$productId/variants';
  static String patchProductVariantById(String productId, String variantId) =>
      '$baseUrl/products/$productId/variants/$variantId';
  static String deleteProductVariant(String productId, String variantId) =>
      '$baseUrl/products/$productId/variants/$variantId';

  // ================= VARIANT ATTRIBUTES =================
  static const String postVariantAttribute = '$baseUrl/variant-attributes';
  static String getVariantAttributes(String variantId) => '$baseUrl/variant-attributes/variant/$variantId';
  static String patchVariantAttribute(String id) => '$baseUrl/variant-attributes/$id';
  static String deleteVariantAttribute(String id) => '$baseUrl/variant-attributes/$id';

  // ================= OPTIONS =================
  static const String postOption = '$baseUrl/options';
  static const String getOptions = '$baseUrl/options';
  static String getOptionById(String id) => '$baseUrl/options/$id';
  static String putOption(String id) => '$baseUrl/options/$id';
  static String deleteOption(String id) => '$baseUrl/options/$id';

  // ================= OPTION VALUES =================
  static const String postOptionValue = '$baseUrl/option-values';
  static String getOptionValuesByOptionId(String optionId) => '$baseUrl/option-values/option/$optionId';
  static String patchOptionValue(String id) => '$baseUrl/option-values/$id';
  static String deleteOptionValue(String id) => '$baseUrl/option-values/$id';

  // ================= CART =================
  static const String cart = '$baseUrl/cart';
  static const String cartItems = '$baseUrl/cart/items';

  // ================= FAVORITES =================
  static String getFavorites(String userId) => '$baseUrl/favorites/$userId';
  static String addFavorite(String userId, String productId) =>
      '$baseUrl/favorites/$userId/$productId';
  static String removeFavorite(String userId, String productId) =>
      '$baseUrl/favorites/$userId/$productId';

  // ================= PRODUCT CATEGORIES =================
  static const String productCategories = '$baseUrl/product-categories';

  // ================= PAYMENTS =================
  static String get payments => '$baseUrl/payments';
  static String get payment3dsCallback => '$baseUrl/payments/3ds-callback';
  static String verifyPayment(String paymentId) => '$baseUrl/payments/verify/$paymentId';

  // ================= ORDERS =================
  static String get orders => '$baseUrl/orders';
  static String get myOrders => '$baseUrl/orders/my-orders';
  static String createOrder = '$baseUrl/orders';
  static String orderById(String id) => '$baseUrl/orders/$id';

  // ================= SLIDERS =================
  static const String getSliders = '$baseUrl/sliders';
  static String getSliderById(String id) => '$baseUrl/sliders/$id';
}
