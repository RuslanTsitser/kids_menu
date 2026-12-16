import 'package:material_ui/material_ui.dart';

import '../../data/app_state.dart';

/// Плашка под камерой: можно ли этот продукт ребёнку.
class ProductResult extends StatelessWidget {
  const ProductResult({required this.barcode, super.key});

  final String? barcode;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final barcode = this.barcode;
    final product = barcode == null ? null : state.productByBarcode(barcode);
    final found = product?.allergens.intersection(state.child.allergens) ?? {};

    final (title, subtitle, color) = switch (product) {
      _ when barcode == null => (
        'Наведите камеру на штрихкод',
        'Сверим состав с аллергенами ребёнка',
        Colors.grey.shade200,
      ),
      null => (
        'Продукта нет в базе',
        'Штрихкод $barcode — проверьте состав на упаковке',
        Colors.amber.shade100,
      ),
      final p when found.isNotEmpty => (
        '${p.emoji} ${p.name} — нельзя',
        'Аллергены: ${found.map((a) => a.title.toLowerCase()).join(', ')}',
        Colors.red.shade100,
      ),
      final p => (
        '${p.emoji} ${p.name} — аллергенов нет',
        'Состав: ${p.composition}',
        Colors.green.shade100,
      ),
    };

    return Container(
      width: double.infinity,
      color: color,
      padding: const EdgeInsets.all(20),
      child: SafeArea(
        top: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(subtitle),
          ],
        ),
      ),
    );
  }
}
