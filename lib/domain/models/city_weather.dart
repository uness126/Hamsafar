import 'city.dart';
import 'weather_forecast.dart';

class CityWeather {
  const CityWeather({required this.city, required this.forecast});

  final City city;
  final WeatherForecast forecast;
}
