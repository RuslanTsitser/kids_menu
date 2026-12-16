import 'package:material_ui/material_ui.dart';

import '../platform/app_platform.dart';

/// Шапка экрана: на iOS заголовок по центру, на Android — слева.
class AppHeader extends StatelessWidget {
  const AppHeader({required this.title, this.action, super.key});

  final String title;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      color: colors.primaryContainer,
      padding: EdgeInsets.only(
        top: MediaQuery.paddingOf(context).top + 4,
        bottom: 8,
      ),
      child: SizedBox(
        height: 48,
        child: NavigationToolbar(
          centerMiddle: AppPlatform.isIOS,
          leading: Navigator.canPop(context) ? const BackButton() : null,
          middle: Text(title, style: Theme.of(context).textTheme.titleLarge),
          trailing: action,
        ),
      ),
    );
  }
}
