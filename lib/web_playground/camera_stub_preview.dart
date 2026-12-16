import 'package:material_ui/material_ui.dart';

import '../data/app_state.dart';

class CameraStubPreview extends StatelessWidget {
  const CameraStubPreview({required this.onDetect, super.key});

  static const _unknownBarcode = '2000000000991';

  final ValueChanged<String> onDetect;

  @override
  Widget build(BuildContext context) {
    final products = AppScope.of(context).products;
    return ColoredBox(
      color: const Color(0xFF30343B),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              'ЗАГЛУШКА КАМЕРЫ',
              style: TextStyle(color: Colors.white, letterSpacing: 1.2),
            ),
            const Expanded(
              child: Center(
                child: Icon(Icons.qr_code_2, size: 160, color: Colors.white70),
              ),
            ),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              children: [
                for (final product in products)
                  ActionChip(
                    label: Text('${product.emoji} ${product.name}'),
                    onPressed: () => onDetect(product.barcode),
                  ),
                ActionChip(
                  label: const Text('❓ Нет в базе'),
                  onPressed: () => onDetect(_unknownBarcode),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
