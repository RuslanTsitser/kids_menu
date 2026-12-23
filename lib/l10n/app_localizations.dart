import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ru'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In ru, this message translates to:
  /// **'Меню малыша'**
  String get appTitle;

  /// No description provided for @navMenu.
  ///
  /// In ru, this message translates to:
  /// **'Меню'**
  String get navMenu;

  /// No description provided for @navShopping.
  ///
  /// In ru, this message translates to:
  /// **'Покупки'**
  String get navShopping;

  /// No description provided for @navChild.
  ///
  /// In ru, this message translates to:
  /// **'Ребёнок'**
  String get navChild;

  /// No description provided for @menuWeek.
  ///
  /// In ru, this message translates to:
  /// **'Меню на неделю'**
  String get menuWeek;

  /// No description provided for @menuForName.
  ///
  /// In ru, this message translates to:
  /// **'Меню: {name}'**
  String menuForName(String name);

  /// No description provided for @dayMon.
  ///
  /// In ru, this message translates to:
  /// **'Пн'**
  String get dayMon;

  /// No description provided for @dayTue.
  ///
  /// In ru, this message translates to:
  /// **'Вт'**
  String get dayTue;

  /// No description provided for @dayWed.
  ///
  /// In ru, this message translates to:
  /// **'Ср'**
  String get dayWed;

  /// No description provided for @dayThu.
  ///
  /// In ru, this message translates to:
  /// **'Чт'**
  String get dayThu;

  /// No description provided for @dayFri.
  ///
  /// In ru, this message translates to:
  /// **'Пт'**
  String get dayFri;

  /// No description provided for @daySat.
  ///
  /// In ru, this message translates to:
  /// **'Сб'**
  String get daySat;

  /// No description provided for @daySun.
  ///
  /// In ru, this message translates to:
  /// **'Вс'**
  String get daySun;

  /// No description provided for @breakfast.
  ///
  /// In ru, this message translates to:
  /// **'Завтрак'**
  String get breakfast;

  /// No description provided for @lunch.
  ///
  /// In ru, this message translates to:
  /// **'Обед'**
  String get lunch;

  /// No description provided for @snack.
  ///
  /// In ru, this message translates to:
  /// **'Полдник'**
  String get snack;

  /// No description provided for @dinner.
  ///
  /// In ru, this message translates to:
  /// **'Ужин'**
  String get dinner;

  /// No description provided for @noMatchingDishes.
  ///
  /// In ru, this message translates to:
  /// **'Нет подходящих блюд — проверьте ограничения'**
  String get noMatchingDishes;

  /// No description provided for @swapDish.
  ///
  /// In ru, this message translates to:
  /// **'Заменить блюдо'**
  String get swapDish;

  /// No description provided for @mealMinutes.
  ///
  /// In ru, this message translates to:
  /// **'{meal} · {minutes} мин'**
  String mealMinutes(String meal, int minutes);

  /// No description provided for @recipeMeta.
  ///
  /// In ru, this message translates to:
  /// **'{minutes} мин · с {age} лет'**
  String recipeMeta(int minutes, int age);

  /// No description provided for @ingredients.
  ///
  /// In ru, this message translates to:
  /// **'Продукты'**
  String get ingredients;

  /// No description provided for @cooking.
  ///
  /// In ru, this message translates to:
  /// **'Приготовление'**
  String get cooking;

  /// No description provided for @takePhoto.
  ///
  /// In ru, this message translates to:
  /// **'Сфотографировать блюдо'**
  String get takePhoto;

  /// No description provided for @retakePhoto.
  ///
  /// In ru, this message translates to:
  /// **'Переснять'**
  String get retakePhoto;

  /// No description provided for @dishPhoto.
  ///
  /// In ru, this message translates to:
  /// **'Фото блюда'**
  String get dishPhoto;

  /// No description provided for @cameraUnavailable.
  ///
  /// In ru, this message translates to:
  /// **'Камера недоступна. Проверьте разрешение в настройках.'**
  String get cameraUnavailable;

  /// No description provided for @shutter.
  ///
  /// In ru, this message translates to:
  /// **'Снять'**
  String get shutter;

  /// No description provided for @childName.
  ///
  /// In ru, this message translates to:
  /// **'Имя'**
  String get childName;

  /// No description provided for @ageLabel.
  ///
  /// In ru, this message translates to:
  /// **'Возраст: {age}'**
  String ageLabel(int age);

  /// No description provided for @allergens.
  ///
  /// In ru, this message translates to:
  /// **'Аллергены'**
  String get allergens;

  /// No description provided for @allergensHint.
  ///
  /// In ru, this message translates to:
  /// **'Блюда с ними не попадут в меню'**
  String get allergensHint;

  /// No description provided for @allergenMilk.
  ///
  /// In ru, this message translates to:
  /// **'Молоко'**
  String get allergenMilk;

  /// No description provided for @allergenEggs.
  ///
  /// In ru, this message translates to:
  /// **'Яйца'**
  String get allergenEggs;

  /// No description provided for @allergenGluten.
  ///
  /// In ru, this message translates to:
  /// **'Глютен'**
  String get allergenGluten;

  /// No description provided for @allergenNuts.
  ///
  /// In ru, this message translates to:
  /// **'Орехи'**
  String get allergenNuts;

  /// No description provided for @allergenFish.
  ///
  /// In ru, this message translates to:
  /// **'Рыба'**
  String get allergenFish;

  /// No description provided for @excludedLabel.
  ///
  /// In ru, this message translates to:
  /// **'Что ещё нельзя'**
  String get excludedLabel;

  /// No description provided for @excludedHint.
  ///
  /// In ru, this message translates to:
  /// **'Например: лосось, тыква'**
  String get excludedHint;

  /// No description provided for @disclaimer.
  ///
  /// In ru, this message translates to:
  /// **'Учебный пример, не медицинская рекомендация.'**
  String get disclaimer;

  /// No description provided for @language.
  ///
  /// In ru, this message translates to:
  /// **'Язык'**
  String get language;

  /// No description provided for @languageRu.
  ///
  /// In ru, this message translates to:
  /// **'Русский'**
  String get languageRu;

  /// No description provided for @languageEn.
  ///
  /// In ru, this message translates to:
  /// **'English'**
  String get languageEn;

  /// No description provided for @unitG.
  ///
  /// In ru, this message translates to:
  /// **'г'**
  String get unitG;

  /// No description provided for @unitMl.
  ///
  /// In ru, this message translates to:
  /// **'мл'**
  String get unitMl;

  /// No description provided for @unitPcs.
  ///
  /// In ru, this message translates to:
  /// **'шт'**
  String get unitPcs;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
