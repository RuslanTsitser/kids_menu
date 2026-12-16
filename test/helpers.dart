import 'package:device_preview/presets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kids_menu/app.dart';
import 'package:kids_menu/core/storage/app_storage.dart';
import 'package:kids_menu/data/app_state.dart';

const phones = [DevicePresets.iPhone16Pro, DevicePresets.galaxyS25];

class MemoryStorage implements AppStorage {
  String? value;

  @override
  Future<String?> read() async => value;

  @override
  Future<void> write(String value) async => this.value = value;
}

/// Запускает приложение на экране с размерами и вырезами телефона.
Future<AppState> pumpOnPhone(WidgetTester tester, DevicePreset phone) async {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = phone.portraitSize
    ..padding = FakeViewPadding(
      top: phone.portraitPadding.top,
      bottom: phone.portraitPadding.bottom,
    )
    ..viewPadding = FakeViewPadding(
      top: phone.portraitPadding.top,
      bottom: phone.portraitPadding.bottom,
    );
  addTearDown(tester.view.reset);
  final state = (await tester.runAsync(() => AppState.load(MemoryStorage())))!;
  await tester.pumpWidget(KidsMenuApp(state: state));
  return state;
}
