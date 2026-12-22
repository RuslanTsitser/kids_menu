import 'dart:developer';

import 'package:flutter/foundation.dart';

import '../../../core/services/camera/camera.dart';

enum CameraStatus { loading, ready, failed }

class CameraNotifier extends ChangeNotifier {
  final camera = Camera();

  CameraStatus _status = CameraStatus.loading;

  CameraStatus get status => _status;

  Future<void> init() async {
    try {
      await camera.init();
      _status = CameraStatus.ready;
    } catch (error, stackTrace) {
      log('Камера не открылась', error: error, stackTrace: stackTrace);
      _status = CameraStatus.failed;
    }
    // Экран могли закрыть, пока камера открывалась.
    if (hasListeners) notifyListeners();
  }

  @override
  void dispose() {
    camera.dispose();
    super.dispose();
  }
}
