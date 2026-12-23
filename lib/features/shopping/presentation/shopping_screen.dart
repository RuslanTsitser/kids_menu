import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/design_system/app_header.dart';
import '../../../core/l10n/l10n.dart';
import '../state_manager/shopping_notifier.dart';

class ShoppingScreen extends StatelessWidget {
  const ShoppingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final shopping = context.watch<ShoppingNotifier>();
    final l10n = context.l10n;
    final items = [...shopping.items]
      ..sort(
        (a, b) => a.localizedName(context).compareTo(b.localizedName(context)),
      );
    return Column(
      children: [
        AppHeader(title: l10n.navShopping),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(vertical: 8),
            children: [
              for (final item in items)
                CheckboxListTile(
                  value: shopping.isBought(item),
                  onChanged: (_) => shopping.toggleBought(item),
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(item.localizedName(context)),
                  secondary: Text(item.localizedAmount(l10n)),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
