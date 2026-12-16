import 'models.dart';

/// Собирает меню без случайности: одинаковый профиль даёт одинаковую неделю,
/// поэтому iOS и Android в браузере можно сравнивать один к одному.
class MenuPlanner {
  const MenuPlanner(this.recipes);

  final List<Recipe> recipes;

  List<Recipe> options(Meal meal, ChildProfile child) => [
    for (final recipe in recipes)
      if (recipe.meal == meal && recipe.suits(child)) recipe,
  ];

  /// [shift] — сколько раз родитель нажал «Заменить».
  Recipe? pick({
    required int day,
    required Meal meal,
    required ChildProfile child,
    int shift = 0,
  }) {
    final suitable = options(meal, child);
    if (suitable.isEmpty) return null;
    return suitable[(day + meal.index + shift) % suitable.length];
  }

  /// Складывает одинаковые продукты всех блюд.
  static List<Ingredient> shoppingList(Iterable<Recipe> menu) {
    final totals = <String, Ingredient>{};
    for (final ingredient in menu.expand((recipe) => recipe.ingredients)) {
      final key = '${ingredient.name}|${ingredient.unit}';
      totals[key] = Ingredient(
        ingredient.name,
        ingredient.amount + (totals[key]?.amount ?? 0),
        ingredient.unit,
      );
    }
    return totals.values.toList()..sort((a, b) => a.name.compareTo(b.name));
  }
}
