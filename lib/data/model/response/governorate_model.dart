class GovernorateModel {
  final String id;
  final String title;
  final String titleEn;

  // final String description;
// final String descriptionEn;

  GovernorateModel({
    required this.id,
    required this.title,
    required this.titleEn,
  });

  factory GovernorateModel.fromJson(Map<String, dynamic> json) {
    return GovernorateModel(
      id: json['id'],
      title: json['title'],
      titleEn: json['titleEN'],
    );
  }
}
