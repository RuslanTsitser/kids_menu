import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../../../core/services/local_storage/local_storage.dart';
import '../../menu/state_manager/menu_notifier.dart';
import '../../menu/state_manager/recipe.dart';

class ShoppingNotifier extends ChangeNotifier {
  ShoppingNotifier(this._menu) {
    final saved = LocalStorage.read(_key);
    if (saved != null) _bought = Set<String>.from(jsonDecode(saved));
    _menu.addListener(_updateItems);
  }

  static const _key = 'bought';

  final MenuNotifier _menu;

  List<Ingredient> _items = [];
  Set<String> _bought = {};

  List<Ingredient> get items => _items;

  bool isBought(Ingredient item) => _bought.contains(item.key);

  void toggleBought(Ingredient item) {
    if (!_bought.remove(item.key)) _bought.add(item.key);
    LocalStorage.write(_key, jsonEncode(_bought.toList()));
    notifyListeners();
  }

  /// Складывает одинаковые продукты всех блюд недели.
  void _updateItems() {
    final totals = <String, Ingredient>{};
    for (var day = 0; day < MenuNotifier.dayCount; day++) {
      for (final meal in Meal.values) {
        for (final item in _menu.recipeFor(day, meal)?.ingredients ?? []) {
          final amount = item.amount + (totals[item.key]?.amount ?? 0);
          totals[item.key] = Ingredient(
            name: item.name,
            nameEn: item.nameEn,
            amount: amount,
            unit: item.unit,
          );
        }
      }
    }
    _items = totals.values.toList()..sort((a, b) => a.name.compareTo(b.name));
    notifyListeners();
  }

  @override
  void dispose() {
    _menu.removeListener(_updateItems);
    super.dispose();
  }
}
