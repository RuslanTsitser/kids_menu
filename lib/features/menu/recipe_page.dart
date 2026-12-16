import 'package:material_ui/material_ui.dart';

import '../../core/widgets/app_header.dart';
import '../../data/models.dart';

class RecipePage extends StatelessWidget {
  const RecipePage({required this.recipe, super.key});

  final Recipe recipe;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      body: Column(
        children: [
          AppHeader(title: recipe.meal.title),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text(recipe.emoji, style: const TextStyle(fontSize: 72)),
                const SizedBox(height: 8),
                Text(recipe.title, style: text.headlineSmall),
                const SizedBox(height: 4),
                Text('${recipe.minutes} мин · с ${recipe.minAge} лет'),
                const SizedBox(height: 20),
                Text('Продукты', style: text.titleMedium),
                for (final ingredient in recipe.ingredients)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Row(
                      children: [
                        Expanded(child: Text(ingredient.name)),
                        Text(ingredient.amountText),
                      ],
                    ),
                  ),
                const SizedBox(height: 20),
                Text('Приготовление', style: text.titleMedium),
                for (final (index, step) in recipe.steps.indexed)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text('${index + 1}. $step'),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
