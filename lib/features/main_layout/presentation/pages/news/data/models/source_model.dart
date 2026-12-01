import 'package:news/features/main_layout/presentation/pages/news/domain/entities/source_entity.dart';

class SourceModel extends SourceEntity {
  const SourceModel({
    required super.id,
    required super.name,
    super.description,
    super.url,
    super.category,
    super.language,
    super.country,
  });

  factory SourceModel.fromJson(Map<String, dynamic> json) {
    return SourceModel(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      description: json['description'] as String?,
      url: json['url'] as String?,
      category: json['category'] as String?,
      language: json['language'] as String?,
      country: json['country'] as String?,
    );
  }
}
