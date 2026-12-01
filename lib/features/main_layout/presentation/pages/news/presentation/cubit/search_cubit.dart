import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news/features/main_layout/presentation/pages/news/domain/usecases/search_articles_usecase.dart';
import 'package:news/features/main_layout/presentation/pages/news/presentation/cubit/search_state.dart';

@injectable
class SearchCubit extends Cubit<SearchState> {
  final SearchArticlesUseCase _searchArticlesUseCase;
  Timer? _debounce;
  String _lastQuery = '';

  SearchCubit(this._searchArticlesUseCase) : super(const SearchInitial());

  void search(String rawQuery, {bool debounce = true}) {
    final query = rawQuery.trim();
    _debounce?.cancel();

    if (query.isEmpty) {
      _lastQuery = '';
      emit(const SearchInitial());
      return;
    }

    if (query == _lastQuery && (state is SearchLoaded || state is SearchLoading)) {
      return;
    }

    if (debounce) {
      _debounce = Timer(const Duration(milliseconds: 400), () {
        _performSearch(query);
      });
    } else {
      _performSearch(query);
    }
  }

  Future<void> _performSearch(String query) async {
    _lastQuery = query;
    emit(const SearchLoading());
    final result = await _searchArticlesUseCase(query);
    if (isClosed) return;
    result.fold(
      onFailure: (failure) => emit(SearchError(failure.message)),
      onSuccess: (articles) => emit(SearchLoaded(articles)),
    );
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
