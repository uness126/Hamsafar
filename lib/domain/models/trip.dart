import 'city.dart';
import 'stopover.dart';

enum TransportMode { car, train, bus, walking }

enum TravelPace { relaxed, balanced, intensive }

class Trip {
  Trip({
    required this.origin,
    required this.destination,
    required this.startDate,
    required this.endDate,
    required this.transportMode,
    required this.pace,
    required Iterable<String> interests,
    Iterable<Stopover> stopovers = const [],
  })  : interests = List.unmodifiable(interests),
        stopovers = List.unmodifiable(stopovers) {
    if (origin.name.trim().isEmpty || destination.name.trim().isEmpty) {
      throw ArgumentError('Trip origin and destination are required.');
    }
    if (endDate.isBefore(startDate)) {
      throw ArgumentError('Trip end date must not be before its start date.');
    }
  }

  final City origin;
  final City destination;
  final DateTime startDate;
  final DateTime endDate;
  final TransportMode transportMode;
  final TravelPace pace;
  final List<String> interests;
  final List<Stopover> stopovers;

  int get durationInDays => endDate.difference(startDate).inDays + 1;
}
