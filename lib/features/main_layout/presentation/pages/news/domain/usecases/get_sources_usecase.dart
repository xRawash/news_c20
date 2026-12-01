import 'package:injectable/injectable.dart';
import 'package:news/core/result/result.dart';
import 'package:news/features/main_layout/presentation/pages/news/domain/entities/source_entity.dart';
import 'package:news/features/main_layout/presentation/pages/news/domain/repositories/news_repository.dart';

@lazySingleton
class GetSourcesUseCase {
  final NewsRepository _repository;

  const GetSourcesUseCase(this._repository);

  Future<Result<List<SourceEntity>>> call(String categoryId) {
    return _repository.getSources(categoryId);
  }
}
