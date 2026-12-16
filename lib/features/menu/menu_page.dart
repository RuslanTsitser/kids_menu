import 'package:material_ui/material_ui.dart';

import '../../core/widgets/app_header.dart';
import '../../data/app_state.dart';
import '../../data/models.dart';
import 'recipe_page.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  static const _days = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];
  int _day = 0;

  @override
  Widget build(BuildContext context) {
    final name = AppScope.of(context).child.name;
    return Column(
      children: [
        AppHeader(title: name.isEmpty ? 'Меню на неделю' : 'Меню: $name'),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
          child: Row(
            children: [
              for (final (index, day) in _days.indexed)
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
    final state = AppScope.of(context);
    final recipe = state.recipeFor(day, meal);
    if (recipe == null) {
      return Card(
        child: ListTile(
          title: Text(meal.title),
          subtitle: const Text('Нет подходящих блюд — проверьте ограничения'),
        ),
      );
    }
    final canSwap = state.planner.options(meal, state.child).length > 1;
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
          onPressed: canSwap ? () => state.swap(day, meal) : null,
        ),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => RecipePage(recipe: recipe)),
        ),
      ),
    );
  }
}
