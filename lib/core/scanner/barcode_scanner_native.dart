import 'package:flutter/widgets.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import 'barcode_scanner.dart';

class BarcodeScannerNative implements BarcodeScanner {
  const BarcodeScannerNative();

  @override
  Widget buildPreview({
    required ValueChanged<String> onDetect,
    required Widget permissionDenied,
  }) => MobileScanner(
    onDetect: (capture) {
      final value = capture.barcodes.firstOrNull?.rawValue;
      if (value != null) onDetect(value);
    },
    errorBuilder: (context, error) => permissionDenied,
  );
}
