import 'package:material_ui/material_ui.dart';

import 'core/platform/app_platform.dart';
import 'data/app_state.dart';
import 'features/menu/menu_page.dart';
import 'features/profile/profile_page.dart';
import 'features/shopping/shopping_page.dart';

class KidsMenuApp extends StatelessWidget {
  const KidsMenuApp({required this.state, super.key});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return AppScope(
      state: state,
      child: MaterialApp(
        title: 'Меню малыша',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          platform: AppPlatform.targetPlatform,
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2E9E6B)),
        ),
        home: const HomePage(),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Чтобы нижняя панель не прыгала вместе с клавиатурой.
      resizeToAvoidBottomInset: false,
      body: switch (_tab) {
        0 => const MenuPage(),
        1 => const ShoppingPage(),
        _ => const ProfilePage(),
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
