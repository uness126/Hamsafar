import 'package:flutter/material.dart';

import '../../../app/app_router.dart';
import '../../../domain/models/city.dart';
import '../../../domain/models/trip.dart';

class TripFormPage extends StatefulWidget {
  const TripFormPage({super.key});

  @override
  State<TripFormPage> createState() => _TripFormPageState();
}

class _TripFormPageState extends State<TripFormPage> {
  final _origin = TextEditingController();
  final _destination = TextEditingController();
  DateTime? _start;
  DateTime? _end;
  TransportMode _transport = TransportMode.car;
  TravelPace _pace = TravelPace.balanced;
  final Set<String> _interests = {'مکان‌های تاریخی', 'موزه‌ها'};

  @override
  void dispose() {
    _origin.dispose();
    _destination.dispose();
    super.dispose();
  }

  String _dateLabel(DateTime? date) => date == null
      ? 'انتخاب تاریخ'
      : '${date.year}/${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}';

  Future<void> _pickDate(bool isStart) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: (isStart ? _start : _end) ?? now,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: DateTime(now.year + 3),
      helpText: isStart ? 'تاریخ شروع سفر' : 'تاریخ پایان سفر',
    );
    if (picked == null || !mounted) return;
    setState(() {
      if (isStart) {
        _start = picked;
        if (_end != null && _end!.isBefore(picked)) _end = null;
      } else {
        _end = picked;
      }
    });
  }

  void _createPlan() {
    final originName = _origin.text.trim();
    final destinationName = _destination.text.trim();
    if (originName.isEmpty || destinationName.isEmpty) {
      _showMessage('مبدأ و مقصد را وارد کن.');
      return;
    }
    if (_start == null || _end == null || _end!.isBefore(_start!)) {
      _showMessage('تاریخ شروع و پایان معتبر را انتخاب کن.');
      return;
    }
    final trip = Trip(
      origin: City(id: 'origin', name: originName),
      destination: City(id: 'destination', name: destinationName),
      startDate: _start!,
      endDate: _end!,
      transportMode: _transport,
      pace: _pace,
      interests: _interests,
    );
    Navigator.of(context).pushNamed(AppRoutes.tripPreview, arguments: trip);
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text(
            'برنامه سفر جدید',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          backgroundColor: const Color(0xFFF6F7F4),
        ),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'مسیر سفرت را مشخص کن',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 7),
            const Text(
              'چند مشخصات ساده وارد کن تا برنامه سفر آماده شود.',
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _origin,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'مبدأ',
                hintText: 'مثلاً تهران',
                prefixIcon: Icon(Icons.trip_origin_rounded),
              ),
            ),
            const SizedBox(height: 13),
            TextField(
              controller: _destination,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'مقصد',
                hintText: 'مثلاً اصفهان',
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
            ),
            const SizedBox(height: 20),
            const Text('زمان سفر',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickDate(true),
                    icon: const Icon(Icons.calendar_today_outlined),
                    label: Text(_dateLabel(_start)),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickDate(false),
                    icon: const Icon(Icons.event_outlined),
                    label: Text(_dateLabel(_end)),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),
            const Text(
              'وسیله نقلیه',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 9),
            Wrap(
              spacing: 8,
              children: TransportMode.values
                  .map(
                    (mode) => ChoiceChip(
                      label: Text(_transportLabel(mode)),
                      selected: _transport == mode,
                      onSelected: (_) => setState(() => _transport = mode),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 20),
            const Text('سبک سفر',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 9),
            Wrap(
              spacing: 8,
              children: TravelPace.values
                  .map(
                    (pace) => ChoiceChip(
                      label: Text(_paceLabel(pace)),
                      selected: _pace == pace,
                      onSelected: (_) => setState(() => _pace = pace),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 20),
            const Text(
              'علاقه‌مندی‌ها',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 9),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                'مکان‌های تاریخی',
                'موزه‌ها',
                'طبیعت',
                'معماری',
                'غذا و کافه',
                'خرید',
              ]
                  .map(
                    (interest) => FilterChip(
                      label: Text(interest),
                      selected: _interests.contains(interest),
                      onSelected: (selected) => setState(() {
                        if (selected) {
                          _interests.add(interest);
                        } else {
                          _interests.remove(interest);
                        }
                      }),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 28),
            FilledButton.icon(
              onPressed: _createPlan,
              icon: const Icon(Icons.auto_awesome_rounded),
              label: const Text('ساخت برنامه سفر'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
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
