import 'package:flutter/widgets.dart';

import '../core/scanner/barcode_scanner.dart';
import 'camera_stub_preview.dart';
import 'mock_config.dart';

/// Вместо камеры — картинка и кнопки с товарами из assets/products.json.
class BarcodeScannerWeb implements BarcodeScanner {
  const BarcodeScannerWeb();

  @override
  Widget buildPreview({
    required ValueChanged<String> onDetect,
    required Widget permissionDenied,
  }) => ListenableBuilder(
    listenable: MockConfig.instance,
    builder: (context, _) => MockConfig.instance.cameraGranted
        ? CameraStubPreview(onDetect: onDetect)
        : permissionDenied,
  );
}
