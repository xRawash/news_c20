import 'package:news/features/main_layout/presentation/pages/news/domain/entities/article_entity.dart';

class ArticleModel extends ArticleEntity {
  const ArticleModel({
    super.sourceId,
    super.sourceName,
    super.author,
    required super.title,
    super.description,
    super.url,
    super.urlToImage,
    super.publishedAt,
    super.content,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    final sourceMap = json['source'] as Map<String, dynamic>?;
    return ArticleModel(
      sourceId: sourceMap?['id']?.toString(),
      sourceName: sourceMap?['name'] as String?,
      author: json['author'] as String?,
      title: (json['title'] ?? '').toString(),
      description: json['description'] as String?,
      url: json['url'] as String?,
      urlToImage: json['urlToImage'] as String?,
      publishedAt: json['publishedAt'] as String?,
      content: json['content'] as String?,
    );
  }
}
