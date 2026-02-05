class CategoryModel {
  final String id;
  final String name;
  final String image;
  final String? parentId;
  final bool isFeatured;
  final List<CategoryModel> children;

  CategoryModel({
    required this.id,
    required this.name,
    required this.image,
    this.parentId,
    this.isFeatured = false,
    this.children = const [],
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    // parentId backend’de sayısal olabilir
    String? parentId;
    if (json['parent'] == null) {
      parentId = null;
    } else if (json['parent'] is int) {
      parentId = json['parent'].toString();
    } else if (json['parent'] is Map) {
      parentId = json['parent']['id']?.toString();
    }

    // children parse
    List<CategoryModel> children = [];
    if (json['children'] != null && json['children'] is List) {
      children = (json['children'] as List)
          .map((c) => CategoryModel.fromJson(c))
          .toList();
    }

    return CategoryModel(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      image: '',
      parentId: parentId,
      children: children,
    );
  }
}
