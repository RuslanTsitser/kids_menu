import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/app_platform/app_platform.dart';
import '../../../core/design_system/app_header.dart';
import '../../../core/design_system/ios_tab_page.dart';
import '../state_manager/shopping_notifier.dart';

class ShoppingScreen extends StatelessWidget {
  const ShoppingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPlatform.isIOS
        ? const _CupertinoShoppingScreen()
        : const _MaterialShoppingScreen();
  }
}

class _MaterialShoppingScreen extends StatelessWidget {
  const _MaterialShoppingScreen();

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

class _CupertinoShoppingScreen extends StatelessWidget {
  const _CupertinoShoppingScreen();

  @override
  Widget build(BuildContext context) {
    final shopping = context.watch<ShoppingNotifier>();
    return IosTabPage(
      title: 'Покупки',
      slivers: [
        if (shopping.items.isEmpty)
          const SliverFillRemaining(
            child: Center(child: Text('Список покупок пуст')),
          )
        else
          SliverToBoxAdapter(
            child: CupertinoListSection.insetGrouped(
              children: [
                for (final item in shopping.items)
                  CupertinoListTile.notched(
                    leadingSize: 28,
                    leading: CupertinoCheckbox(
                      value: shopping.isBought(item),
                      onChanged: (_) => shopping.toggleBought(item),
                    ),
                    title: Text(
                      item.name,
                      style: shopping.isBought(item)
                          ? const TextStyle(
                              decoration: TextDecoration.lineThrough,
                              color: CupertinoColors.secondaryLabel,
                            )
                          : null,
                    ),
                    additionalInfo: Text(item.amountText),
                    onTap: () => shopping.toggleBought(item),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
