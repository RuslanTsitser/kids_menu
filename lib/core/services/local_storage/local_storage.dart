import 'package:shared_preferences/shared_preferences.dart';

abstract final class LocalStorage {
  static late SharedPreferences _preferences;

  static Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  static String? read(String key) => _preferences.getString(key);

  static Future<void> write(String key, String value) =>
      _preferences.setString(key, value);
}
