// lib/data/models/option_model.dart
class OptionModel {
  final String id;
  final String name;
  final String? description;
  final List<String> criteriaOptions;
  final int intersections;
  final List<OptionValueModel> values; // ✅ BU SATIRI EKLE

  OptionModel({
    required this.id,
    required this.name,
    this.description,
    this.criteriaOptions = const [],
    this.intersections = 0,
    this.values = const [], // ✅ Default değer
  });

  factory OptionModel.fromJson(Map<String, dynamic> json) {
    return OptionModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString(),
      criteriaOptions: (json['criteriaOptions'] as List<dynamic>?)
          ?.map((item) => item.toString())
          .toList() ?? [],
      intersections: (json['intersections'] as int?) ?? 0,
      values: [], // API'den gelmez, boş bırak
    );
  }
}

class OptionValueModel {
  final String id;
  final String optionId;
  final String value;
  final String? colorCode;
  final int displayOrder;

  OptionValueModel({
    required this.id,
    required this.optionId,
    required this.value,
    this.colorCode,
    this.displayOrder = 0,
  });

  factory OptionValueModel.fromJson(Map<String, dynamic> json) {
    return OptionValueModel(
      id: json['id']?.toString() ?? '',
      optionId: json['optionId']?.toString() ?? '',
      value: json['value']?.toString() ?? '',
      colorCode: json['colorCode']?.toString(),
      displayOrder: (json['displayOrder'] as int?) ?? 0,
    );
  }
}