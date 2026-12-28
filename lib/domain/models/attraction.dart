import 'coordinates.dart';

class Attraction {
  const Attraction({
    required this.id,
    required this.name,
    required this.cityId,
    this.coordinates,
  }) : assert(id != '');

  final String id;
  final String name;
  final String cityId;
  final Coordinates? coordinates;
}
