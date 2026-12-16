import 'dart:js_interop';

import 'app_storage.dart';

@JS('localStorage')
external _LocalStorage get _localStorage;

extension type _LocalStorage(JSObject _) implements JSObject {
  external String? getItem(String key);
  external void setItem(String key, String value);
}

class AppStorageImpl implements AppStorage {
  static const _key = 'kids_menu';

  @override
  Future<String?> read() async => _localStorage.getItem(_key);

  @override
  Future<void> write(String value) async => _localStorage.setItem(_key, value);
}
