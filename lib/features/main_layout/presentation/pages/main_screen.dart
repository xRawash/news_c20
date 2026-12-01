import 'package:flutter/material.dart';
import 'package:news/features/main_layout/presentation/pages/categories/domain/entities/category_entity.dart';
import 'package:news/features/main_layout/presentation/pages/categories/presentation/pages/home_screen.dart';
import 'package:news/features/main_layout/presentation/pages/categories/presentation/utils/category_localization_ext.dart';
import 'package:news/features/main_layout/presentation/widgets/custom_drawer.dart';
import 'package:news/features/main_layout/presentation/pages/news/presentation/pages/news_screen.dart';
import 'package:news/features/main_layout/presentation/pages/news/presentation/widgets/news_search_delegate.dart';
import 'package:news/l10n/app_localizations.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  CategoryEntity? selectedCategory;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final appBarTitle = selectedCategory == null
        ? localizations.home
        : selectedCategory!.localizedName(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(appBarTitle),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              showSearch(context: context, delegate: NewsSearchDelegate());
            },
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      drawer: CustomDrawer(onGoToHomeClicked: onGoToHomeClicked),
      body: selectedCategory == null
          ? HomeScreen(onCategoryClicked: onCategoryClicked)
          : NewsScreen(selectedCategory: selectedCategory!),
    );
  }

  void onGoToHomeClicked() {
    Navigator.pop(context);
    setState(() {
      selectedCategory = null;
    });
  }

  void onCategoryClicked(CategoryEntity category) {
    setState(() {
      selectedCategory = category;
    });
  }
}
