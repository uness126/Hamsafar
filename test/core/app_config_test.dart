import 'package:flutter_test/flutter_test.dart';
import 'package:travelmate/core/config/app_config.dart';

void main() {
  test('empty service URLs remain unconfigured', () {
    final config = AppConfig.fromValues();

    expect(config.routingApiBaseUrl, isNull);
    expect(config.weatherApiBaseUrl, isNull);
  });

  test('accepts HTTPS service URLs without embedding credentials', () {
    final config = AppConfig.fromValues(
      routingApiBaseUrl: 'https://routing.example.test/v1',
    );

    expect(config.routingApiBaseUrl?.host, 'routing.example.test');
  });

  test('rejects non-HTTPS or credential-bearing service URLs', () {
    expect(
      () => AppConfig.fromValues(
        weatherApiBaseUrl: 'http://weather.example.test',
      ),
      throwsFormatException,
    );
    expect(
      () => AppConfig.fromValues(
        weatherApiBaseUrl: 'https://user:password@weather.example.test',
      ),
      throwsFormatException,
    );
  });
}
