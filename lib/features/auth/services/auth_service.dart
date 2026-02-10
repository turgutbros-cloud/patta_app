import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';
import '../../../core/api/api_endpoints.dart';
import 'package:patta_shop/core/constants/storage_keys.dart';

class AuthService {
  final GetStorage storage = GetStorage();

  // Login
  Future<bool> login(String email, String password) async {
    final url = Uri.parse(ApiEndpoints.login);

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      );

      print('Login response code: ${response.statusCode}');
      print('Login response body: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);

        // Token ve user bilgilerini kaydet
        storage.write(StorageKeys.accessToken, data['access_token']);
        storage.write(StorageKeys.refreshToken, data['refresh_token']);

        await storage.write('user', jsonEncode(data));

        return true;
      } else {
        print('Login failed: ${response.body}');
        return false;
      }
    } catch (e) {
      print('Login error: $e');
      return false;
    }
  }

  // Logout
  Future<void> logout() async {
    final url = Uri.parse(ApiEndpoints.logout);
    try {
      await http.post(url);
      await storage.remove('access_token');
      await storage.remove('refresh_token');
      await storage.remove('user');
    } catch (e) {
      print('Logout error: $e');
    }
  }
}
