import 'package:flutter_test/flutter_test.dart';
import 'package:travelmate/main.dart';

void main() {
  testWidgets(
    'home page displays the Iran map and weather card',
    (tester) async {
      await tester.pumpWidget(const AppBootstrap());

      expect(find.text('نقشه و آب‌وهوای ایران'), findsOneWidget);
    },
  );

  testWidgets('home page routes to the new trip form', (tester) async {
    await tester.pumpWidget(const AppBootstrap());
    await tester.pumpAndSettle();

    await tester.tap(find.text('برنامه‌ریزی سفر جدید'));
    await tester.pumpAndSettle();

    expect(find.text('مسیر سفرت را مشخص کن'), findsOneWidget);
  });
}
