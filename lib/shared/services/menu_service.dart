// lib/shared/services/menu_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/menu_response_model.dart';
import 'package:patta_shop/core/api/api_endpoints.dart';

class MenuService {
  static Future<MenuResponseModel> getHeaderMenu() async {
    final response = await http.get(
      Uri.parse(ApiEndpoints.getMenus(type: 'header')),
      headers: {
        'accept': '*/*',
      },
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return MenuResponseModel.fromJson(data.first);
    } else {
      throw Exception('Menu yüklenemedi');
    }
  }
}
