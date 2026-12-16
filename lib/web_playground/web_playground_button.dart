import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'mock_config.dart';

/// Кнопка с колбой: открывает сценарии заглушек. На телефоне её нет.
class WebPlaygroundButton extends StatelessWidget {
  const WebPlaygroundButton({super.key});

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb) return const SizedBox.shrink();
    return IconButton(
      tooltip: 'Сценарии заглушек',
      icon: const Icon(Icons.science_outlined),
      onPressed: () => showModalBottomSheet<void>(
        context: context,
        builder: (_) => const _PlaygroundSheet(),
      ),
    );
  }
}

class _PlaygroundSheet extends StatelessWidget {
  const _PlaygroundSheet();

  @override
  Widget build(BuildContext context) {
    final config = MockConfig.instance;
    return ListenableBuilder(
      listenable: config,
      builder: (context, _) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Сценарии заглушек',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              SwitchListTile(
                title: const Text('Доступ к камере разрешён'),
                value: config.cameraGranted,
                onChanged: (value) => config.cameraGranted = value,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
