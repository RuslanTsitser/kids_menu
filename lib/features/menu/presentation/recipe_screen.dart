import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/design_system/app_header.dart';
import '../../../core/l10n/l10n.dart';
import '../../camera/presentation/camera_screen.dart';
import '../state_manager/menu_notifier.dart';
import '../state_manager/recipe.dart';

class RecipeScreen extends StatelessWidget {
  const RecipeScreen({required this.recipe, super.key});

  final Recipe recipe;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    return Scaffold(
      body: Column(
        children: [
          AppHeader(title: recipe.meal.title(l10n)),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _DishPhoto(recipe: recipe),
                const SizedBox(height: 8),
                Text(recipe.localizedTitle(context), style: text.headlineSmall),
                const SizedBox(height: 4),
                Text(l10n.recipeMeta(recipe.minutes, recipe.minAge)),
                const SizedBox(height: 20),
                Text(l10n.ingredients, style: text.titleMedium),
                for (final ingredient in recipe.ingredients)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(ingredient.localizedName(context)),
                        ),
                        Text(ingredient.localizedAmount(l10n)),
                      ],
                    ),
                  ),
                const SizedBox(height: 20),
                Text(l10n.cooking, style: text.titleMedium),
                for (final (index, step)
                    in recipe.localizedSteps(context).indexed)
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
    final l10n = context.l10n;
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
          label: Text(photo == null ? l10n.takePhoto : l10n.retakePhoto),
          onPressed: () => _takePhoto(context),
        ),
      ],
    );
  }
}
