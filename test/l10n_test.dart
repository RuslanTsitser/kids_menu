import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void main() {
  testWidgets('английская локаль показывает меню на английском', (
    tester,
  ) async {
    await pumpOnPhone(tester, phones.first, locale: const Locale('en'));
    await tester.pumpAndSettle();

    expect(find.text('Weekly menu'), findsOneWidget);
    expect(find.text('Menu'), findsOneWidget);
    expect(find.text('Shopping'), findsOneWidget);
    expect(find.text('Child'), findsOneWidget);
    expect(find.text('Mon'), findsOneWidget);
    expect(find.text('Breakfast · 10 min'), findsOneWidget);
  });

  testWidgets('переключатель языка меняет интерфейс на английский', (
    tester,
  ) async {
    await pumpOnPhone(tester, phones.first, locale: const Locale('ru'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Ребёнок'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    expect(find.text('Child'), findsWidgets);
    expect(find.text('Language'), findsOneWidget);
    await tester.tap(find.text('Menu'));
    await tester.pumpAndSettle();
    expect(find.text('Weekly menu'), findsOneWidget);
  });
}
