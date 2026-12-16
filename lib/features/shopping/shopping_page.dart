import 'package:material_ui/material_ui.dart';

import '../../core/widgets/app_header.dart';
import '../../data/app_state.dart';
import '../scanner/scanner_page.dart';

class ShoppingPage extends StatelessWidget {
  const ShoppingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    return Column(
      children: [
        AppHeader(
          title: 'Покупки',
          action: IconButton(
            tooltip: 'Проверить продукт по штрихкоду',
            icon: const Icon(Icons.qr_code_scanner),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const ScannerPage()),
            ),
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(vertical: 8),
            children: [
              for (final ingredient in state.shoppingList)
                CheckboxListTile(
                  value: state.isBought(ingredient),
                  onChanged: (_) => state.toggleBought(ingredient),
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(ingredient.name),
                  secondary: Text(ingredient.amountText),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
