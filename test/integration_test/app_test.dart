import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:my_finance_app/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Add transaction flow', (tester) async {
    app.main();
    await tester.pumpAndSettle();

    // Нажимаем FAB для добавления
    final fab = find.byType(FloatingActionButton);
    await tester.tap(fab);
    await tester.pumpAndSettle();

    // Заполняем поля
    await tester.enterText(find.bySemanticsLabel('Title'), 'Coffee');
    await tester.enterText(find.bySemanticsLabel('Amount'), '200');

    // Добавляем
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    // Проверяем, что элемент появился
    expect(find.text('Coffee'), findsOneWidget);
  });
}
