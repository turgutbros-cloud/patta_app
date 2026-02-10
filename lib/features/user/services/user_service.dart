import 'package:patta_shop/core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';
import '../models/user_model.dart';

class UserService {
  // 👤 Get Profile
  Future<UserModel?> getProfile() async {
    try {
      final response = await ApiClient.dio.get('/users/me/profile');
      print('🌐 Backend profile response: ${response.data}'); // 🔥 burayı ekle
      return UserModel.fromJson(response.data);
    } catch (e) {
      print('❌ getProfile error: $e');
      return null;
    }
  }

}
