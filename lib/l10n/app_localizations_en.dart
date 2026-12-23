// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Kids Menu';

  @override
  String get navMenu => 'Menu';

  @override
  String get navShopping => 'Shopping';

  @override
  String get navChild => 'Child';

  @override
  String get menuWeek => 'Weekly menu';

  @override
  String menuForName(String name) {
    return 'Menu: $name';
  }

  @override
  String get dayMon => 'Mon';

  @override
  String get dayTue => 'Tue';

  @override
  String get dayWed => 'Wed';

  @override
  String get dayThu => 'Thu';

  @override
  String get dayFri => 'Fri';

  @override
  String get daySat => 'Sat';

  @override
  String get daySun => 'Sun';

  @override
  String get breakfast => 'Breakfast';

  @override
  String get lunch => 'Lunch';

  @override
  String get snack => 'Snack';

  @override
  String get dinner => 'Dinner';

  @override
  String get noMatchingDishes => 'No matching dishes — check restrictions';

  @override
  String get swapDish => 'Swap dish';

  @override
  String mealMinutes(String meal, int minutes) {
    return '$meal · $minutes min';
  }

  @override
  String recipeMeta(int minutes, int age) {
    return '$minutes min · from age $age';
  }

  @override
  String get ingredients => 'Ingredients';

  @override
  String get cooking => 'Method';

  @override
  String get takePhoto => 'Photograph the dish';

  @override
  String get retakePhoto => 'Retake';

  @override
  String get dishPhoto => 'Dish photo';

  @override
  String get cameraUnavailable =>
      'Camera unavailable. Check permission in settings.';

  @override
  String get shutter => 'Capture';

  @override
  String get childName => 'Name';

  @override
  String ageLabel(int age) {
    return 'Age: $age';
  }

  @override
  String get allergens => 'Allergens';

  @override
  String get allergensHint => 'Dishes with these stay out of the menu';

  @override
  String get allergenMilk => 'Milk';

  @override
  String get allergenEggs => 'Eggs';

  @override
  String get allergenGluten => 'Gluten';

  @override
  String get allergenNuts => 'Nuts';

  @override
  String get allergenFish => 'Fish';

  @override
  String get excludedLabel => 'Also avoid';

  @override
  String get excludedHint => 'For example: salmon, pumpkin';

  @override
  String get disclaimer => 'Teaching example, not medical advice.';

  @override
  String get language => 'Language';

  @override
  String get languageRu => 'Русский';

  @override
  String get languageEn => 'English';

  @override
  String get unitG => 'g';

  @override
  String get unitMl => 'ml';

  @override
  String get unitPcs => 'pcs';
}
