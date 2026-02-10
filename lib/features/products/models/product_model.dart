import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'variant_model.dart';
import 'option_model.dart';


class ProductModel {
  final String id;
  final String slug;
  final String name;
  final String brand;
  final double price;
  final double? discount;
  final double? discountPrice;
  final String imageUrl;
  final String? description;
  final bool inStock;
  final int stock;
  final List<String> images;
  final List<ProductOptionModel> options;
  final List<VariantModel> variants;
  final double averageRating;
  final int reviewCount;
  final String? brandLogo;

  ProductOptionModel? selectedVariant;

  ProductModel({
    required this.id,
    required this.slug,
    required this.name,
    required this.brand,
    required this.price,
    this.discount,
    this.discountPrice,
    required this.imageUrl,
    this.description,
    this.inStock = true,
    this.stock = 0,
    this.images = const [],
    this.options = const [],
    this.variants = const [],
    this.averageRating = 0,
    this.reviewCount = 0,
    this.brandLogo,
    this.selectedVariant,
  });

  // ----------------------------
  // copyWith metodu
  // ----------------------------
  ProductModel copyWith({
    String? id,
    String? slug,
    String? name,
    String? brand,
    double? price,
    double? discount,
    double? discountPrice,
    String? imageUrl,
    String? description,
    bool? inStock,
    int? stock,
    List<String>? images,
    List<ProductOptionModel>? options,
    List<VariantModel>? variants,
    double? averageRating,
    int? reviewCount,
    String? brandLogo,
    ProductOptionModel? selectedVariant,
  }) {
    return ProductModel(
      id: id ?? this.id,
      slug: slug ?? this.slug,
      name: name ?? this.name,
      brand: brand ?? this.brand,
      price: price ?? this.price,
      discount: discount ?? this.discount,
      discountPrice: discountPrice ?? this.discountPrice,
      imageUrl: imageUrl ?? this.imageUrl,
      description: description ?? this.description,
      inStock: inStock ?? this.inStock,
      stock: stock ?? this.stock,
      images: images ?? this.images,
      options: options ?? this.options,
      variants: variants ?? this.variants,
      averageRating: averageRating ?? this.averageRating,
      reviewCount: reviewCount ?? this.reviewCount,
      brandLogo: brandLogo ?? this.brandLogo,
      selectedVariant: selectedVariant ?? this.selectedVariant,
    );
  }



  // ============================
  // UI helpers (API dışı)
  // ============================

  String get primaryImage => imageUrl;

  bool get hasDiscount =>
      discountPrice != null &&
          discountPrice! > 0 &&
          discountPrice! < price;

  double get discountPercentage => discount ?? 0;

  String get displayPrice =>
      hasDiscount
          ? '₺${discountPrice!.toStringAsFixed(2)}'
          : '₺${price.toStringAsFixed(2)}';

  String? get displayComparePrice =>
      hasDiscount ? '₺${price.toStringAsFixed(2)}' : null;




  // ----------------------------
  // JSON parse
  // ----------------------------
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    print('🔄 ProductModel.fromJson parsing...');

    final String id = json['id']?.toString() ?? '';
    final String slug = json['slug']?.toString() ?? id;
    final String name = json['title']?.toString() ??
        json['name']?.toString() ??
        'Unknown Product';

    // Brand parsing
    String productBrand = 'Unknown Brand';
    if (json['brand'] != null && json['brand'].toString().isNotEmpty) {
      productBrand = json['brand'].toString();
    } else if (json['categories'] is List &&
        (json['categories'] as List).isNotEmpty) {
      final firstCategory = json['categories'][0];
      if (firstCategory is Map && firstCategory['name'] != null) {
        productBrand = firstCategory['name'].toString();
      }
    }

    // Price parsing
    double parsePrice(dynamic value) {
      if (value == null) return 0.0;
      if (value is double) return value;
      if (value is int) return value.toDouble();
      if (value is String) return double.tryParse(value) ?? 0.0;
      return 0.0;
    }

    double price = parsePrice(json['price']);
    double? discountPrice = json['discountPrice'] != null
        ? parsePrice(json['discountPrice'])
        : null;

