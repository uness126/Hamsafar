import 'package:flutter/material.dart';

import '../../../app/app_controller.dart';
import '../../../app/app_dependencies.dart';
import '../../../core/errors/app_failure.dart';
import '../../../domain/models/city_weather.dart';
import '../../../domain/models/weather_forecast.dart';

class IranMapWeatherCard extends StatelessWidget {
  const IranMapWeatherCard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AppDependencies.of(context).controller;
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final colorScheme = Theme.of(context).colorScheme;
        final selected = _selectedCityWeather(controller);

        return Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: const Color(0xFFE8ECE8)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'نقشه و آب‌وهوای ایران',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF3D8),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'نمونه',
                      style: TextStyle(
                        color: Color(0xFF8A5A00),
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              const Text(
                'برای دیدن وضعیت نمونه هر شهر، نشانگر آن را انتخاب کن.',
                style: TextStyle(fontSize: 12, color: Colors.black54),
              ),
              const SizedBox(height: 14),
              switch (controller.weatherStatus) {
                LoadStatus.initial || LoadStatus.loading => const SizedBox(
                    height: 250,
                    child: Center(child: CircularProgressIndicator()),
                  ),
                LoadStatus.failure => _WeatherError(
                    failure: controller.weatherFailure!,
                    onRetry: controller.retryCityWeather,
                  ),
                LoadStatus.success when controller.cityWeather.isEmpty =>
                  const SizedBox(
                    height: 150,
                    child: Center(child: Text('داده آب‌وهوا در دسترس نیست.')),
                  ),
                LoadStatus.success => LayoutBuilder(
                    builder: (context, constraints) {
                      const mapHeight = 250.0;
                      return SizedBox(
                        height: mapHeight,
                        child: Stack(
                          clipBehavior: Clip.hardEdge,
                          children: [
                            Positioned.fill(
                              child: CustomPaint(
                                painter: _IranMapPainter(
                                  fillColor: colorScheme.primaryContainer
                                      .withValues(alpha: 0.72),
                                  borderColor: colorScheme.primary.withValues(
                                    alpha: 0.42,
                                  ),
                                ),
                              ),
                            ),
                            for (final item in controller.cityWeather)
                              _positionMarker(
                                context,
                                item,
                                constraints.maxWidth,
                                mapHeight,
                                controller.selectedCityId == item.city.id,
                                () => controller.selectCity(item.city.id),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
              },
              if (selected != null) ...[
                const SizedBox(height: 12),
                _SelectedCityWeather(cityWeather: selected),
              ],
              const SizedBox(height: 9),
              const Text(
                'دماها نمایشی هستند و پیش‌بینی زنده محسوب نمی‌شوند.',
                style: TextStyle(fontSize: 11, color: Colors.black45),
              ),
            ],
          ),
        );
      },
    );
  }

  CityWeather? _selectedCityWeather(AppController controller) {
    for (final item in controller.cityWeather) {
      if (item.city.id == controller.selectedCityId) return item;
    }
    return null;
  }

  Widget _positionMarker(
    BuildContext context,
    CityWeather cityWeather,
    double mapWidth,
    double mapHeight,
    bool selected,
    VoidCallback onTap,
  ) {
    final position =
        _cityMapPositions[cityWeather.city.id] ?? const Offset(.5, .5);
    return Positioned(
      left: mapWidth * position.dx - 34,
      top: mapHeight * position.dy - 28,
      child: _CityMarker(
        cityWeather: cityWeather,
        selected: selected,
        onTap: onTap,
      ),
    );
  }
}

class _SelectedCityWeather extends StatelessWidget {
  const _SelectedCityWeather({required this.cityWeather});

  final CityWeather cityWeather;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final forecast = cityWeather.forecast;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(
            _conditionIcon(forecast.condition),
            color: colorScheme.primary,
            size: 30,
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cityWeather.city.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 3),
                Text(
                  _conditionLabel(forecast.condition),
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),
          Text(
            '${_persianDigits(forecast.temperatureCelsius.round().toString())}°',
            style: TextStyle(
              color: colorScheme.primary,
              fontSize: 24,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _WeatherError extends StatelessWidget {
  const _WeatherError({required this.failure, required this.onRetry});

  final AppFailure failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => SizedBox(
        height: 170,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_failureLabel(failure)),
              const SizedBox(height: 8),
              TextButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('تلاش دوباره'),
              ),
            ],
          ),
        ),
      );
}

class _CityMarker extends StatelessWidget {
  const _CityMarker({
    required this.cityWeather,
    required this.selected,
    required this.onTap,
  });

