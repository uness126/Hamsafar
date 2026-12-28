import 'package:flutter/foundation.dart';

import '../core/errors/app_failure.dart';
import '../domain/models/city_weather.dart';
import '../domain/repositories/city_weather_repository.dart';

enum LoadStatus { initial, loading, success, failure }

class AppController extends ChangeNotifier {
  AppController({required CityWeatherRepository cityWeatherRepository})
      : _cityWeatherRepository = cityWeatherRepository;

  final CityWeatherRepository _cityWeatherRepository;
  LoadStatus _weatherStatus = LoadStatus.initial;
  List<CityWeather> _cityWeather = const [];
  AppFailure? _weatherFailure;
  String? _selectedCityId;
  bool _disposed = false;

  LoadStatus get weatherStatus => _weatherStatus;
  List<CityWeather> get cityWeather => _cityWeather;
  AppFailure? get weatherFailure => _weatherFailure;
  String? get selectedCityId => _selectedCityId;

  Future<void> loadCityWeather() async {
    if (_weatherStatus == LoadStatus.loading ||
        _weatherStatus == LoadStatus.success) {
      return;
    }
    _weatherStatus = LoadStatus.loading;
    _weatherFailure = null;
    _notifyIfAlive();

    final result = await _cityWeatherRepository.fetchCityWeather();
    if (_disposed) return;
    switch (result) {
      case AppSuccess<List<CityWeather>>(:final value):
        _cityWeather = List.unmodifiable(value);
        _selectedCityId ??= value.isEmpty ? null : value.first.city.id;
        _weatherStatus = LoadStatus.success;
      case AppError<List<CityWeather>>(:final failure):
        _weatherFailure = failure;
        _weatherStatus = LoadStatus.failure;
    }
    _notifyIfAlive();
  }

  void selectCity(String cityId) {
    if (_cityWeather.every((item) => item.city.id != cityId)) return;
    _selectedCityId = cityId;
    _notifyIfAlive();
  }

  void retryCityWeather() {
    if (_weatherStatus == LoadStatus.failure) {
      _weatherStatus = LoadStatus.initial;
      loadCityWeather();
    }
  }

  void _notifyIfAlive() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
