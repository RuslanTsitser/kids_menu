import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'core/app_platform/web_simulated_keyboard.dart';
import 'core/services/local_storage/local_storage.dart';

Future<void> main() async {
  if (kIsWeb) DevicePreview.enable();
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorage.init();
  if (kIsWeb) await WebSimulatedKeyboard.enable();
  runApp(const KidsMenuApp());
}
