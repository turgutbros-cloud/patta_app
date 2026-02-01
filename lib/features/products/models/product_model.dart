class ProductModel {
  final String id;
  final String name;
  final String slug;
  final String? description;
  final double price;
  final double? compareAtPrice;
  final String? primaryImage;
  final List<String> images;
  final bool isActive;
  final int stockQuantity;
  final String? categoryId;
  final DateTime createdAt;
  final DateTime updatedAt;

  ProductModel({
    required this.id,
    required this.name,
    required this.slug,
    this.description,
    required this.price,
    this.compareAtPrice,
    this.primaryImage,
    this.images = const [],
    this.isActive = true,
    this.stockQuantity = 0,
    this.categoryId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
      description: json['description'],
      price: _parsePrice(json['price']),
      compareAtPrice: _parsePrice(json['compareAtPrice']),
      primaryImage: json['primaryImage'],
      images: _parseImages(json['images']),
      isActive: json['isActive'] ?? true,
      stockQuantity: json['stockQuantity'] ?? 0,
      categoryId: json['categoryId']?.toString(),
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(json['updatedAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'description': description,
      'price': price,
      'compareAtPrice': compareAtPrice,
      'primaryImage': primaryImage,
      'images': images,
      'isActive': isActive,
      'stockQuantity': stockQuantity,
      'categoryId': categoryId,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  // Helper: Parse price from dynamic type
  static double _parsePrice(dynamic price) {
    if (price == null) return 0.0;
    if (price is double) return price;
    if (price is int) return price.toDouble();
    if (price is String) return double.tryParse(price) ?? 0.0;
    return 0.0;
  }

  // Helper: Parse images array
  static List<String> _parseImages(dynamic images) {
    if (images == null) return [];
    if (images is List) {
      return images.map((e) => e.toString()).toList();
    }
    return [];
  }

  // Getters
  bool get hasDiscount => compareAtPrice != null && compareAtPrice! > price;
  double get discountPercentage {
    if (!hasDiscount) return 0;
    return ((compareAtPrice! - price) / compareAtPrice!) * 100;
  }

  String get displayPrice => '€${price.toStringAsFixed(2)}';
  String? get displayComparePrice => compareAtPrice != null 
      ? '€${compareAtPrice!.toStringAsFixed(2)}' 
      : null;

  bool get isInStock => stockQuantity > 0;
}
