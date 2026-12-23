import 'dart:typed_data';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/app_platform/app_platform.dart';
import '../../../core/design_system/app_header.dart';
import '../../../core/design_system/app_route.dart';
import '../../camera/presentation/camera_screen.dart';
import '../state_manager/menu_notifier.dart';
import '../state_manager/recipe.dart';

class RecipeScreen extends StatelessWidget {
  const RecipeScreen({required this.recipe, super.key});

  final Recipe recipe;

  @override
  Widget build(BuildContext context) {
    return AppPlatform.isIOS
        ? _CupertinoRecipeScreen(recipe: recipe)
        : _MaterialRecipeScreen(recipe: recipe);
  }
}

class _MaterialRecipeScreen extends StatelessWidget {
  const _MaterialRecipeScreen({required this.recipe});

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
                _MaterialDishPhoto(recipe: recipe),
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

class _MaterialDishPhoto extends StatelessWidget {
  const _MaterialDishPhoto({required this.recipe});

  final Recipe recipe;

  Future<void> _takePhoto(BuildContext context) async {
    final menu = context.read<MenuNotifier>();
    final photo = await Navigator.of(context)
        .push(appPageRoute<Uint8List>((_) => const CameraScreen()));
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

class _CupertinoRecipeScreen extends StatelessWidget {
  const _CupertinoRecipeScreen({required this.recipe});

  final Recipe recipe;

  Future<void> _takePhoto(BuildContext context) async {
    final menu = context.read<MenuNotifier>();
    final photo = await Navigator.of(context)
        .push(appPageRoute<Uint8List>((_) => const CameraScreen()));
    if (photo != null) menu.addPhoto(recipe, photo);
  }

  @override
  Widget build(BuildContext context) {
    final photo = context.watch<MenuNotifier>().photoOf(recipe);
    final text = CupertinoTheme.of(context).textTheme;
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      navigationBar: CupertinoNavigationBar(
        middle: Text(recipe.meal.title),
        previousPageTitle: 'Меню',
      ),
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.only(
            bottom: MediaQuery.paddingOf(context).bottom + 24,
          ),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (photo == null)
                    Text(recipe.emoji, style: const TextStyle(fontSize: 72))
                  else
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.memory(
                        photo,
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  const SizedBox(height: 12),
                  Text(recipe.title, style: text.navLargeTitleTextStyle),
                  const SizedBox(height: 4),
                  Text(
                    '${recipe.minutes} мин · с ${recipe.minAge} лет',
                    style: text.textStyle.copyWith(
                      color: CupertinoColors.secondaryLabel.resolveFrom(
                        context,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  CupertinoButton.tinted(
                    onPressed: () => _takePhoto(context),
                    child: Text(
                      photo == null ? 'Сфотографировать блюдо' : 'Переснять',
                    ),
                  ),
                ],
              ),
            ),
            CupertinoListSection.insetGrouped(
              header: const Text('Продукты'),
              children: [
                for (final ingredient in recipe.ingredients)
                  CupertinoListTile.notched(
                    title: Text(ingredient.name),
                    additionalInfo: Text(ingredient.amountText),
                  ),
              ],
            ),
            CupertinoListSection.insetGrouped(
              header: const Text('Приготовление'),
              children: [
                for (final (index, step) in recipe.steps.indexed)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text('${index + 1}. $step'),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
