import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news/features/main_layout/presentation/pages/news/domain/usecases/get_sources_usecase.dart';
import 'package:news/features/main_layout/presentation/pages/news/presentation/cubit/sources_state.dart';

@injectable
class SourcesCubit extends Cubit<SourcesState> {
  final GetSourcesUseCase _getSourcesUseCase;

  SourcesCubit(this._getSourcesUseCase) : super(const SourcesInitial());

  Future<void> loadSources(String categoryId) async {
    emit(const SourcesLoading());
    final result = await _getSourcesUseCase(categoryId);
    result.fold(
      onFailure: (failure) => emit(SourcesError(failure.message)),
      onSuccess: (sources) => emit(SourcesLoaded(sources: sources)),
    );
  }

  void selectSource(int index) {
    final current = state;
    if (current is SourcesLoaded &&
        index >= 0 &&
        index < current.sources.length &&
        index != current.selectedIndex) {
      emit(current.copyWith(selectedIndex: index));
    }
  }
}
