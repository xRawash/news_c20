import 'package:injectable/injectable.dart';
import 'package:news/core/error/exceptions.dart';
import 'package:news/core/error/failures.dart';
import 'package:news/core/result/result.dart';
import 'package:news/features/main_layout/presentation/pages/news/data/datasources/news_remote_data_source.dart';
import 'package:news/features/main_layout/presentation/pages/news/domain/entities/article_entity.dart';
import 'package:news/features/main_layout/presentation/pages/news/domain/entities/source_entity.dart';
import 'package:news/features/main_layout/presentation/pages/news/domain/repositories/news_repository.dart';

@LazySingleton(as: NewsRepository)
class NewsRepositoryImpl implements NewsRepository {
  final NewsRemoteDataSource _remoteDataSource;

  const NewsRepositoryImpl(this._remoteDataSource);

  @override
  Future<Result<List<SourceEntity>>> getSources(String categoryId) {
    return _guard(() => _remoteDataSource.getSources(categoryId));
  }

  @override
  Future<Result<List<ArticleEntity>>> getArticlesBySource(String sourceId) {
    return _guard(() => _remoteDataSource.getArticlesBySource(sourceId));
  }

  @override
  Future<Result<List<ArticleEntity>>> searchArticles(String query) {
    return _guard(() => _remoteDataSource.searchArticles(query));
  }

  Future<Result<T>> _guard<T>(Future<T> Function() action) async {
    try {
      final result = await action();
      return Success(result);
    } on ServerException catch (e) {
      return FailureResult(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return FailureResult(NetworkFailure(e.message));
    } catch (_) {
      return const FailureResult(UnexpectedFailure());
    }
  }
}
