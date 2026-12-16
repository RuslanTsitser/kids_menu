import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../core/widgets/app_header.dart';
import 'product_result.dart';

class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key});

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  String? _barcode;

  @override
  Widget build(BuildContext context) {
    final barcode = _barcode;
    return Scaffold(
      body: Column(
        children: [
          const AppHeader(title: 'Проверка продукта'),
          Expanded(
            child: MobileScanner(
              onDetect: (capture) {
                final value = capture.barcodes.firstOrNull?.rawValue;
                if (value != null) setState(() => _barcode = value);
              },
              errorBuilder: (context, error) => Center(
                child: Text(
                  Platform.isIOS
                      ? 'Нет доступа. Настройки → Меню малыша → Камера'
                      : 'Нет доступа. Настройки → Приложения → Меню малыша → Разрешения',
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
          ProductResult(barcode: barcode),
        ],
      ),
    );
  }
}
