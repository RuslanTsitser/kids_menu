import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'core/storage/app_storage.dart';
import 'data/app_state.dart';
import 'web_playground/web_simulated_keyboard.dart';

Future<void> main() async {
  if (kIsWeb) DevicePreview.enable();
  WidgetsFlutterBinding.ensureInitialized();
  final state = await AppState.load(AppStorage());
  if (kIsWeb) await WebSimulatedKeyboard.enable();
  runApp(KidsMenuApp(state: state));
}
