import 'package:material_ui/material_ui.dart';

import '../../core/platform/app_platform.dart';
import '../../core/scanner/barcode_scanner.dart';
import '../../core/widgets/app_header.dart';
import 'product_result.dart';

class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key});

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  final _scanner = BarcodeScanner();
  String? _barcode;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const AppHeader(title: 'Проверка продукта'),
          Expanded(
            child: _scanner.buildPreview(
              onDetect: (barcode) => setState(() => _barcode = barcode),
              permissionDenied: const _PermissionDenied(),
            ),
          ),
          ProductResult(barcode: _barcode),
        ],
      ),
    );
  }
}

class _PermissionDenied extends StatelessWidget {
  const _PermissionDenied();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Text(
          AppPlatform.isIOS
              ? 'Нет доступа к камере.\nНастройки → Меню малыша → Камера'
              : 'Нет доступа к камере.\nНастройки → Приложения → Меню малыша → Разрешения',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