    double? discount;
    if (discountPrice != null && price > 0) {
      discount = ((price - discountPrice) / price * 100).roundToDouble();
    }

    // Images
    String imageUrl = '';
    List<String> images = [];

    if (json['images'] != null && json['images'] is List) {
      for (var img in (json['images'] as List)) {
        if (img is Map && img['url'] != null) {
          var url = img['url'].toString();

// localhost için platforma göre düzelt
          if (url.contains('localhost')) {
            if (defaultTargetPlatform == TargetPlatform.android) {
              url = url.replaceAll('localhost', '10.0.2.2');
            } else {
              url = url.replaceAll('localhost', '192.168.1.125'); // iOS veya gerçek cihaz
            }
          }
          images.add(url);

        }
      }
      if (images.isNotEmpty) {
        imageUrl = images.first;
      }
    }

    if (images.isEmpty) {
      imageUrl = 'assets/images/placeholder.png';
      images = [imageUrl];
    }


    final bool inStock = (json['stock'] ?? 0) > 0;
    final int stock = (json['stock'] is int
        ? json['stock']
        : int.tryParse(json['stock']?.toString() ?? '0')) ?? 0;
    final String? description = json['description']?.toString();
    final double averageRating = (json['averageRating'] ?? 0).toDouble();
    final int reviewCount = json['reviewCount'] ?? 0;
    final String? brandLogo = json['brandLogo']?.toString();

    // Options - API'den direkt gelmeyebilir
    List<ProductOptionModel> options = [];

    // Variants
    List<VariantModel> variants = [];
    if (json['variants'] != null && json['variants'] is List) {
      try {
        variants = (json['variants'] as List)
            .map((v) => VariantModel.fromJson(v))
            .toList();
        print('✅ Successfully parsed ${variants.length} variants');

        // ⚠️ Variantlardan options oluştur
        final Map<String, ProductOptionModel> optionsMap = {};

        for (final variant in variants) {
          for (final attr in variant.attributes) {
            if (attr.option != null && attr.optionValue != null) {
              final key = '${attr.option!.id}_${attr.optionValue!.id}';
              if (!optionsMap.containsKey(key)) {
                optionsMap[key] = ProductOptionModel(
                  id: attr.id.toString(),
                  variantId: variant.id.toString(),
                  optionId: attr.optionId.toString(),
                  option: OptionModel(
                    id: attr.option!.id.toString(),
                    name: attr.option!.name,
                  ),
                  optionValueId: attr.optionValueId.toString(),
                  optionValue: OptionValueModel(
                    id: attr.optionValue!.id.toString(),
                    optionId: attr.optionId.toString(),
                    value: attr.optionValue!.value,
                    colorCode: attr.optionValue!.colorCode,
                  ),
                );
              }
            }
          }
        }

        options = optionsMap.values.toList();
      } catch (e, stackTrace) {
        print('❌ ERROR parsing variants: $e');
        print('❌ Stack trace: $stackTrace');
      }
    }

    return ProductModel(
      id: id,
      slug: slug,
      name: name,
      brand: productBrand,
      price: price,
      discount: discount,
      discountPrice: discountPrice,
      imageUrl: imageUrl,
      images: images,
      description: description,
      inStock: inStock,
      stock: stock,
      averageRating: averageRating,
      reviewCount: reviewCount,
      brandLogo: brandLogo,
      options: options,
      variants: variants,
    );
  }
}

// ----------------------------
// ProductOptionModel
// ----------------------------
class ProductOptionModel {
  final String id;
  final String variantId;
  final String optionId;
  final OptionModel option;
  final String optionValueId;
  final OptionValueModel optionValue;

  ProductOptionModel({
    required this.id,
    required this.variantId,
    required this.optionId,
    required this.option,
    required this.optionValueId,
    required this.optionValue,
  });

  String get name => option.name;
  String get value => optionValue.value;
  String? get colorCode => optionValue.colorCode;
}


extension ProductModelHelpers on ProductModel {
  String get brandName => brand;              // UI eski isimle bakıyor
  double get finalPrice => discountPrice ?? price;
}
