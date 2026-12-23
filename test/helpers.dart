import 'package:device_preview/presets.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kids_menu/app.dart';
import 'package:kids_menu/core/services/local_storage/local_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

const phones = [DevicePresets.iPhone16Pro, DevicePresets.galaxyS25];

Future<void> initEmptyStorage() async {
  SharedPreferences.setMockInitialValues({});
  await LocalStorage.init();
}

/// Запускает приложение на экране с размерами и вырезами телефона.
Future<void> pumpOnPhone(
  WidgetTester tester,
  DevicePreset phone, {
  Locale locale = const Locale('ru'),
}) async {
  final padding = FakeViewPadding(
    top: phone.portraitPadding.top,
    bottom: phone.portraitPadding.bottom,
  );
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = phone.portraitSize
    ..padding = padding
    ..viewPadding = padding;
  tester.platformDispatcher.localeTestValue = locale;
  tester.platformDispatcher.localesTestValue = [locale];
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearLocaleTestValue);
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);
  await initEmptyStorage();
  await tester.pumpWidget(const KidsMenuApp());
}
