import 'package:injectable/injectable.dart';
import 'package:news/core/result/result.dart';
import 'package:news/features/main_layout/presentation/pages/news/domain/entities/article_entity.dart';
import 'package:news/features/main_layout/presentation/pages/news/domain/repositories/news_repository.dart';

@lazySingleton
class GetArticlesUseCase {
  final NewsRepository _repository;

  const GetArticlesUseCase(this._repository);

  Future<Result<List<ArticleEntity>>> call(String sourceId) {
    return _repository.getArticlesBySource(sourceId);
  }
}
