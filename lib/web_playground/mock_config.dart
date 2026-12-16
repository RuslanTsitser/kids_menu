import 'package:flutter/foundation.dart';

import '../core/platform/app_platform.dart';
import 'mock_defaults.dart';
import 'mock_defaults_android.dart';
import 'mock_defaults_ios.dart';

/// Текущий сценарий заглушек. Меняется на ходу в WebPlaygroundSheet.
class MockConfig extends ChangeNotifier {
  MockConfig._();

  static final instance = MockConfig._();

  static MockDefaults get defaults =>
      AppPlatform.isAndroid ? mockDefaultsAndroid : mockDefaultsIos;

  bool _cameraGranted = defaults.cameraGranted;

  bool get cameraGranted => _cameraGranted;

  set cameraGranted(bool value) {
    _cameraGranted = value;
    notifyListeners();
  }
}
