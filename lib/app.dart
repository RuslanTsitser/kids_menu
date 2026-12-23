import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'core/app_platform/app_platform.dart';
import 'core/l10n/l10n.dart';
import 'core/l10n/locale_notifier.dart';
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
        ChangeNotifierProvider(create: (_) => LocaleNotifier()),
        ChangeNotifierProvider(create: (_) => ProfileNotifier()),
        ChangeNotifierProvider(
          create: (context) => MenuNotifier(context.read())..load(),
        ),
        ChangeNotifierProvider(
          lazy: false,
          create: (context) => ShoppingNotifier(context.read()),
        ),
      ],
      child: Consumer<LocaleNotifier>(
        builder: (context, locales, _) => MaterialApp(
          onGenerateTitle: (context) => context.l10n.appTitle,
          debugShowCheckedModeBanner: false,
          locale: locales.locale,
          localeResolutionCallback: (locale, supported) {
            if (locale == null) return const Locale('ru');
            for (final supportedLocale in supported) {
              if (supportedLocale.languageCode == locale.languageCode) {
                return supportedLocale;
              }
            }
            return const Locale('ru');
          },
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          theme: ThemeData(
            platform: AppPlatform.targetPlatform,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF2E9E6B),
            ),
          ),
          home: const _HomeScreen(),
        ),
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
    final l10n = context.l10n;
    return Scaffold(
      body: switch (_tab) {
        0 => const MenuScreen(),
        1 => const ShoppingScreen(),
        _ => const ProfileScreen(),
      },
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (tab) => setState(() => _tab = tab),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.restaurant),
            label: l10n.navMenu,
          ),
          NavigationDestination(
            icon: const Icon(Icons.shopping_basket),
            label: l10n.navShopping,
          ),
          NavigationDestination(
            icon: const Icon(Icons.child_care),
            label: l10n.navChild,
          ),
        ],
      ),
    );
  }
}
