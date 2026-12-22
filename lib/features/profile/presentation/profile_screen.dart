import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/design_system/app_header.dart';
import '../state_manager/child_profile.dart';
import '../state_manager/profile_notifier.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
