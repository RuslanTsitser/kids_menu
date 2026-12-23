import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/design_system/app_header.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/l10n/locale_notifier.dart';
import '../state_manager/child_profile.dart';
import '../state_manager/profile_notifier.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<ProfileNotifier>();
    final locales = context.watch<LocaleNotifier>();
    final child = profile.child;
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final selectedLanguage =
        (locales.locale ?? Localizations.localeOf(context)).languageCode;
    return Column(
      children: [
        AppHeader(title: l10n.navChild),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              TextFormField(
                initialValue: child.name,
                decoration: InputDecoration(
                  labelText: l10n.childName,
                  border: const OutlineInputBorder(),
                ),
                onChanged: (v) => profile.update(child.copyWith(name: v)),
              ),
              const SizedBox(height: 20),
              Text(l10n.ageLabel(child.age), style: text.titleMedium),
              Slider(
                min: 1,
                max: 10,
                divisions: 9,
                value: child.age.toDouble(),
                onChanged: (v) =>
                    profile.update(child.copyWith(age: v.round())),
              ),
              const SizedBox(height: 12),
              Text(l10n.allergens, style: text.titleMedium),
              const SizedBox(height: 4),
              Text(l10n.allergensHint),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  for (final allergen in Allergen.values)
                    FilterChip(
                      label: Text(allergen.title(l10n)),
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
                decoration: InputDecoration(
                  labelText: l10n.excludedLabel,
                  hintText: l10n.excludedHint,
                  border: const OutlineInputBorder(),
                ),
                onChanged: (v) => profile.update(child.copyWith(excluded: v)),
              ),
              const SizedBox(height: 24),
              Text(l10n.language, style: text.titleMedium),
              const SizedBox(height: 8),
              SegmentedButton<String>(
                segments: [
                  ButtonSegment(value: 'ru', label: Text(l10n.languageRu)),
                  ButtonSegment(value: 'en', label: Text(l10n.languageEn)),
                ],
                selected: {selectedLanguage == 'en' ? 'en' : 'ru'},
                onSelectionChanged: (value) =>
                    locales.setLocale(Locale(value.first)),
              ),
              const SizedBox(height: 20),
              Text(l10n.disclaimer, style: text.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}
