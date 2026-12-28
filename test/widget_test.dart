import 'package:flutter_test/flutter_test.dart';
import 'package:travelmate/main.dart';

void main() {
  testWidgets(
    'home page displays the Iran map and weather card',
    (tester) async {
      await tester.pumpWidget(const TravelMateApp());

      expect(find.text('نقشه و آب‌وهوای ایران'), findsOneWidget);
    },
  );
}
