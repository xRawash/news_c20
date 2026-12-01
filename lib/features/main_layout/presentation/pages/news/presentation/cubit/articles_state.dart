import 'package:equatable/equatable.dart';
import 'package:news/features/main_layout/presentation/pages/news/domain/entities/article_entity.dart';

sealed class ArticlesState extends Equatable {
  const ArticlesState();

  @override
  List<Object?> get props => [];
}

final class ArticlesInitial extends ArticlesState {
  const ArticlesInitial();
}

final class ArticlesLoading extends ArticlesState {
  const ArticlesLoading();
}

final class ArticlesLoaded extends ArticlesState {
  final List<ArticleEntity> articles;

  const ArticlesLoaded(this.articles);

  @override
  List<Object?> get props => [articles];
}

final class ArticlesError extends ArticlesState {
  final String message;

  const ArticlesError(this.message);

  @override
  List<Object?> get props => [message];
}
