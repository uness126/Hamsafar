import 'package:flutter_test/flutter_test.dart';

import 'package:travelmate/main.dart';

void main() {
  testWidgets('selecting a city updates its sample weather', (tester) async {
    await tester.pumpWidget(const AppBootstrap());
    await tester.pumpAndSettle();

    expect(find.text('تهران'), findsWidgets);
    expect(find.text('۲۴°'), findsWidgets);

    await tester.tap(find.text('مشهد').first);
    await tester.pumpAndSettle();

    expect(find.text('۲۹°'), findsWidgets);
    expect(find.text('صاف'), findsOneWidget);
  });
}
