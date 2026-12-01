import 'package:flutter/widgets.dart';
import 'package:news/features/main_layout/presentation/pages/categories/domain/entities/category_entity.dart';
import 'package:news/l10n/app_localizations.dart';

extension CategoryLocalizationExt on CategoryEntity {
  String localizedName(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    switch (id) {
      case 'general':
        return localizations.general;
      case 'business':
        return localizations.business;
      case 'sports':
        return localizations.sports;
      case 'technology':
        return localizations.technology;
      case 'entertainment':
        return localizations.entertainment;
      case 'health':
        return localizations.health;
      case 'science':
        return localizations.science;
      default:
        return id;
    }
  }
}
