import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/design_system/app_header.dart';
import '../state_manager/camera_notifier.dart';

/// Возвращает снимок через `Navigator.pop`.
class CameraScreen extends StatelessWidget {
  const CameraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CameraNotifier()..init(),
      child: const Scaffold(
        backgroundColor: Colors.black,
        body: Column(
          children: [
            AppHeader(title: 'Фото блюда'),
            Expanded(child: Center(child: _Preview())),
            SafeArea(
              top: false,
              minimum: EdgeInsets.all(20),
              child: _ShutterButton(),
            ),
          ],
        ),
      ),
    );
  }
}

class _Preview extends StatelessWidget {
  const _Preview();

  @override
  Widget build(BuildContext context) {
    final notifier = context.watch<CameraNotifier>();
    return switch (notifier.status) {
      CameraStatus.loading => const CircularProgressIndicator(),
      CameraStatus.ready => notifier.camera.buildPreview(),
      CameraStatus.failed => const Padding(
        padding: EdgeInsets.all(20),
        child: Text(
          'Камера недоступна. Проверьте разрешение в настройках.',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white),
        ),
      ),
    };
  }
}

class _ShutterButton extends StatelessWidget {
  const _ShutterButton();

  @override
  Widget build(BuildContext context) {
    final notifier = context.watch<CameraNotifier>();
    return IconButton.filled(
      tooltip: 'Снять',
      iconSize: 36,
      padding: const EdgeInsets.all(16),
      icon: const Icon(Icons.camera_alt),
      onPressed: notifier.status == CameraStatus.ready
          ? () async {
              final photo = await notifier.camera.takePhoto();
              if (context.mounted) Navigator.pop(context, photo);
            }
          : null,
    );
  }
}
