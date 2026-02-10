import 'package:patta_shop/core/api/api_client.dart';
import 'package:patta_shop/core/api/api_endpoints.dart';

class ChangePasswordService {
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final response = await ApiClient.dio.patch(
      '/users/change-password',
      data: {
        'oldPassword': currentPassword,
        'newPassword': newPassword,
      },
    );


    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Şifre değiştirilemedi');
    }
  }
}
