import 'package:patta_shop/core/api/api_client.dart';
import 'package:patta_shop/core/api/api_endpoints.dart';

class UserProfileService {

  Future<Map<String, dynamic>> getProfile() async {
    final response = await ApiClient.dio.get(ApiEndpoints.getProfile);

    if (response.statusCode == 200) {
      return response.data;
    }

    throw Exception('Profil bilgileri alınamadı');
  }

  Future<void> updateProfile({
    required String firstName,
    required String lastName,
    required String phone,
  }) async {
    final response = await ApiClient.dio.put(
      ApiEndpoints.updateProfile,
      data: {
        'firstName': firstName,
        'lastName': lastName,
        'phoneNumber': phone,
      },
    );

    if (response.statusCode != 200) {
      throw Exception('Profil güncellenemedi');
    }
  }

}
