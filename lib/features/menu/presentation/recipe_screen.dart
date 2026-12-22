import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/design_system/app_header.dart';
import '../../camera/presentation/camera_screen.dart';
import '../state_manager/menu_notifier.dart';
import '../state_manager/recipe.dart';

class RecipeScreen extends StatelessWidget {
  const RecipeScreen({required this.recipe, super.key});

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
                _DishPhoto(recipe: recipe),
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

class _DishPhoto extends StatelessWidget {
  const _DishPhoto({required this.recipe});

  final Recipe recipe;

  Future<void> _takePhoto(BuildContext context) async {
    final menu = context.read<MenuNotifier>();
    final photo = await Navigator.of(
      context,
    ).push(MaterialPageRoute<Uint8List>(builder: (_) => const CameraScreen()));
    if (photo != null) menu.addPhoto(recipe, photo);
  }

  @override
  Widget build(BuildContext context) {
    final photo = context.watch<MenuNotifier>().photoOf(recipe);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (photo == null)
          Text(recipe.emoji, style: const TextStyle(fontSize: 72))
        else
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.memory(
              photo,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          icon: const Icon(Icons.camera_alt),
          label: Text(photo == null ? 'Сфотографировать блюдо' : 'Переснять'),
          onPressed: () => _takePhoto(context),
        ),
      ],
    );
  }
}
