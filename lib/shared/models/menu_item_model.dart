// lib/shared/models/menu_item_model.dart
class MenuItemModel {
  final String id;
  final String title;
  final String href;
  final String type;
  final String? linkedId;
  final String? parentId;
  final int order;

  MenuItemModel({
    required this.id,
    required this.title,
    required this.href,
    required this.type,
    this.linkedId,
    this.parentId,
    required this.order,
  });

  factory MenuItemModel.fromJson(Map<String, dynamic> json) {
    return MenuItemModel(
      id: json['id'],
      title: json['title'],
      href: json['href'],
      type: json['type'],
      linkedId: json['linkedId'],
      parentId: json['parentId'],
      order: json['order'],
    );
  }
}
