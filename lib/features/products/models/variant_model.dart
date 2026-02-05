class VariantModel {
  final int id;
  final String sku;
  final double price;
  final double? discountPrice;
  final int stock;
  final String slug;
  final String title;
  final List<VariantAttribute> attributes;
  final List<VariantImage> images;

  VariantModel({
    required this.id,
    required this.sku,
    required this.price,
    this.discountPrice,
    required this.stock,
    required this.slug,
    required this.title,
    this.attributes = const [],
    this.images = const [],
  });

  factory VariantModel.fromJson(Map<String, dynamic> json) {
    int parseInt(dynamic value) {
      if (value == null) return 0;
      if (value is int) return value;
      if (value is double) return value.toInt();
      if (value is String) return int.tryParse(value) ?? 0;
      return 0;
    }

    double parseDouble(dynamic value) {
      if (value == null) return 0.0;
      if (value is double) return value;
      if (value is int) return value.toDouble();
      if (value is String) return double.tryParse(value) ?? 0.0;
      return 0.0;
    }

    return VariantModel(
      id: parseInt(json['id']),
      sku: json['sku']?.toString() ?? '',
      price: parseDouble(json['price']),
      discountPrice: json['discountPrice'] != null
          ? parseDouble(json['discountPrice'])
          : null,
      stock: parseInt(json['stock']),
      slug: json['slug']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      attributes: (json['attributes'] as List<dynamic>? ?? [])
          .map((attr) => VariantAttribute.fromJson(attr))
          .toList(),
      images: (json['images'] as List<dynamic>? ?? [])
          .map((img) => VariantImage.fromJson(img))
          .toList(),
    );
  }

  VariantAttribute? get colorAttribute {
    for (final attr in attributes) {
      if (attr.option?.name.toLowerCase() == 'color') {
        return attr;
      }
    }
    return null;
  }

  String? get mainImageUrl => images.isNotEmpty ? images.first.url : null;
  String? get colorValue => colorAttribute?.optionValue?.value;
  String? get colorHex => colorAttribute?.optionValue?.colorCode;
}

class VariantAttribute {
  final int id;
  final int variantId;
  final int optionId;
  final VariantOption? option;
  final int optionValueId;
  final VariantOptionValue? optionValue;

  VariantAttribute({
    required this.id,
    required this.variantId,
    required this.optionId,
    this.option,
    required this.optionValueId,
    this.optionValue,
  });

  factory VariantAttribute.fromJson(Map<String, dynamic> json) {
    int parseInt(dynamic value) {
      if (value == null) return 0;
      if (value is int) return value;
      if (value is double) return value.toInt();
      if (value is String) return int.tryParse(value) ?? 0;
      return 0;
    }

    return VariantAttribute(
      id: parseInt(json['id']),
      variantId: parseInt(json['variantId']),
      optionId: parseInt(json['optionId']),
      option: json['option'] != null
          ? VariantOption.fromJson(json['option'])
          : null,
      optionValueId: parseInt(json['optionValueId']),
      optionValue: json['optionValue'] != null
          ? VariantOptionValue.fromJson(json['optionValue'])
          : null,
    );
  }
}

class VariantOption {
  final int id;
  final String name;

  VariantOption({required this.id, required this.name});

  factory VariantOption.fromJson(Map<String, dynamic> json) {
    int parseInt(dynamic value) {
      if (value == null) return 0;
      if (value is int) return value;
      if (value is double) return value.toInt();
      if (value is String) return int.tryParse(value) ?? 0;
      return 0;
    }

    return VariantOption(
      id: parseInt(json['id']),
      name: json['name']?.toString() ?? '',
    );
  }
}

class VariantOptionValue {
  final int id;
  final int optionId;
  final String value;
  final String? colorCode;

  VariantOptionValue({
    required this.id,
    required this.optionId,
    required this.value,
    this.colorCode,
  });

  factory VariantOptionValue.fromJson(Map<String, dynamic> json) {
    int parseInt(dynamic value) {
      if (value == null) return 0;
      if (value is int) return value;
      if (value is double) return value.toInt();
      if (value is String) return int.tryParse(value) ?? 0;
      return 0;
    }

    return VariantOptionValue(
      id: parseInt(json['id']),
      optionId: parseInt(json['optionId']),
      value: json['value']?.toString() ?? '',
      colorCode: json['colorCode']?.toString(),
    );
  }
}

class VariantImage {
  final int id;
  final String url;
  final String? altText;
  final String type;
  final int order;

  VariantImage({
    required this.id,
    required this.url,
    this.altText,
    required this.type,
    required this.order,
  });

  factory VariantImage.fromJson(Map<String, dynamic> json) {
    int parseInt(dynamic value) {
      if (value == null) return 0;
      if (value is int) return value;
      if (value is double) return value.toInt();
      if (value is String) return int.tryParse(value) ?? 0;
      return 0;
    }

    return VariantImage(
      id: parseInt(json['id']),
      url: json['url']?.toString() ?? '',
      altText: json['altText']?.toString(),
      type: json['type']?.toString() ?? 'variant',
      order: parseInt(json['order']),
    );
  }
}
