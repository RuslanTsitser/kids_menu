import 'package:cupertino_ui/cupertino_ui.dart';

/// Корневой экран вкладки iOS: крупный заголовок и серый grouped-фон.
class IosTabPage extends StatelessWidget {
  const IosTabPage({required this.title, required this.slivers, super.key});

  final String title;
  final List<Widget> slivers;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          CupertinoSliverNavigationBar(
            largeTitle: Text(title),
            transitionBetweenRoutes: false,
          ),
          ...slivers,
          SliverToBoxAdapter(
            child: SizedBox(height: MediaQuery.paddingOf(context).bottom + 120),
          ),
        ],
      ),
    );
  }
}
