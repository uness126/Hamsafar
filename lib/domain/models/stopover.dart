import 'attraction.dart';
import 'city.dart';

class Stopover {
  const Stopover({
    required this.city,
    required this.order,
    this.attraction,
  }) : assert(order >= 0);

  final City city;
  final int order;
  final Attraction? attraction;
}
