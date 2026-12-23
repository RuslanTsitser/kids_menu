import 'package:flutter/widgets.dart';

import '../../features/menu/state_manager/recipe.dart';
import '../../features/profile/state_manager/child_profile.dart';
import '../../l10n/app_localizations.dart';

export '../../l10n/app_localizations.dart';

extension L10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

extension MealL10n on Meal {
  String title(AppLocalizations l10n) => switch (this) {
    Meal.breakfast => l10n.breakfast,
    Meal.lunch => l10n.lunch,
    Meal.snack => l10n.snack,
    Meal.dinner => l10n.dinner,
  };
}

extension AllergenL10n on Allergen {
  String title(AppLocalizations l10n) => switch (this) {
    Allergen.milk => l10n.allergenMilk,
    Allergen.eggs => l10n.allergenEggs,
    Allergen.gluten => l10n.allergenGluten,
    Allergen.nuts => l10n.allergenNuts,
    Allergen.fish => l10n.allergenFish,
  };
}

extension IngredientL10n on Ingredient {
  String localizedName(BuildContext context) =>
      Localizations.localeOf(context).languageCode == 'en' ? nameEn : name;

  String localizedAmount(AppLocalizations l10n) =>
      '$amount ${localizedUnit(l10n, unit)}';
}

extension RecipeL10n on Recipe {
  String localizedTitle(BuildContext context) =>
      Localizations.localeOf(context).languageCode == 'en' ? titleEn : title;

  List<String> localizedSteps(BuildContext context) =>
      Localizations.localeOf(context).languageCode == 'en' ? stepsEn : steps;
}

String localizedUnit(AppLocalizations l10n, String unit) => switch (unit) {
  'г' => l10n.unitG,
  'мл' => l10n.unitMl,
  'шт' => l10n.unitPcs,
  _ => unit,
};

String localizedDay(AppLocalizations l10n, int index) => switch (index) {
  0 => l10n.dayMon,
  1 => l10n.dayTue,
  2 => l10n.dayWed,
  3 => l10n.dayThu,
  4 => l10n.dayFri,
  5 => l10n.daySat,
  _ => l10n.daySun,
};
