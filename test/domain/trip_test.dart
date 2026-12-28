import 'package:flutter_test/flutter_test.dart';
import 'package:travelmate/domain/models/city.dart';
import 'package:travelmate/domain/models/trip.dart';

void main() {
  Trip createTrip({
    DateTime? startDate,
    DateTime? endDate,
    Iterable<String> interests = const ['طبیعت'],
  }) =>
      Trip(
        origin: const City(id: 'tehran', name: 'تهران'),
        destination: const City(id: 'shiraz', name: 'شیراز'),
        startDate: startDate ?? DateTime(2026, 7, 1),
        endDate: endDate ?? DateTime(2026, 7, 3),
        transportMode: TransportMode.car,
        pace: TravelPace.balanced,
        interests: interests,
      );

  test('trip duration includes both start and end dates', () {
    expect(createTrip().durationInDays, 3);
  });

  test('trip rejects an end date before its start date', () {
    expect(
      () => createTrip(
        startDate: DateTime(2026, 7, 3),
        endDate: DateTime(2026, 7, 1),
      ),
      throwsArgumentError,
    );
  });

  test('trip copies its interests into an immutable list', () {
    final source = <String>['طبیعت'];
    final trip = createTrip(interests: source);
    source.add('موزه‌ها');

    expect(trip.interests, ['طبیعت']);
    expect(() => trip.interests.add('موزه‌ها'), throwsUnsupportedError);
  });
}
