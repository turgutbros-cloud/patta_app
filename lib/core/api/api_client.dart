import 'package:dio/dio.dart';
import 'package:get/get.dart' as getx;
import 'package:get_storage/get_storage.dart';
import 'api_endpoints.dart';

class ApiClient {
  static late Dio _dio;
  static final GetStorage _storage = GetStorage();
  
  static Dio get dio => _dio;

  /// Initialize API Client
  static void init() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        headers: {'Content-Type': 'application/json'},
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
      ),
    );

    // Add interceptors
    _dio.interceptors.add(_LogInterceptor());
    _dio.interceptors.add(_AuthInterceptor());

    print('✅ ApiClient initialized');
  }

  /// Set authentication token
  static void setToken(String token) {
    _dio.options.headers['Authorization'] = 'Bearer $token';
    print('🔑 Token set');
  }

  /// Clear authentication token
  static void clearToken() {
    _dio.options.headers.remove('Authorization');
    print('🔓 Token cleared');
  }

  /// Get current token
  static String? getToken() {
    final header = _dio.options.headers['Authorization'];
    if (header != null && header.toString().startsWith('Bearer ')) {
      return header.toString().substring(7);
    }
    return null;
  }
}

// ==================== LOG INTERCEPTOR ====================
class _LogInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    print('🌐 [${options.method}] ${options.path}');
    if (options.data != null) {
      print('📤 Body: ${options.data}');
    }
    return handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    print('✅ [${response.statusCode}] ${response.requestOptions.path}');
    return handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    print('❌ [${err.response?.statusCode}] ${err.requestOptions.path}');
    print('   Error: ${err.message}');
    if (err.response?.data != null) {
      print('   Response: ${err.response?.data}');
    }
    return handler.next(err);
  }
}

// ==================== AUTH INTERCEPTOR ====================
class _AuthInterceptor extends Interceptor {
  final GetStorage _storage = GetStorage();
  static const _tokenKey = 'ACCESS_TOKEN';
  static const _refreshTokenKey = 'REFRESH_TOKEN';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    // Add token to header if available
    final token = _storage.read(_tokenKey);
    if (token != null && !options.headers.containsKey('Authorization')) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    return handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // Handle 401 Unauthorized - Try to refresh token
    if (err.response?.statusCode == 401) {
      print('🔐 401 Unauthorized - Attempting token refresh...');

      final refreshToken = _storage.read(_refreshTokenKey);
      if (refreshToken != null && refreshToken.isNotEmpty) {
        try {
          // Refresh the token
          final newTokens = await _refreshAccessToken(refreshToken);

          // Save new tokens
          _storage.write(_tokenKey, newTokens['access_token']);
          if (newTokens['refresh_token'] != null) {
            _storage.write(_refreshTokenKey, newTokens['refresh_token']);
          }

          // Update ApiClient token
          ApiClient.setToken(newTokens['access_token']);

          // Retry the failed request with new token
          final retryOptions = err.requestOptions;
          retryOptions.headers['Authorization'] = 'Bearer ${newTokens['access_token']}';

          print('🔄 Retrying request with new token...');
          final retryResponse = await ApiClient.dio.fetch(retryOptions);
          return handler.resolve(retryResponse);

        } catch (refreshError) {
          print('❌ Token refresh failed: $refreshError');
          _forceLogout();
          return handler.reject(err);
        }
      } else {
        print('⚠️ No refresh token available, logging out...');
        _forceLogout();
        return handler.reject(err);
      }
    }

    return handler.next(err);
  }

  /// Refresh access token using refresh token
  Future<Map<String, dynamic>> _refreshAccessToken(String refreshToken) async {
    final response = await Dio(BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      headers: {'Content-Type': 'application/json'},
    )).post(
      ApiEndpoints.refresh,
      data: {'refresh_token': refreshToken},
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return response.data as Map<String, dynamic>;
    } else {
      throw Exception('Token refresh failed: ${response.statusCode}');
    }
  }

  /// Force logout and redirect to login
  void _forceLogout() {
    print('🚪 Force logout...');
    
    _storage.remove(_tokenKey);
    _storage.remove(_refreshTokenKey);
    _storage.remove('userId');
    
    ApiClient.clearToken();
    
    // Navigate to login using GetX
    if (getx.Get.isRegistered<getx.GetMaterialController>()) {
      getx.Get.offAllNamed('/login');
    }
  }
}
