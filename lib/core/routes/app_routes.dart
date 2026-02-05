class AppRoutes {
  // Home
  static const String home = '/';
  static const String search = '/search';

  static const String shop = '/shop';
  
  // Auth
  static const String login = '/login';
  static const String register = '/register';
  
  // Products
  static const String products = '/products';
  static const String productDetail = '/product/:slug';
  static const String productById = '/product-by-id/:id';
  
  // Cart & Checkout
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  
  // User
  static const String profile = '/profile';
  static const String orders = '/orders';
  static const String favorites = '/favorites';
  static const String settings = '/settings';
  static const String addresses = '/addresses';
  
  // Helper methods
  static String productDetailRoute(String slug) => '/product/$slug';
  static String productByIdRoute(String id) => '/product-by-id/$id';
}
