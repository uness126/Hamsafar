import '../../core/errors/app_failure.dart';
import '../../domain/models/city.dart';
import '../../domain/models/city_weather.dart';
import '../../domain/models/coordinates.dart';
import '../../domain/models/weather_forecast.dart';
import '../../domain/repositories/city_weather_repository.dart';

class SampleCityWeatherRepository implements CityWeatherRepository {
  const SampleCityWeatherRepository();

  static const _sampleWeather = [
    (
      id: 'tabriz',
      name: 'تبریز',
      latitude: 38.08,
      longitude: 46.29,
      temperature: 18.0,
      condition: WeatherCondition.cloudy,
    ),
    (
      id: 'tehran',
      name: 'تهران',
      latitude: 35.69,
      longitude: 51.39,
      temperature: 24.0,
      condition: WeatherCondition.clear,
    ),
    (
      id: 'mashhad',
      name: 'مشهد',
      latitude: 36.30,
      longitude: 59.60,
      temperature: 29.0,
      condition: WeatherCondition.clear,
    ),
    (
      id: 'isfahan',
      name: 'اصفهان',
      latitude: 32.65,
      longitude: 51.67,
      temperature: 26.0,
      condition: WeatherCondition.clear,
    ),
    (
      id: 'shiraz',
      name: 'شیراز',
      latitude: 29.59,
      longitude: 52.58,
      temperature: 31.0,
      condition: WeatherCondition.clear,
    ),
    (
      id: 'ahvaz',
      name: 'اهواز',
      latitude: 31.32,
      longitude: 48.67,
      temperature: 35.0,
      condition: WeatherCondition.hot,
    ),
  ];

  @override
  Future<AppResult<List<CityWeather>>> fetchCityWeather() async =>
      AppSuccess(
        List.unmodifiable(
          _sampleWeather.map(
            (item) => CityWeather(
              city: City(
                id: item.id,
                name: item.name,
                coordinates: Coordinates(
                  latitude: item.latitude,
                  longitude: item.longitude,
                ),
              ),
              forecast: WeatherForecast(
                temperatureCelsius: item.temperature,
                condition: item.condition,
                isSample: true,
              ),
            ),
          ),
        ),
      );
}
