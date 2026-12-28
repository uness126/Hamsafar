enum WeatherCondition { sunny, clear, cloudy, hot, rainy, unknown }

class WeatherForecast {
  const WeatherForecast({
    required this.temperatureCelsius,
    required this.condition,
    required this.isSample,
    this.issuedAt,
  });

  final double temperatureCelsius;
  final WeatherCondition condition;
  final bool isSample;
  final DateTime? issuedAt;
}
