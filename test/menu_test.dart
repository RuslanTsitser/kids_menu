import 'package:flutter_test/flutter_test.dart';
import 'package:kids_menu/features/menu/state_manager/menu_notifier.dart';
import 'package:kids_menu/features/menu/state_manager/recipe.dart';
import 'package:kids_menu/features/profile/state_manager/child_profile.dart';
import 'package:kids_menu/features/profile/state_manager/profile_notifier.dart';
import 'package:kids_menu/features/shopping/state_manager/shopping_notifier.dart';

import 'helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ProfileNotifier profile;
  late MenuNotifier menu;

  setUp(() async {
    await initEmptyStorage();
    profile = ProfileNotifier();
    menu = MenuNotifier(profile);
  });

  test('в меню нет аллергенов и исключённых продуктов', () async {
    await menu.load();
    profile.update(
      const ChildProfile(
        age: 2,
        allergens: {Allergen.milk, Allergen.gluten},
        excluded: 'Лосось, кабачок',
      ),
    );

    for (var day = 0; day < MenuNotifier.days.length; day++) {
      for (final meal in Meal.values) {
        final recipe = menu.recipeFor(day, meal)!;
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
    await menu.load();
    profile.update(ChildProfile(age: 1, allergens: Allergen.values.toSet()));
    for (final meal in Meal.values) {
      expect(menu.recipeFor(0, meal), isNotNull);
    }
  });

  test('замена блюда и профиль сохраняются', () async {
    await menu.load();
    final before = menu.recipeFor(0, Meal.lunch);
    menu.swap(0, Meal.lunch);
    profile.update(const ChildProfile(name: 'Аня', age: 4));
    final after = menu.recipeFor(0, Meal.lunch);
    expect(after, isNot(before));

    final restoredProfile = ProfileNotifier();
    final restoredMenu = MenuNotifier(restoredProfile);
    await restoredMenu.load();
    expect(restoredProfile.child.name, 'Аня');
    expect(restoredMenu.recipeFor(0, Meal.lunch)!.title, after!.title);
  });

  test('список покупок складывает продукты за неделю', () async {
    final shopping = ShoppingNotifier(menu);
    await menu.load();

    var milk = 0;
    for (var day = 0; day < MenuNotifier.days.length; day++) {
      for (final meal in Meal.values) {
        for (final item in menu.recipeFor(day, meal)!.ingredients) {
          if (item.name == 'Молоко') milk += item.amount;
        }
      }
    }
    final inList = shopping.items.where((i) => i.name == 'Молоко');
    expect(inList.single.amount, milk);
  });
}
