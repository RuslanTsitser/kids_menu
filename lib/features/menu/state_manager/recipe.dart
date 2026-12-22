import '../../profile/state_manager/child_profile.dart';

enum Meal {
  breakfast('Завтрак'),
  lunch('Обед'),
  snack('Полдник'),
  dinner('Ужин');

  const Meal(this.title);

  final String title;
}

class Ingredient {
  const Ingredient(this.name, this.amount, this.unit);

  final String name;
  final int amount;
  final String unit;

  String get amountText => '$amount $unit';
}

class Recipe {
  Recipe.fromJson(Map<String, dynamic> json)
    : title = json['title'] as String,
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
            i['name'] as String,
            i['amount'] as int,
            i['unit'] as String,
          ),
      ],
      steps = [for (final step in json['steps'] as List) step as String];

  final String title;
  final String emoji;
  final Meal meal;
  final int minAge;
  final int minutes;
  final Set<Allergen> allergens;
  final List<Ingredient> ingredients;
  final List<String> steps;

  bool suits(ChildProfile child) {
    final excluded = child.excluded
        .toLowerCase()
        .split(',')
        .map((word) => word.trim())
        .where((word) => word.isNotEmpty);
    return child.age >= minAge &&
        allergens.intersection(child.allergens).isEmpty &&
        !ingredients.any((i) => excluded.any(i.name.toLowerCase().contains));
  }
}
