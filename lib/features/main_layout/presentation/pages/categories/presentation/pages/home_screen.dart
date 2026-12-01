import 'package:flutter/material.dart';
import 'package:news/features/main_layout/presentation/pages/categories/domain/entities/category_entity.dart';
import 'package:news/features/main_layout/presentation/pages/categories/presentation/utils/category_localization_ext.dart';
import 'package:news/features/main_layout/presentation/pages/categories/presentation/widgets/category_item.dart';
import 'package:news/l10n/app_localizations.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onCategoryClicked});

  final void Function(CategoryEntity category) onCategoryClicked;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final categories = CategoryEntity.categories;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            localizations.goodMorning,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) {
                final category = categories[index];
                return CategoryItem(
                  title: category.localizedName(context),
                  categoryImage: category.imagePath,
                  index: index,
                  onTap: () => onCategoryClicked(category),
                );
              },
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemCount: categories.length,
            ),
          ),
        ],
      ),
    );
  }
}
