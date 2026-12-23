import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/design_system/app_header.dart';
import '../../../core/l10n/l10n.dart';
import '../../profile/state_manager/profile_notifier.dart';
import '../state_manager/menu_notifier.dart';
import '../state_manager/recipe.dart';
import 'recipe_screen.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  int _day = 0;

  @override
  Widget build(BuildContext context) {
    final name = context.watch<ProfileNotifier>().child.name;
    final l10n = context.l10n;
    return Column(
      children: [
        AppHeader(title: name.isEmpty ? l10n.menuWeek : l10n.menuForName(name)),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
          child: Row(
            children: [
              for (var index = 0; index < MenuNotifier.dayCount; index++)
                Expanded(
                  child: _DayButton(
                    label: localizedDay(l10n, index),
                    selected: index == _day,
                    onTap: () => setState(() => _day = index),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(12),
            children: [
              for (final meal in Meal.values) _MealCard(day: _day, meal: meal),
            ],
          ),
        ),
      ],
    );
  }
}

class _DayButton extends StatelessWidget {
  const _DayButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: Material(
        color: selected ? colors.primary : colors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: SizedBox(
            height: 44,
            child: Center(
              child: Text(
                label,
                style: TextStyle(
                  color: selected ? colors.onPrimary : colors.onSurface,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MealCard extends StatelessWidget {
  const _MealCard({required this.day, required this.meal});

  final int day;
  final Meal meal;

  @override
  Widget build(BuildContext context) {
    final menu = context.watch<MenuNotifier>();
    final l10n = context.l10n;
    if (menu.isLoading) return const SizedBox.shrink();
    final recipe = menu.recipeFor(day, meal);
    if (recipe == null) {
      return Card(
        child: ListTile(
          title: Text(meal.title(l10n)),
          subtitle: Text(l10n.noMatchingDishes),
        ),
      );
    }
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
        leading: Text(recipe.emoji, style: const TextStyle(fontSize: 32)),
        title: Text(recipe.localizedTitle(context)),
        subtitle: Text(l10n.mealMinutes(meal.title(l10n), recipe.minutes)),
        trailing: IconButton(
          tooltip: l10n.swapDish,
          icon: const Icon(Icons.autorenew),
          onPressed: menu.canSwap(meal) ? () => menu.swap(day, meal) : null,
        ),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => RecipeScreen(recipe: recipe)),
        ),
      ),
    );
  }
}
