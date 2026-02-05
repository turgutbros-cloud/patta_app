import 'slide_item_model.dart';

class SliderResponseModel {
  final String id;
  final String title;
  final bool isActive;
  final List<SlideItemModel> slides;

  SliderResponseModel({
    required this.id,
    required this.title,
    required this.isActive,
    required this.slides,
  });

  factory SliderResponseModel.fromJson(Map<String, dynamic> json) {
    return SliderResponseModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      isActive: json['isActive'] ?? true,
      slides: (json['slides'] as List? ?? [])
          .map((e) => SlideItemModel.fromJson(e))
          .toList(),
    );
  }
}
