import 'package:flutter/material.dart';

import '../../../domain/models/trip.dart';

class TripPreviewPage extends StatelessWidget {
  const TripPreviewPage({required this.trip, super.key});

  final Trip trip;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('خلاصه سفر')),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF145C50),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'سفر تو آماده برنامه‌ریزی است',
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '${trip.origin.name}  ←  ${trip.destination.name}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${trip.durationInDays} روز • ${_transportLabel(trip.transportMode)} • سبک ${_paceLabel(trip.pace)}',
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'علاقه‌مندی‌های انتخاب‌شده',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: trip.interests
                  .map((item) => Chip(label: Text(item)))
                  .toList(),
            ),
            const SizedBox(height: 20),
            const Text(
              'گام بعدی',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
            ),
            const SizedBox(height: 8),
            const Text(
              'در نسخه بعدی، جاذبه‌های واقعی در طول مسیر و مقصد دریافت می‌شوند و بر اساس فاصله، ساعت بازدید و مدت سفر در برنامه روزانه قرار می‌گیرند.',
              style: TextStyle(height: 1.9, color: Colors.black54),
            ),
            const SizedBox(height: 14),
            const _NextStep(
              icon: Icons.map_outlined,
              title: 'یافتن جاذبه‌ها و شهرهای بین مسیر',
            ),
            const _NextStep(
              icon: Icons.route_outlined,
              title: 'مرتب‌سازی توقف‌ها بر اساس مسیر',
            ),
            const _NextStep(
              icon: Icons.calendar_view_week_outlined,
              title: 'ساخت برنامه روزبه‌روز',
            ),
          ],
        ),
      );
}

String _transportLabel(TransportMode mode) => switch (mode) {
      TransportMode.car => 'خودرو',
      TransportMode.train => 'قطار',
      TransportMode.bus => 'اتوبوس',
      TransportMode.walking => 'پیاده',
    };

String _paceLabel(TravelPace pace) => switch (pace) {
      TravelPace.relaxed => 'آرام',
      TravelPace.balanced => 'متعادل',
      TravelPace.intensive => 'فشرده',
    };

class _NextStep extends StatelessWidget {
  const _NextStep({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 9),
        child: Row(
          children: [
            Icon(icon, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 10),
            Text(title, style: const TextStyle(fontSize: 13)),
          ],
        ),
      );
}
