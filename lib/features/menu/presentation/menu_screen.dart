import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/app_platform/app_platform.dart';
import '../../../core/design_system/app_header.dart';
import '../../../core/design_system/app_route.dart';
import '../../../core/design_system/ios_tab_page.dart';
import '../../profile/state_manager/profile_notifier.dart';
import '../state_manager/menu_notifier.dart';
import '../state_manager/recipe.dart';
import 'recipe_screen.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPlatform.isIOS
        ? const _CupertinoMenuScreen()
        : const _MaterialMenuScreen();
  }
}

class _MaterialMenuScreen extends StatefulWidget {
  const _MaterialMenuScreen();

  @override
  State<_MaterialMenuScreen> createState() => _MaterialMenuScreenState();
}

class _MaterialMenuScreenState extends State<_MaterialMenuScreen> {
  int _day = 0;

  @override
  Widget build(BuildContext context) {
    final name = context.watch<ProfileNotifier>().child.name;
    return Column(
      children: [
        AppHeader(title: name.isEmpty ? 'Меню на неделю' : 'Меню: $name'),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
          child: Row(
            children: [
              for (final (index, day) in MenuNotifier.days.indexed)
                Expanded(
                  child: _DayButton(
                    label: day,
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
    if (menu.isLoading) return const SizedBox.shrink();
    final recipe = menu.recipeFor(day, meal);
    if (recipe == null) {
      return Card(
        child: ListTile(
          title: Text(meal.title),
          subtitle: const Text('Нет подходящих блюд — проверьте ограничения'),
        ),
      );
    }
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
        leading: Text(recipe.emoji, style: const TextStyle(fontSize: 32)),
        title: Text(recipe.title),
        subtitle: Text('${meal.title} · ${recipe.minutes} мин'),
        trailing: IconButton(
          tooltip: 'Заменить блюдо',
          icon: const Icon(Icons.autorenew),
          onPressed: menu.canSwap(meal) ? () => menu.swap(day, meal) : null,
        ),
        onTap: () =>
            Navigator.of(context)
                .push(appPageRoute<void>((_) => RecipeScreen(recipe: recipe))),
      ),
    );
  }
}

class _CupertinoMenuScreen extends StatefulWidget {
  const _CupertinoMenuScreen();

  @override
  State<_CupertinoMenuScreen> createState() => _CupertinoMenuScreenState();
}

class _CupertinoMenuScreenState extends State<_CupertinoMenuScreen> {
  int _day = 0;

  @override
  Widget build(BuildContext context) {
    final name = context.watch<ProfileNotifier>().child.name;
    final menu = context.watch<MenuNotifier>();
    return IosTabPage(
      title: name.isEmpty ? 'Меню на неделю' : 'Меню: $name',
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: SizedBox(
              width: double.infinity,
              child: CupertinoSlidingSegmentedControl<int>(
                groupValue: _day,
                proportionalWidth: true,
                children: {
                  for (final (index, day) in MenuNotifier.days.indexed)
                    index: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Text(day),
                    ),
                },
                onValueChanged: (value) {
                  if (value != null) setState(() => _day = value);
                },
              ),
            ),
          ),
        ),
        if (menu.isLoading)
          const SliverFillRemaining(
            child: Center(child: CupertinoActivityIndicator()),
          )
        else
          SliverList.list(
            children: [
              for (final meal in Meal.values)
                _CupertinoMealSection(day: _day, meal: meal),
            ],
          ),
      ],
    );
  }
}

class _CupertinoMealSection extends StatelessWidget {
  const _CupertinoMealSection({required this.day, required this.meal});

  final int day;
  final Meal meal;

  @override
  Widget build(BuildContext context) {
    final menu = context.watch<MenuNotifier>();
    final recipe = menu.recipeFor(day, meal);
    return CupertinoListSection.insetGrouped(
      header: Text(meal.title),
      children: [
        if (recipe == null)
          const CupertinoListTile.notched(
            title: Text('Нет подходящих блюд'),
            subtitle: Text('Проверьте ограничения'),
          )
        else
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => Navigator.of(context)
                .push(appPageRoute<void>((_) => RecipeScreen(recipe: recipe))),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 4, 10),
              child: Row(
                children: [
                  SizedBox(
                    width: 36,
                    child: Text(
                      recipe.emoji,
                      style: const TextStyle(fontSize: 28),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(recipe.title),
                        const SizedBox(height: 2),
                        Text(
                          '${recipe.minutes} мин',
                          style: TextStyle(
                            fontSize: 14,
                            color: CupertinoColors.secondaryLabel.resolveFrom(
                              context,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  CupertinoButton(
                    padding: EdgeInsets.zero,
                    onPressed: menu.canSwap(meal)
                        ? () => menu.swap(day, meal)
                        : null,
                    child: const Icon(CupertinoIcons.arrow_2_circlepath),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
