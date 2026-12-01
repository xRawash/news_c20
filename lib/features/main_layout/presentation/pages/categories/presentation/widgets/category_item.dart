import 'package:flutter/material.dart';
import 'package:news/core/colors_manager.dart';
import 'package:news/l10n/app_localizations.dart';
import 'package:news/providers/config_provider.dart';
import 'package:provider/provider.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({
    super.key,
    required this.title,
    required this.categoryImage,
    required this.index,
    required this.onTap,
  });

  final String categoryImage;
  final String title;
  final int index;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final configProvider = Provider.of<ConfigProvider>(context);
    final localizations = AppLocalizations.of(context)!;
    final isEven = index.isEven;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        width: 363,
        height: 199,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: configProvider.isDark ? ColorsManager.white : ColorsManager.black,
        ),
        child: Row(
          textDirection: isEven ? TextDirection.ltr : TextDirection.rtl,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.asset(
                  categoryImage,
                  height: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 24),
            Padding(
              padding: isEven
                  ? const EdgeInsets.only(right: 16.0)
                  : const EdgeInsets.only(left: 16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.displayLarge,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(84),
                      color: Colors.grey,
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 9,
                          ),
                          child: Text(
                            localizations.viewAll,
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10000),
                            color: configProvider.isDark
                                ? ColorsManager.black
                                : ColorsManager.white,
                          ),
                          child: Icon(
                            Icons.arrow_forward_ios_rounded,
                            color: configProvider.isDark
                                ? ColorsManager.white
                                : ColorsManager.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
