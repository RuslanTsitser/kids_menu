import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../../core/services/local_storage/local_storage.dart';
import '../../profile/state_manager/profile_notifier.dart';
import 'recipe.dart';

class MenuNotifier extends ChangeNotifier {
  MenuNotifier(this._profile) {
    final saved = LocalStorage.read(_key);
    if (saved != null) _swaps = Map<String, int>.from(jsonDecode(saved));
  }

  static const _key = 'swaps';
  static const days = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];

  final ProfileNotifier _profile;

  List<Recipe> _recipes = [];
  Map<String, int> _swaps = {};
  final Map<Recipe, Uint8List> _photos = {};
  bool _isLoading = true;

  bool get isLoading => _isLoading;

  Future<void> load() async {
    final json = await rootBundle.loadString('assets/recipes.json');
    _recipes = [for (final r in jsonDecode(json) as List) Recipe.fromJson(r)];
    _isLoading = false;
    notifyListeners();
  }

  /// Без случайности: одинаковый профиль даёт одинаковое меню,
  /// поэтому iOS и Android можно сравнивать один к одному.
  Recipe? recipeFor(int day, Meal meal) {
    final options = _optionsFor(meal);
    if (options.isEmpty) return null;
    final swaps = _swaps['$day-${meal.name}'] ?? 0;
    return options[(day + meal.index + swaps) % options.length];
  }

  bool canSwap(Meal meal) => _optionsFor(meal).length > 1;

  void swap(int day, Meal meal) {
    _swaps.update('$day-${meal.name}', (v) => v + 1, ifAbsent: () => 1);
    LocalStorage.write(_key, jsonEncode(_swaps));
    notifyListeners();
  }

  Uint8List? photoOf(Recipe recipe) => _photos[recipe];

  void addPhoto(Recipe recipe, Uint8List photo) {
    _photos[recipe] = photo;
    notifyListeners();
  }

  List<Recipe> _optionsFor(Meal meal) => [
    for (final recipe in _recipes)
      if (recipe.meal == meal && recipe.suits(_profile.child)) recipe,
  ];
}
