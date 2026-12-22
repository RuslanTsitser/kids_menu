import 'package:material_ui/material_ui.dart';

import '../app_platform/app_platform.dart';

/// Шапка экрана: на iOS заголовок по центру, на Android — слева.
class AppHeader extends StatelessWidget {
  const AppHeader({required this.title, super.key});

  final String title;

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
        ),
      ),
    );
  }
}
