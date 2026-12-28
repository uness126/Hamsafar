class AppConfig {
  const AppConfig({
    this.routingApiBaseUrl,
    this.weatherApiBaseUrl,
  });

  factory AppConfig.fromEnvironment() => AppConfig.fromValues(
        routingApiBaseUrl:
            const String.fromEnvironment('ROUTING_API_BASE_URL'),
        weatherApiBaseUrl:
            const String.fromEnvironment('WEATHER_API_BASE_URL'),
      );

  factory AppConfig.fromValues({
    String? routingApiBaseUrl,
    String? weatherApiBaseUrl,
  }) =>
      AppConfig(
        routingApiBaseUrl: _optionalHttpsUri(
          routingApiBaseUrl ?? '',
          'ROUTING_API_BASE_URL',
        ),
        weatherApiBaseUrl: _optionalHttpsUri(
          weatherApiBaseUrl ?? '',
          'WEATHER_API_BASE_URL',
        ),
      );

  final Uri? routingApiBaseUrl;
  final Uri? weatherApiBaseUrl;

  static Uri? _optionalHttpsUri(String value, String name) {
    if (value.isEmpty) return null;
    final uri = Uri.tryParse(value);
    if (uri == null ||
        uri.scheme != 'https' ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty) {
      throw FormatException('$name must be an HTTPS URL without credentials.');
    }
    return uri;
  }
}
