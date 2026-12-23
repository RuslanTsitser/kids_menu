import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/design_system/app_header.dart';
import '../../../core/l10n/l10n.dart';
import '../state_manager/camera_notifier.dart';

/// Возвращает снимок через `Navigator.pop`.
class CameraScreen extends StatelessWidget {
  const CameraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CameraNotifier()..init(),
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Column(
          children: [
            AppHeader(title: context.l10n.dishPhoto),
            const Expanded(child: Center(child: _Preview())),
            const SafeArea(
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
      CameraStatus.failed => Padding(
        padding: const EdgeInsets.all(20),
        child: Text(
          context.l10n.cameraUnavailable,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white),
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
      tooltip: context.l10n.shutter,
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
