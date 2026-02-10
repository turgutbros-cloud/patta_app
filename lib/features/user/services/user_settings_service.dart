import 'package:patta_shop/core/api/api_client.dart';
import 'package:patta_shop/core/api/api_endpoints.dart';

class UserSettingsService {

  Future<String> getTheme() async {
    final response = await ApiClient.dio.get(ApiEndpoints.getTheme);

    if (response.statusCode == 200) {
      return response.data['theme']; // backend: { theme: "dark" }
    }

    throw Exception('Failed to fetch theme');
  }

  Future<void> updateTheme(String theme) async {
    final response = await ApiClient.dio.put(
      ApiEndpoints.updateTheme,
      data: {'theme': theme},
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to update theme');
    }
  }
}
