import '../../core/errors/app_failure.dart';
import '../models/city_weather.dart';

abstract interface class CityWeatherRepository {
  Future<AppResult<List<CityWeather>>> fetchCityWeather();
}