  final CityWeather cityWeather;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final forecast = cityWeather.forecast;
    return Semantics(
      button: true,
      selected: selected,
      label: 'آب‌وهوای نمونه ${cityWeather.city.name}',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          width: 68,
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 3),
          decoration: BoxDecoration(
            color: selected ? colorScheme.primary : Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? colorScheme.primary : const Color(0xFFDDE5DF),
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x16000000),
                blurRadius: 5,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                _conditionIcon(forecast.condition),
                size: 17,
                color: selected ? Colors.white : colorScheme.primary,
              ),
              Text(
                '${_persianDigits(forecast.temperatureCelsius.round().toString())}°',
                style: TextStyle(
                  color: selected ? Colors.white : const Color(0xFF26342E),
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                cityWeather.city.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: selected ? Colors.white : const Color(0xFF26342E),
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

const _cityMapPositions = <String, Offset>{
  'tabriz': Offset(.24, .24),
  'tehran': Offset(.49, .36),
  'mashhad': Offset(.76, .31),
  'isfahan': Offset(.48, .56),
  'shiraz': Offset(.43, .73),
  'ahvaz': Offset(.27, .67),
};

IconData _conditionIcon(WeatherCondition condition) => switch (condition) {
      WeatherCondition.sunny => Icons.wb_sunny_rounded,
      WeatherCondition.clear => Icons.wb_sunny_rounded,
      WeatherCondition.cloudy => Icons.cloud_queue_rounded,
      WeatherCondition.hot => Icons.thermostat_rounded,
      WeatherCondition.rainy => Icons.water_drop_outlined,
      WeatherCondition.unknown => Icons.cloud_outlined,
    };

String _conditionLabel(WeatherCondition condition) => switch (condition) {
      WeatherCondition.sunny => 'آفتابی',
      WeatherCondition.clear => 'صاف',
      WeatherCondition.cloudy => 'نیمه‌ابری',
      WeatherCondition.hot => 'گرم',
      WeatherCondition.rainy => 'بارانی',
      WeatherCondition.unknown => 'نامشخص',
    };

String _failureLabel(AppFailure failure) => switch (failure) {
      NetworkFailure() => 'ارتباط با سرویس برقرار نشد.',
      NotFoundFailure() => 'اطلاعات موردنظر پیدا نشد.',
      InvalidDataFailure() => 'پاسخ سرویس قابل‌استفاده نیست.',
      ConfigurationFailure() => 'تنظیمات سرویس کامل نیست.',
      UnexpectedFailure() => 'دریافت اطلاعات با خطا روبه‌رو شد.',
    };

String _persianDigits(String value) {
  const latin = '0123456789';
  const persian = '۰۱۲۳۴۵۶۷۸۹';
  return value.split('').map((character) {
    final index = latin.indexOf(character);
    return index == -1 ? character : persian[index];
  }).join();
}

class _IranMapPainter extends CustomPainter {
  const _IranMapPainter({required this.fillColor, required this.borderColor});

  final Color fillColor;
  final Color borderColor;

  @override
  void paint(Canvas canvas, Size size) {
    final outline = Path()
      ..moveTo(size.width * 0.18, size.height * 0.13)
      ..lineTo(size.width * 0.31, size.height * 0.08)
      ..lineTo(size.width * 0.43, size.height * 0.12)
      ..lineTo(size.width * 0.55, size.height * 0.09)
      ..lineTo(size.width * 0.65, size.height * 0.15)
      ..lineTo(size.width * 0.76, size.height * 0.17)
      ..lineTo(size.width * 0.88, size.height * 0.25)
      ..lineTo(size.width * 0.84, size.height * 0.36)
      ..lineTo(size.width * 0.90, size.height * 0.45)
      ..lineTo(size.width * 0.85, size.height * 0.57)
      ..lineTo(size.width * 0.77, size.height * 0.66)
      ..lineTo(size.width * 0.73, size.height * 0.78)
      ..lineTo(size.width * 0.62, size.height * 0.88)
      ..lineTo(size.width * 0.51, size.height * 0.84)
      ..lineTo(size.width * 0.42, size.height * 0.79)
      ..lineTo(size.width * 0.33, size.height * 0.84)
      ..lineTo(size.width * 0.25, size.height * 0.76)
      ..lineTo(size.width * 0.18, size.height * 0.72)
      ..lineTo(size.width * 0.14, size.height * 0.61)
      ..lineTo(size.width * 0.10, size.height * 0.53)
      ..lineTo(size.width * 0.15, size.height * 0.43)
      ..lineTo(size.width * 0.10, size.height * 0.34)
      ..lineTo(size.width * 0.15, size.height * 0.25)
      ..close();
    canvas.drawPath(outline, Paint()..color = fillColor);
    canvas.drawPath(
      outline,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    final contourPaint = Paint()
      ..color = borderColor.withValues(alpha: 0.28)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    const dividers = [
      (Offset(.30, .18), Offset(.34, .38)),
      (Offset(.50, .15), Offset(.49, .41)),
      (Offset(.70, .21), Offset(.62, .42)),
      (Offset(.22, .48), Offset(.43, .51)),
      (Offset(.50, .45), Offset(.67, .61)),
      (Offset(.34, .62), Offset(.45, .78)),
      (Offset(.58, .64), Offset(.70, .76)),
    ];
    for (final (start, end) in dividers) {
      canvas.drawLine(
        Offset(start.dx * size.width, start.dy * size.height),
        Offset(end.dx * size.width, end.dy * size.height),
        contourPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _IranMapPainter oldDelegate) =>
      oldDelegate.fillColor != fillColor ||
      oldDelegate.borderColor != borderColor;
}
