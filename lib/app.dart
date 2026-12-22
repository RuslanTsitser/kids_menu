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
      child: MaterialApp(
        title: 'Меню малыша',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          platform: AppPlatform.targetPlatform,
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2E9E6B)),
        ),
        home: const _HomeScreen(),
      ),
    );
  }
}

class _HomeScreen extends StatefulWidget {
  const _HomeScreen();

  @override
  State<_HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<_HomeScreen> {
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
