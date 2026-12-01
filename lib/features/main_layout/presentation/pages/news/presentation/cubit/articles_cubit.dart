import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news/features/main_layout/presentation/pages/news/domain/usecases/get_articles_usecase.dart';
import 'package:news/features/main_layout/presentation/pages/news/presentation/cubit/articles_state.dart';

@injectable
class ArticlesCubit extends Cubit<ArticlesState> {
  final GetArticlesUseCase _getArticlesUseCase;

  ArticlesCubit(this._getArticlesUseCase) : super(const ArticlesInitial());

  Future<void> loadArticles(String sourceId) async {
    emit(const ArticlesLoading());
    final result = await _getArticlesUseCase(sourceId);
    result.fold(
      onFailure: (failure) => emit(ArticlesError(failure.message)),
      onSuccess: (articles) => emit(ArticlesLoaded(articles)),
    );
  }
}
