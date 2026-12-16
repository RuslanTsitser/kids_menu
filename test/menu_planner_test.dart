import 'package:flutter_test/flutter_test.dart';
import 'package:kids_menu/data/app_state.dart';
import 'package:kids_menu/data/menu_planner.dart';
import 'package:kids_menu/data/models.dart';

import 'helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('в меню нет аллергенов и исключённых продуктов', () async {
    final state = await AppState.load(MemoryStorage());
    state.updateChild(
      const ChildProfile(
        age: 2,
        allergens: {Allergen.milk, Allergen.gluten},
        excluded: 'Лосось, кабачок',
      ),
    );

    for (var day = 0; day < AppState.daysInWeek; day++) {
      for (final meal in Meal.values) {
        final recipe = state.recipeFor(day, meal)!;
        expect(recipe.minAge, lessThanOrEqualTo(2));
        expect(recipe.allergens, isNot(contains(Allergen.milk)));
        expect(recipe.allergens, isNot(contains(Allergen.gluten)));
        final products = recipe.ingredients.map((i) => i.name);
        expect(products, isNot(contains('Лосось')));
        expect(products, isNot(contains('Кабачок')));
      }
    }
  });

  test('даже при всех аллергенах меню не пустое', () async {
    final state = await AppState.load(MemoryStorage());
    state.updateChild(ChildProfile(age: 1, allergens: Allergen.values.toSet()));
    for (final meal in Meal.values) {
      expect(state.recipeFor(0, meal), isNotNull);
    }
  });

  test('«Заменить» меняет блюдо, профиль сохраняется', () async {
    final storage = MemoryStorage();
    final state = await AppState.load(storage);
    final before = state.recipeFor(0, Meal.lunch);
    state
      ..swap(0, Meal.lunch)
      ..updateChild(const ChildProfile(name: 'Аня', age: 4));

    expect(state.recipeFor(0, Meal.lunch), isNot(before));
    final restored = await AppState.load(storage);
    expect(restored.child.name, 'Аня');
    expect(
      restored.recipeFor(0, Meal.lunch)!.id,
      state.recipeFor(0, Meal.lunch)!.id,
    );
  });

  test('список покупок складывает одинаковые продукты', () async {
    final state = await AppState.load(MemoryStorage());
    final oat = state.planner.recipes.firstWhere((r) => r.id == 'oat');
    final list = MenuPlanner.shoppingList([oat, oat]);
    expect(list.firstWhere((i) => i.name == 'Молоко').amount, 300);
  });
}
