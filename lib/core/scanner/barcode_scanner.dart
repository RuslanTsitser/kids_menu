import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../../web_playground/barcode_scanner_web.dart';
import 'barcode_scanner_native.dart';

/// Экран сканера знает только этот интерфейс и не знает про плагин камеры.
abstract interface class BarcodeScanner {
  factory BarcodeScanner() =>
      kIsWeb ? const BarcodeScannerWeb() : const BarcodeScannerNative();

  Widget buildPreview({
    required ValueChanged<String> onDetect,
    required Widget permissionDenied,
  });
}
