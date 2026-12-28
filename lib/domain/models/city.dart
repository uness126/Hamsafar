import 'coordinates.dart';

class City {
  const City({
    required this.id,
    required this.name,
    this.coordinates,
  }) : assert(id != '');

  final String id;
  final String name;
  final Coordinates? coordinates;
}
