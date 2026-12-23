import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/app_platform/app_platform.dart';
import '../../../core/design_system/app_header.dart';
import '../state_manager/camera_notifier.dart';

/// Возвращает снимок через `Navigator.pop`.
class CameraScreen extends StatelessWidget {
  const CameraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CameraNotifier()..init(),
      child: AppPlatform.isIOS
          ? const _CupertinoCameraScreen()
          : const _MaterialCameraScreen(),
    );
  }
}

class _MaterialCameraScreen extends StatelessWidget {
  const _MaterialCameraScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          AppHeader(title: 'Фото блюда'),
          Expanded(child: Center(child: _Preview())),
          SafeArea(
            top: false,
            minimum: EdgeInsets.all(20),
            child: _MaterialShutterButton(),
          ),
        ],
      ),
    );
  }
}

class _CupertinoCameraScreen extends StatelessWidget {
  const _CupertinoCameraScreen();

  @override
  Widget build(BuildContext context) {
    return const CupertinoPageScaffold(
      backgroundColor: CupertinoColors.black,
      navigationBar: CupertinoNavigationBar(
        middle: Text(
          'Фото блюда',
          style: TextStyle(color: CupertinoColors.white),
        ),
        previousPageTitle: 'Назад',
        backgroundColor: CupertinoColors.black,
        brightness: Brightness.dark,
        border: Border(),
      ),
      child: Column(
        children: [
          Expanded(child: Center(child: _Preview())),
          SafeArea(
            top: false,
            minimum: EdgeInsets.all(20),
            child: _CupertinoShutterButton(),
          ),
        ],
      ),
    );
  }
}

class _Preview extends StatelessWidget {
  const _Preview();

  @override
  Widget build(BuildContext context) {
    final notifier = context.watch<CameraNotifier>();
    final failedStyle = TextStyle(
      color: AppPlatform.isIOS ? CupertinoColors.white : Colors.white,
    );
    return switch (notifier.status) {
      CameraStatus.loading =>
        AppPlatform.isIOS
            ? const CupertinoActivityIndicator()
            : const CircularProgressIndicator(),
      CameraStatus.ready => notifier.camera.buildPreview(),
      CameraStatus.failed => Padding(
        padding: const EdgeInsets.all(20),
        child: Text(
          'Камера недоступна. Проверьте разрешение в настройках.',
          textAlign: TextAlign.center,
          style: failedStyle,
        ),
      ),
    };
  }
}

class _MaterialShutterButton extends StatelessWidget {
  const _MaterialShutterButton();

  @override
  Widget build(BuildContext context) {
    final notifier = context.watch<CameraNotifier>();
    return IconButton.filled(
      tooltip: 'Снять',
      iconSize: 36,
      padding: const EdgeInsets.all(16),
      icon: const Icon(Icons.camera_alt),
      onPressed: notifier.status == CameraStatus.ready
          ? () => _takePhoto(context, notifier)
          : null,
    );
  }
}

class _CupertinoShutterButton extends StatelessWidget {
  const _CupertinoShutterButton();

  @override
  Widget build(BuildContext context) {
    final notifier = context.watch<CameraNotifier>();
    final enabled = notifier.status == CameraStatus.ready;
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: enabled ? () => _takePhoto(context, notifier) : null,
      child: Container(
        width: 76,
        height: 76,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: CupertinoColors.white, width: 4),
        ),
        alignment: Alignment.center,
        child: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: enabled
                ? CupertinoColors.white
                : CupertinoColors.inactiveGray,
          ),
        ),
      ),
    );
  }
}

Future<void> _takePhoto(BuildContext context, CameraNotifier notifier) async {
  final photo = await notifier.camera.takePhoto();
  if (context.mounted) Navigator.pop(context, photo);
}
