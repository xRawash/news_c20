import 'package:equatable/equatable.dart';
import 'package:news/features/main_layout/presentation/pages/news/domain/entities/article_entity.dart';

sealed class SearchState extends Equatable {
  const SearchState();

  @override
  List<Object?> get props => [];
}

final class SearchInitial extends SearchState {
  const SearchInitial();
}

final class SearchLoading extends SearchState {
  const SearchLoading();
}

final class SearchLoaded extends SearchState {
  final List<ArticleEntity> articles;

  const SearchLoaded(this.articles);

  @override
  List<Object?> get props => [articles];
}

final class SearchError extends SearchState {
  final String message;

  const SearchError(this.message);

  @override
  List<Object?> get props => [message];
}
