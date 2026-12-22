import 'dart:io';

import 'package:flutter/foundation.dart';

/// Единственное место, где приложение узнаёт платформу.
/// В браузере `Platform` бросает ошибку, поэтому там берём значение
/// из `--dart-define=WEB_PLATFORM=ios|android`.
abstract final class AppPlatform {
  static const _webPlatform = String.fromEnvironment(
    'WEB_PLATFORM',
    defaultValue: 'ios',
  );

  static bool get isAndroid =>
      kIsWeb ? _webPlatform == 'android' : Platform.isAndroid;

  static bool get isIOS => kIsWeb ? !isAndroid : Platform.isIOS;

  static TargetPlatform get targetPlatform =>
      isAndroid ? TargetPlatform.android : TargetPlatform.iOS;
}
