// lib/shared/models/menu_response_model.dart
import 'menu_item_model.dart';

class MenuResponseModel {
  final String id;
  final String name;
  final String type;
  final List<MenuItemModel> items;

  MenuResponseModel({
    required this.id,
    required this.name,
    required this.type,
    required this.items,
  });

  factory MenuResponseModel.fromJson(Map<String, dynamic> json) {
    return MenuResponseModel(
      id: json['id'],
      name: json['name'],
      type: json['type'],
      items: (json['items'] as List)
          .map((e) => MenuItemModel.fromJson(e))
          .toList(),
    );
  }
}
