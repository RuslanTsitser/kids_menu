import 'package:device_preview/presets.dart';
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
Future<void> pumpOnPhone(WidgetTester tester, DevicePreset phone) async {
  final padding = FakeViewPadding(
    top: phone.portraitPadding.top,
    bottom: phone.portraitPadding.bottom,
  );
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = phone.portraitSize
    ..padding = padding
    ..viewPadding = padding;
  addTearDown(tester.view.reset);
  await initEmptyStorage();
  await tester.pumpWidget(const KidsMenuApp());
}
