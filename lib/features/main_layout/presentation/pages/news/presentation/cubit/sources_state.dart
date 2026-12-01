import 'package:equatable/equatable.dart';
import 'package:news/features/main_layout/presentation/pages/news/domain/entities/source_entity.dart';

sealed class SourcesState extends Equatable {
  const SourcesState();

  @override
  List<Object?> get props => [];
}

final class SourcesInitial extends SourcesState {
  const SourcesInitial();
}

final class SourcesLoading extends SourcesState {
  const SourcesLoading();
}

final class SourcesLoaded extends SourcesState {
  final List<SourceEntity> sources;
  final int selectedIndex;

  const SourcesLoaded({
    required this.sources,
    this.selectedIndex = 0,
  });

  SourceEntity? get selectedSource =>
      sources.isNotEmpty && selectedIndex < sources.length
          ? sources[selectedIndex]
          : null;

  SourcesLoaded copyWith({
    List<SourceEntity>? sources,
    int? selectedIndex,
  }) {
    return SourcesLoaded(
      sources: sources ?? this.sources,
      selectedIndex: selectedIndex ?? this.selectedIndex,
    );
  }

  @override
  List<Object?> get props => [sources, selectedIndex];
}

final class SourcesError extends SourcesState {
  final String message;

  const SourcesError(this.message);

  @override
  List<Object?> get props => [message];
}
