import 'package:news/core/result/result.dart';
import 'package:news/features/main_layout/presentation/pages/news/domain/entities/article_entity.dart';
import 'package:news/features/main_layout/presentation/pages/news/domain/entities/source_entity.dart';

abstract class NewsRepository {
  Future<Result<List<SourceEntity>>> getSources(String categoryId);

  Future<Result<List<ArticleEntity>>> getArticlesBySource(String sourceId);

  Future<Result<List<ArticleEntity>>> searchArticles(String query);
}
