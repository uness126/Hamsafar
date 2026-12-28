import 'package:flutter_test/flutter_test.dart';
import 'package:travelmate/app/app_controller.dart';
import 'package:travelmate/core/errors/app_failure.dart';
import 'package:travelmate/data/repositories/sample_city_weather_repository.dart';
import 'package:travelmate/domain/models/city_weather.dart';
import 'package:travelmate/domain/repositories/city_weather_repository.dart';

void main() {
  test('controller loads sample weather and changes selected city', () async {
    final controller = AppController(
      cityWeatherRepository: const SampleCityWeatherRepository(),
    );
    addTearDown(controller.dispose);

    await controller.loadCityWeather();

    expect(controller.weatherStatus, LoadStatus.success);
    expect(controller.cityWeather, hasLength(6));
    expect(controller.selectedCityId, 'tabriz');
    expect(
      controller.cityWeather.every((item) => item.forecast.isSample),
      isTrue,
    );

    controller.selectCity('mashhad');
    expect(controller.selectedCityId, 'mashhad');
    controller.selectCity('missing');
    expect(controller.selectedCityId, 'mashhad');
  });

  test('controller exposes repository failures for retry UI', () async {
    final controller = AppController(
      cityWeatherRepository: _FailingCityWeatherRepository(),
    );
    addTearDown(controller.dispose);

    await controller.loadCityWeather();

    expect(controller.weatherStatus, LoadStatus.failure);
    expect(controller.weatherFailure, isA<NetworkFailure>());
  });
}

class _FailingCityWeatherRepository implements CityWeatherRepository {
  @override
  Future<AppResult<List<CityWeather>>> fetchCityWeather() async =>
      const AppError(NetworkFailure());
}
