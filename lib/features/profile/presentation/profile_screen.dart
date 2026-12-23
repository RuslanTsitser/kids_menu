import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/app_platform/app_platform.dart';
import '../../../core/design_system/app_header.dart';
import '../../../core/design_system/ios_tab_page.dart';
import '../state_manager/child_profile.dart';
import '../state_manager/profile_notifier.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPlatform.isIOS
        ? const _CupertinoProfileScreen()
        : const _MaterialProfileScreen();
  }
}

class _MaterialProfileScreen extends StatelessWidget {
  const _MaterialProfileScreen();

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<ProfileNotifier>();
    final child = profile.child;
    final text = Theme.of(context).textTheme;
    return Column(
      children: [
        const AppHeader(title: 'Ребёнок'),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              TextFormField(
                initialValue: child.name,
                decoration: const InputDecoration(
                  labelText: 'Имя',
                  border: OutlineInputBorder(),
                ),
                onChanged: (v) => profile.update(child.copyWith(name: v)),
              ),
              const SizedBox(height: 20),
              Text('Возраст: ${child.age}', style: text.titleMedium),
              Slider(
                min: 1,
                max: 10,
                divisions: 9,
                value: child.age.toDouble(),
                onChanged: (v) =>
                    profile.update(child.copyWith(age: v.round())),
              ),
              const SizedBox(height: 12),
              Text('Аллергены', style: text.titleMedium),
              const SizedBox(height: 4),
              const Text('Блюда с ними не попадут в меню'),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  for (final allergen in Allergen.values)
                    FilterChip(
                      label: Text(allergen.title),
                      selected: child.allergens.contains(allergen),
                      onSelected: (selected) => profile.update(
                        child.copyWith(
                          allergens: selected
                              ? {...child.allergens, allergen}
                              : child.allergens.difference({allergen}),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 24),
              TextFormField(
                key: const Key('excluded_field'),
                initialValue: child.excluded,
                decoration: const InputDecoration(
                  labelText: 'Что ещё нельзя',
                  hintText: 'Например: лосось, тыква',
                  border: OutlineInputBorder(),
                ),
                onChanged: (v) => profile.update(child.copyWith(excluded: v)),
              ),
              const SizedBox(height: 20),
              Text(
                'Учебный пример, не медицинская рекомендация.',
                style: text.bodySmall,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CupertinoProfileScreen extends StatelessWidget {
  const _CupertinoProfileScreen();

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<ProfileNotifier>();
    final child = profile.child;
    return IosTabPage(
      title: 'Ребёнок',
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            children: [
              CupertinoFormSection.insetGrouped(
                header: const Text('Профиль'),
                children: [
                  CupertinoTextFormFieldRow(
                    prefix: const Text('Имя'),
                    initialValue: child.name,
                    placeholder: 'Как зовут ребёнка',
                    onChanged: (v) => profile.update(child.copyWith(name: v)),
                  ),
                ],
              ),
              CupertinoListSection.insetGrouped(
                header: Text('Возраст: ${child.age}'),
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                    child: CupertinoSlider(
                      min: 1,
                      max: 10,
                      divisions: 9,
                      value: child.age.toDouble(),
                      onChanged: (v) =>
                          profile.update(child.copyWith(age: v.round())),
                    ),
                  ),
                ],
              ),
              CupertinoFormSection.insetGrouped(
                header: const Text('Аллергены'),
                footer: const Text('Блюда с ними не попадут в меню'),
                children: [
                  for (final allergen in Allergen.values)
                    CupertinoFormRow(
                      prefix: Text(allergen.title),
                      child: CupertinoSwitch(
                        value: child.allergens.contains(allergen),
                        onChanged: (selected) => profile.update(
                          child.copyWith(
                            allergens: selected
                                ? {...child.allergens, allergen}
                                : child.allergens.difference({allergen}),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              CupertinoFormSection.insetGrouped(
                header: const Text('Что ещё нельзя'),
                footer: const Text(
                  'Учебный пример, не медицинская рекомендация.',
                ),
                children: [
                  CupertinoTextFormFieldRow(
                    key: const Key('excluded_field'),
                    prefix: const Text('Продукты'),
                    initialValue: child.excluded,
                    placeholder: 'лосось, тыква',
                    onChanged: (v) =>
                        profile.update(child.copyWith(excluded: v)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
