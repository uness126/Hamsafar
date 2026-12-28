import 'coordinates.dart';

class TravelRoute {
  TravelRoute({
    required this.geometry,
    required this.distanceMeters,
    required this.durationSeconds,
  })  : assert(distanceMeters >= 0),
        assert(durationSeconds >= 0),
        geometry = List.unmodifiable(geometry);

  final List<Coordinates> geometry;
  final double distanceMeters;
  final int durationSeconds;
}
