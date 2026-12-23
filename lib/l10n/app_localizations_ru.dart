// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Меню малыша';

  @override
  String get navMenu => 'Меню';

  @override
  String get navShopping => 'Покупки';

  @override
  String get navChild => 'Ребёнок';

  @override
  String get menuWeek => 'Меню на неделю';

  @override
  String menuForName(String name) {
    return 'Меню: $name';
  }

  @override
  String get dayMon => 'Пн';

  @override
  String get dayTue => 'Вт';

  @override
  String get dayWed => 'Ср';

  @override
  String get dayThu => 'Чт';

  @override
  String get dayFri => 'Пт';

  @override
  String get daySat => 'Сб';

  @override
  String get daySun => 'Вс';

  @override
  String get breakfast => 'Завтрак';

  @override
  String get lunch => 'Обед';

  @override
  String get snack => 'Полдник';

  @override
  String get dinner => 'Ужин';

  @override
  String get noMatchingDishes => 'Нет подходящих блюд — проверьте ограничения';

  @override
  String get swapDish => 'Заменить блюдо';

  @override
  String mealMinutes(String meal, int minutes) {
    return '$meal · $minutes мин';
  }

  @override
  String recipeMeta(int minutes, int age) {
    return '$minutes мин · с $age лет';
  }

  @override
  String get ingredients => 'Продукты';

  @override
  String get cooking => 'Приготовление';

  @override
  String get takePhoto => 'Сфотографировать блюдо';

  @override
  String get retakePhoto => 'Переснять';

  @override
  String get dishPhoto => 'Фото блюда';

  @override
  String get cameraUnavailable =>
      'Камера недоступна. Проверьте разрешение в настройках.';

  @override
  String get shutter => 'Снять';

  @override
  String get childName => 'Имя';

  @override
  String ageLabel(int age) {
    return 'Возраст: $age';
  }

  @override
  String get allergens => 'Аллергены';

  @override
  String get allergensHint => 'Блюда с ними не попадут в меню';

  @override
  String get allergenMilk => 'Молоко';

  @override
  String get allergenEggs => 'Яйца';

  @override
  String get allergenGluten => 'Глютен';

  @override
  String get allergenNuts => 'Орехи';

  @override
  String get allergenFish => 'Рыба';

  @override
  String get excludedLabel => 'Что ещё нельзя';

  @override
  String get excludedHint => 'Например: лосось, тыква';

  @override
  String get disclaimer => 'Учебный пример, не медицинская рекомендация.';

  @override
  String get language => 'Язык';

  @override
  String get languageRu => 'Русский';

  @override
  String get languageEn => 'English';

  @override
  String get unitG => 'г';

  @override
  String get unitMl => 'мл';

  @override
  String get unitPcs => 'шт';
}
