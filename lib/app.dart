import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'core/app_platform/app_platform.dart';
import 'features/menu/presentation/menu_screen.dart';
import 'features/menu/state_manager/menu_notifier.dart';
import 'features/profile/presentation/profile_screen.dart';
import 'features/profile/state_manager/profile_notifier.dart';
import 'features/shopping/presentation/shopping_screen.dart';
import 'features/shopping/state_manager/shopping_notifier.dart';

class KidsMenuApp extends StatelessWidget {
  const KidsMenuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProfileNotifier()),
        ChangeNotifierProvider(
          create: (context) => MenuNotifier(context.read())..load(),
        ),
        ChangeNotifierProvider(
          lazy: false,
          create: (context) => ShoppingNotifier(context.read()),
        ),
      ],
      child: AppPlatform.isIOS ? const _CupertinoRoot() : const _MaterialRoot(),
    );
  }
}

class _MaterialRoot extends StatelessWidget {
  const _MaterialRoot();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Меню малыша',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        platform: AppPlatform.targetPlatform,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2E9E6B)),
      ),
      home: const _MaterialHomeScreen(),
    );
  }
}

class _CupertinoRoot extends StatelessWidget {
  const _CupertinoRoot();

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      title: 'Меню малыша',
      debugShowCheckedModeBanner: false,
      locale: Locale('ru'),
      supportedLocales: [Locale('ru')],
      localizationsDelegates: GlobalCupertinoLocalizations.delegates,
      theme: CupertinoThemeData(
        brightness: Brightness.light,
        primaryColor: Color(0xFF2E9E6B),
      ),
      home: _CupertinoHomeScreen(),
    );
  }
}

class _MaterialHomeScreen extends StatefulWidget {
  const _MaterialHomeScreen();

  @override
  State<_MaterialHomeScreen> createState() => _MaterialHomeScreenState();
}

class _MaterialHomeScreenState extends State<_MaterialHomeScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: switch (_tab) {
        0 => const MenuScreen(),
        1 => const ShoppingScreen(),
        _ => const ProfileScreen(),
      },
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (tab) => setState(() => _tab = tab),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.restaurant), label: 'Меню'),
          NavigationDestination(
            icon: Icon(Icons.shopping_basket),
            label: 'Покупки',
          ),
          NavigationDestination(icon: Icon(Icons.child_care), label: 'Ребёнок'),
        ],
      ),
    );
  }
}

class _CupertinoHomeScreen extends StatelessWidget {
  const _CupertinoHomeScreen();

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.square_list),
            label: 'Меню',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.cart),
            label: 'Покупки',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.person_crop_circle),
            label: 'Ребёнок',
          ),
        ],
      ),
      tabBuilder: (context, index) {
        return CupertinoTabView(
          builder: (_) => switch (index) {
            0 => const MenuScreen(),
            1 => const ShoppingScreen(),
            _ => const ProfileScreen(),
          },
        );
      },
    );
  }
}
