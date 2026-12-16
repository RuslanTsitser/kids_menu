import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../core/storage/app_storage.dart';
import 'menu_planner.dart';
import 'models.dart';

class AppState extends ChangeNotifier {
  AppState({
    required this.storage,
    required this.planner,
    required this.products,
  });

  static const daysInWeek = 7;

  final AppStorage storage;
  final MenuPlanner planner;
  final List<Product> products;

  ChildProfile _child = const ChildProfile();
  Map<String, int> _swaps = {};
  Set<String> _bought = {};
  List<Ingredient> _shoppingList = const [];

  static Future<AppState> load(AppStorage storage) async {
    final recipes = jsonDecode(
      await rootBundle.loadString('assets/recipes.json'),
    );
    final products = jsonDecode(
      await rootBundle.loadString('assets/products.json'),
    );
    final state = AppState(
      storage: storage,
      planner: MenuPlanner([
        for (final r in recipes as List) Recipe.fromJson(r),
      ]),
      products: [for (final p in products as List) Product.fromJson(p)],
    );
    state
      .._restore(await storage.read())
      .._rebuildShoppingList();
    return state;
  }

  ChildProfile get child => _child;

  Recipe? recipeFor(int day, Meal meal) => planner.pick(
    day: day,
    meal: meal,
    child: _child,
    shift: _swaps['$day-${meal.name}'] ?? 0,
  );

  List<Ingredient> get shoppingList => _shoppingList;

  bool isBought(Ingredient ingredient) => _bought.contains(ingredient.name);

  void updateChild(ChildProfile child) {
    _child = child;
    _changed();
  }

  void swap(int day, Meal meal) {
    _swaps.update('$day-${meal.name}', (v) => v + 1, ifAbsent: () => 1);
    _rebuildShoppingList();
    _changed();
  }

  void toggleBought(Ingredient ingredient) {
    if (!_bought.remove(ingredient.name)) _bought.add(ingredient.name);
    _changed();
  }

  Product? productByBarcode(String barcode) =>
      products.where((p) => p.barcode == barcode).firstOrNull;

  void _rebuildShoppingList() {
    _shoppingList = MenuPlanner.shoppingList([
      for (var day = 0; day < daysInWeek; day++)
        for (final meal in Meal.values) ?recipeFor(day, meal),
    ]);
  }

  void _restore(String? saved) {
    if (saved == null) return;
    final json = jsonDecode(saved) as Map<String, dynamic>;
    _child = ChildProfile.fromJson(json['child'] as Map<String, dynamic>);
    _swaps = Map<String, int>.from(json['swaps'] as Map);
    _bought = Set<String>.from(json['bought'] as List);
  }

  void _changed() {
    notifyListeners();
    unawaited(
      storage.write(
        jsonEncode({
          'child': _child.toJson(),
          'swaps': _swaps,
          'bought': _bought.toList(),
        }),
      ),
    );
  }
}

/// Доступ к состоянию из виджетов без пакетов: `AppScope.of(context)`.
class AppScope extends InheritedNotifier<AppState> {
  const AppScope({required AppState state, required super.child, super.key})
    : super(notifier: state);

  static AppState of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!.notifier!;
}
