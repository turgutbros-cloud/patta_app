import 'package:patta_shop/core/api/api_client.dart';
import 'package:patta_shop/core/api/api_endpoints.dart';

class UserSecurityService {
  Future<void> changeEmail(String email) async {
    await ApiClient.dio.patch(
      ApiEndpoints.updateProfile,
      data: {
        'email': email,
      },
    );
  }
}
