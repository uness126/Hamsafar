import 'package:flutter/material.dart';

class IranMapWeatherCard extends StatefulWidget {
  const IranMapWeatherCard({super.key});

  @override
  State<IranMapWeatherCard> createState() => _IranMapWeatherCardState();
}

class _IranMapWeatherCardState extends State<IranMapWeatherCard> {
  IranCityWeather _selectedCity = iranCityWeather.first;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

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
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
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
          LayoutBuilder(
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
                          fillColor: colorScheme.primaryContainer.withValues(alpha: 0.72),
                          borderColor: colorScheme.primary.withValues(alpha: 0.42),
                        ),
                      ),
                    ),
                    for (final city in iranCityWeather)
                      Positioned(
                        left: constraints.maxWidth * city.x - 34,
                        top: mapHeight * city.y - 28,
                        child: _CityMarker(
                          city: city,
                          selected: city.name == _selectedCity.name,
                          onTap: () => setState(() => _selectedCity = city),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.55),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Icon(_selectedCity.icon, color: colorScheme.primary, size: 30),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _selectedCity.name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        _selectedCity.condition,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  '${_persianDigits(_selectedCity.temperature.toString())}°',
                  style: TextStyle(
                    color: colorScheme.primary,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 9),
          const Text(
            'دماها نمایشی هستند و پیش‌بینی زنده محسوب نمی‌شوند.',
            style: TextStyle(fontSize: 11, color: Colors.black45),
          ),
        ],
      ),
    );
  }
}

class _CityMarker extends StatelessWidget {
  const _CityMarker({
    required this.city,
    required this.selected,
    required this.onTap,
  });

  final IranCityWeather city;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      selected: selected,
      label: 'آب‌وهوای نمونه ${city.name}',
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
                city.icon,
                size: 17,
                color: selected ? Colors.white : colorScheme.primary,
              ),
              Text(
                '${_persianDigits(city.temperature.toString())}°',
                style: TextStyle(
                  color: selected ? Colors.white : const Color(0xFF26342E),
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                city.name,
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

class IranCityWeather {
  const IranCityWeather({
    required this.name,
    required this.temperature,
    required this.condition,
    required this.icon,
    required this.x,
    required this.y,
  });

  final String name;
  final int temperature;
  final String condition;
  final IconData icon;
  final double x;
  final double y;
}

const iranCityWeather = [
  IranCityWeather(
    name: 'تبریز',
    temperature: 18,
    condition: 'نیمه‌ابری',
    icon: Icons.cloud_queue_rounded,
    x: 0.24,
    y: 0.24,
  ),
  IranCityWeather(
    name: 'تهران',
    temperature: 24,
    condition: 'آفتابی',
    icon: Icons.wb_sunny_rounded,
    x: 0.49,
    y: 0.36,
  ),
  IranCityWeather(
    name: 'مشهد',
    temperature: 29,
    condition: 'صاف',
    icon: Icons.wb_sunny_outlined,
    x: 0.76,
    y: 0.31,
  ),
  IranCityWeather(
    name: 'اصفهان',
    temperature: 26,
    condition: 'آفتابی',
    icon: Icons.wb_sunny_rounded,
    x: 0.48,
    y: 0.56,
  ),
  IranCityWeather(
    name: 'شیراز',
    temperature: 31,
    condition: 'صاف',
    icon: Icons.wb_sunny_outlined,
    x: 0.43,
    y: 0.73,
  ),
  IranCityWeather(
    name: 'اهواز',
    temperature: 35,
    condition: 'گرم',
    icon: Icons.thermostat_rounded,
    x: 0.27,
    y: 0.67,
  ),
];

class _IranMapPainter extends CustomPainter {
  const _IranMapPainter({
    required this.fillColor,
    required this.borderColor,
  });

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
      (const Offset(0.30, 0.18), const Offset(0.34, 0.38)),
      (const Offset(0.50, 0.15), const Offset(0.49, 0.41)),
      (const Offset(0.70, 0.21), const Offset(0.62, 0.42)),
      (const Offset(0.22, 0.48), const Offset(0.43, 0.51)),
      (const Offset(0.50, 0.45), const Offset(0.67, 0.61)),
      (const Offset(0.34, 0.62), const Offset(0.45, 0.78)),
      (const Offset(0.58, 0.64), const Offset(0.70, 0.76)),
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

String _persianDigits(String value) {
  const latin = '0123456789';
  const persian = '۰۱۲۳۴۵۶۷۸۹';
  return value.split('').map((character) {
    final index = latin.indexOf(character);
    return index == -1 ? character : persian[index];
  }).join();
}
