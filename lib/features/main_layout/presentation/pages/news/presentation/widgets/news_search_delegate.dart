import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/core/di/injection_container.dart';
import 'package:news/features/main_layout/presentation/pages/news/presentation/cubit/search_cubit.dart';
import 'package:news/features/main_layout/presentation/pages/news/presentation/cubit/search_state.dart';
import 'package:news/features/main_layout/presentation/pages/news/presentation/widgets/article_bottom_sheet.dart';
import 'package:news/features/main_layout/presentation/pages/news/presentation/widgets/article_item.dart';

class NewsSearchDelegate extends SearchDelegate<String> {
  NewsSearchDelegate({SearchCubit? searchCubit})
      : _searchCubit = searchCubit ?? sl<SearchCubit>();

  final SearchCubit _searchCubit;

  @override
  ThemeData appBarTheme(BuildContext context) {
    final theme = Theme.of(context);
    return theme.copyWith(
      inputDecorationTheme: InputDecorationTheme(
        border: InputBorder.none,
        hintStyle: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey),
      ),
    );
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = '';
          _searchCubit.search('', debounce: false);
        },
        icon: const Icon(Icons.clear),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () => close(context, ''),
      icon: const Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    _searchCubit.search(query, debounce: false);
    return _buildSearchBody(
      emptyPrompt: 'Enter what you want to search about',
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    _searchCubit.search(query, debounce: true);
    return _buildSearchBody(
      emptyPrompt: 'Type keywords to search news...',
    );
  }

  Widget _buildSearchBody({required String emptyPrompt}) {
    return BlocBuilder<SearchCubit, SearchState>(
      bloc: _searchCubit,
      builder: (context, state) {
        return switch (state) {
          SearchInitial() => Center(child: Text(emptyPrompt)),
          SearchLoading() => const Center(child: CircularProgressIndicator()),
          SearchError(:final message) => Center(
              child: Text(message, textAlign: TextAlign.center),
            ),
          SearchLoaded(:final articles) => articles.isEmpty
              ? const Center(child: Text('No articles found'))
              : ListView.separated(
                  padding: const EdgeInsets.all(8),
                  itemCount: articles.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final article = articles[index];
                    return ArticleItem(
                      article: article,
                      onTap: () => ArticleBottomSheet.show(context, article),
                    );
                  },
                ),
        };
      },
    );
  }

  @override
  void dispose() {
    _searchCubit.close();
    super.dispose();
  }
}
