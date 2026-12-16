import 'dart:async';

import 'package:device_preview/device_preview.dart';
import 'package:device_preview/presets.dart';
import 'package:flutter/widgets.dart';

import '../core/platform/app_platform.dart';

/// В браузере нет экранной клавиатуры телефона: поднимаем клавиатуру
/// device_preview, пока фокус в текстовом поле, как это делает телефон.
abstract final class WebSimulatedKeyboard {
  static final _preset = AppPlatform.isAndroid
      ? DevicePresets.galaxyS25
      : DevicePresets.iPhone16Pro;
  static bool _isRaised = false;

  static Future<void> enable() async {
    final controller = DevicePreview.maybeController;
    if (controller == null) return;
    await controller.applyPreset(_preset);
    FocusManager.instance.addListener(() => _syncWithFocus(controller));
  }

  static void _syncWithFocus(DevicePreviewController controller) {
    final focused = FocusManager.instance.primaryFocus?.context;
    final isEditing =
        focused?.findAncestorWidgetOfExactType<EditableText>() != null;
    if (isEditing == _isRaised) return;
    _isRaised = isEditing;
    unawaited(
      controller.update(
        (s) => s.copyWith(
          keyboardInset: isEditing
              ? _preset.keyboardHeight(s.orientation)
              : null,
        ),
      ),
    );
  }
}
