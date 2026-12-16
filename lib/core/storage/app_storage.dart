// Файл с dart:js_interop не соберётся для телефона, поэтому одного kIsWeb мало:
// нужную реализацию выбирает компилятор.
import 'app_storage_native.dart'
    if (dart.library.js_interop) 'app_storage_web.dart';

/// Хранит состояние приложения одной строкой.
abstract interface class AppStorage {
  factory AppStorage() = AppStorageImpl;

  Future<String?> read();
  Future<void> write(String value);
}
