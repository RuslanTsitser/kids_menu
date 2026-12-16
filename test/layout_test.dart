import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void main() {
  for (final phone in phones) {
    testWidgets('${phone.name}: заголовок не под вырезом', (tester) async {
      await pumpOnPhone(tester, phone);

      final title = tester.getRect(find.text('Меню на неделю'));
      expect(title.top, greaterThanOrEqualTo(phone.portraitPadding.top));
    });

    testWidgets('${phone.name}: клавиатура не закрывает поле', (tester) async {
      await pumpOnPhone(tester, phone);
      await tester.tap(find.text('Ребёнок'));
      await tester.pumpAndSettle();

      final field = find.byKey(const Key('excluded_field'));
      await tester.tap(field);
      final keyboard = phone.keyboardHeight(Orientation.portrait)!;
      tester.view.viewInsets = FakeViewPadding(bottom: keyboard);
      await tester.pumpAndSettle();

      final keyboardTop = phone.portraitSize.height - keyboard;
      expect(tester.getRect(field).bottom, lessThanOrEqualTo(keyboardTop));
    });
  }
}
