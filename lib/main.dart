import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'core/storage/app_storage.dart';
import 'data/app_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final state = await AppState.load(AppStorage());
  runApp(KidsMenuApp(state: state));
}
