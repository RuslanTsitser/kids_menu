import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/design_system/app_header.dart';
import '../state_manager/shopping_notifier.dart';

class ShoppingScreen extends StatelessWidget {
  const ShoppingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final shopping = context.watch<ShoppingNotifier>();
    return Column(
      children: [
        const AppHeader(title: 'Покупки'),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(vertical: 8),
            children: [
              for (final item in shopping.items)
                CheckboxListTile(
                  value: shopping.isBought(item),
                  onChanged: (_) => shopping.toggleBought(item),
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(item.name),
                  secondary: Text(item.amountText),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
