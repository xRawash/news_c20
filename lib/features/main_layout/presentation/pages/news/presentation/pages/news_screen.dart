import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/core/di/injection_container.dart';
import 'package:news/features/main_layout/presentation/pages/categories/domain/entities/category_entity.dart';
import 'package:news/features/main_layout/presentation/pages/news/presentation/cubit/articles_cubit.dart';
import 'package:news/features/main_layout/presentation/pages/news/presentation/cubit/articles_state.dart';
import 'package:news/features/main_layout/presentation/pages/news/presentation/cubit/sources_cubit.dart';
import 'package:news/features/main_layout/presentation/pages/news/presentation/cubit/sources_state.dart';
import 'package:news/features/main_layout/presentation/pages/news/presentation/widgets/article_bottom_sheet.dart';
import 'package:news/features/main_layout/presentation/pages/news/presentation/widgets/article_item.dart';
import 'package:news/features/main_layout/presentation/pages/news/presentation/widgets/custom_tab_bar.dart';

class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key, required this.selectedCategory});

  final CategoryEntity selectedCategory;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      key: ValueKey(selectedCategory.id),
      providers: [
        BlocProvider(
          create: (_) => sl<SourcesCubit>()..loadSources(selectedCategory.id),
        ),
        BlocProvider(
          create: (_) => sl<ArticlesCubit>(),
        ),
      ],
      child: _NewsScreenBody(categoryId: selectedCategory.id),
    );
  }
}

class _NewsScreenBody extends StatelessWidget {
  const _NewsScreenBody({required this.categoryId});

  final String categoryId;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: BlocConsumer<SourcesCubit, SourcesState>(
        listener: (context, state) {
          if (state is SourcesLoaded && state.selectedSource != null) {
            context
                .read<ArticlesCubit>()
                .loadArticles(state.selectedSource!.id);
          }
        },
        builder: (context, sourcesState) {
          return switch (sourcesState) {
            SourcesInitial() || SourcesLoading() => const Center(
                child: CircularProgressIndicator(),
              ),
            SourcesError(:final message) => Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(message, textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () =>
                          context.read<SourcesCubit>().loadSources(categoryId),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            SourcesLoaded(:final sources, :final selectedIndex) =>
              sources.isEmpty
                  ? const Center(child: Text('No sources found'))
                  : Column(
                      children: [
                        CustomTabBar(
                          sources: sources,
                          selectedIndex: selectedIndex,
                          onSourceSelected: (index) =>
                              context.read<SourcesCubit>().selectSource(index),
                        ),
                        const SizedBox(height: 16),
                        Expanded(
                          child: BlocBuilder<ArticlesCubit, ArticlesState>(
                            builder: (context, articlesState) {
                              return switch (articlesState) {
                                ArticlesInitial() || ArticlesLoading() =>
                                  const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                ArticlesError(:final message) => Center(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          message,
                                          textAlign: TextAlign.center,
                                        ),
                                        const SizedBox(height: 12),
                                        ElevatedButton(
                                          onPressed: () {
                                            final source =
                                                sourcesState.selectedSource;
                                            if (source != null) {
                                              context
                                                  .read<ArticlesCubit>()
                                                  .loadArticles(source.id);
                                            }
                                          },
                                          child: const Text('Retry'),
                                        ),
                                      ],
                                    ),
                                  ),
                                ArticlesLoaded(:final articles) =>
                                  articles.isEmpty
                                      ? const Center(
                                          child: Text('No articles found'),
                                        )
                                      : ListView.separated(
                                          itemCount: articles.length,
                                          separatorBuilder: (_, _) =>
                                              const SizedBox(height: 16),
                                          itemBuilder: (context, index) {
                                            final article = articles[index];
                                            return ArticleItem(
                                              article: article,
                                              onTap: () =>
                                                  ArticleBottomSheet.show(
                                                context,
                                                article,
                                              ),
                                            );
                                          },
                                        ),
                              };
                            },
                          ),
                        ),
                      ],
                    ),
          };
        },
      ),
    );
  }
}
