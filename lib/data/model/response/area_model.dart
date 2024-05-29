import 'package:equatable/equatable.dart';

class AreaModel extends Equatable {
  final String id;
  final String? governorateId;
  final String title;
  final String? titleEn;

  // final String description;
  // final String descriptionEn;

  AreaModel({
    required this.id,
    required this.governorateId,
    required this.title,
    required this.titleEn,
  });

  factory AreaModel.fromJson(Map<String, dynamic> json) {
    return AreaModel(
      id: json['id'],
      governorateId: json['gov_id'],
      title: json['title'] ?? 'Unknown',
      titleEn: json['titleEN'],
    );
  }

  @override
  List<Object?> get props => [id, governorateId, title, titleEn];
}
