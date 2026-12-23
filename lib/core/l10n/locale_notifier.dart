import 'package:flutter/widgets.dart';

import '../services/local_storage/local_storage.dart';

/// Язык интерфейса. `null` — следовать системной локали.
class LocaleNotifier extends ChangeNotifier {
  LocaleNotifier() {
    final saved = LocalStorage.read(_key);
    if (saved == 'ru' || saved == 'en') _locale = Locale(saved!);
  }

  static const _key = 'locale';

  Locale? _locale;

  Locale? get locale => _locale;

  void setLocale(Locale locale) {
    _locale = locale;
    LocalStorage.write(_key, locale.languageCode);
    notifyListeners();
  }
}
