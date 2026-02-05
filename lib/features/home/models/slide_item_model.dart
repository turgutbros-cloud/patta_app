class SlideItemModel {
  final String image;
  final String? text;
  final String? link;
  final int order;

  SlideItemModel({
    required this.image,
    this.text,
    this.link,
    this.order = 0,
  });

  factory SlideItemModel.fromJson(Map<String, dynamic> json) {
    return SlideItemModel(
      image: json['image'] ?? '',
      text: json['text'],
      link: json['link'],
      order: json['order'] ?? 0,
    );
  }
}
