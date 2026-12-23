import '../../profile/state_manager/child_profile.dart';

enum Meal { breakfast, lunch, snack, dinner }

class Ingredient {
  const Ingredient({
    required this.name,
    required this.nameEn,
    required this.amount,
    required this.unit,
  });

  final String name;
  final String nameEn;
  final int amount;
  final String unit;

  /// Стабильный ключ для списка покупок: язык интерфейса его не меняет.
  String get key => '$name|$unit';

  bool matches(String word) {
    final needle = word.toLowerCase();
    return name.toLowerCase().contains(needle) ||
        nameEn.toLowerCase().contains(needle);
  }
}

class Recipe {
  Recipe.fromJson(Map<String, dynamic> json)
    : title = json['title'] as String,
      titleEn = json['title_en'] as String,
      emoji = json['emoji'] as String,
      meal = Meal.values.byName(json['meal'] as String),
      minAge = json['minAge'] as int,
      minutes = json['minutes'] as int,
      allergens = {
        for (final name in json['allergens'] as List)
          Allergen.values.byName(name as String),
      },
      ingredients = [
        for (final i in json['ingredients'] as List)
          Ingredient(
            name: i['name'] as String,
            nameEn: i['name_en'] as String,
            amount: i['amount'] as int,
            unit: i['unit'] as String,
          ),
      ],
      steps = [for (final step in json['steps'] as List) step as String],
      stepsEn = [for (final step in json['steps_en'] as List) step as String];

  final String title;
  final String titleEn;
  final String emoji;
  final Meal meal;
  final int minAge;
  final int minutes;
  final Set<Allergen> allergens;
  final List<Ingredient> ingredients;
  final List<String> steps;
  final List<String> stepsEn;

  bool suits(ChildProfile child) {
    final excluded = child.excluded
        .toLowerCase()
        .split(',')
        .map((word) => word.trim())
        .where((word) => word.isNotEmpty);
    return child.age >= minAge &&
        allergens.intersection(child.allergens).isEmpty &&
        !ingredients.any((i) => excluded.any(i.matches));
  }
}
