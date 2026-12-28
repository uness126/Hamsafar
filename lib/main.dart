import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'iran_map_weather.dart';

void main() => runApp(const TravelMateApp());

class TravelMateApp extends StatelessWidget {
  const TravelMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF176B5B);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'هم‌سفر',
      locale: const Locale('fa'),
      supportedLocales: const [Locale('fa'), Locale('en')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed),
        scaffoldBackgroundColor: const Color(0xFFF6F7F4),
        fontFamily: 'Roboto',
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFE6EAE6)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: seed, width: 1.5),
          ),
        ),
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: HomePage(),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  Row(
                    children: [
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Icon(Icons.explore_rounded,
                            color: Colors.white, size: 27),
                      ),
                      const SizedBox(width: 12),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('هم‌سفر', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
                          Text('سفر بعدی‌ات را هوشمندانه بچین', style: TextStyle(color: Colors.black54, fontSize: 12)),
                        ],
                      ),
                      const Spacer(),
                      IconButton.filledTonal(
                        onPressed: () {},
                        icon: const Icon(Icons.bookmark_border_rounded),
                        tooltip: 'سفرهای ذخیره‌شده',
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(26),
                      gradient: const LinearGradient(
                        begin: Alignment.topRight,
                        end: Alignment.bottomLeft,
                        colors: [Color(0xFF145C50), Color(0xFF238775)],
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('هر مسیر، یک ماجراجویی',
                            style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.w800)),
                        const SizedBox(height: 9),
                        const Text(
                          'مبدأ، مقصد و علاقه‌مندی‌هایت را مشخص کن؛ برنامه سفر را قدم‌به‌قدم بساز.',
                          style: TextStyle(color: Colors.white70, height: 1.8, fontSize: 13),
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            style: FilledButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: const Color(0xFF145C50),
                              padding: const EdgeInsets.symmetric(vertical: 15),
                            ),
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => const TripFormPage()),
                            ),
                            icon: const Icon(Icons.add_road_rounded),
                            label: const Text('برنامه‌ریزی سفر جدید', style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  const IranMapWeatherCard(),
                  const SizedBox(height: 28),
                  const Text('چه چیزی در انتظارت است؟', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 14),
                  const FeatureTile(icon: Icons.account_tree_outlined, title: 'مسیر و توقف‌ها', subtitle: 'بررسی شهرها و جاذبه‌های بین راه'),
                  const FeatureTile(icon: Icons.account_balance_outlined, title: 'تاریخ و فرهنگ', subtitle: 'کشف بناها، موزه‌ها و مکان‌های تاریخی'),
                  const FeatureTile(icon: Icons.calendar_month_outlined, title: 'برنامه روزانه', subtitle: 'تقسیم بازدیدها بر اساس زمان سفر'),
                  const SizedBox(height: 22),
                  Container(
                    padding: const EdgeInsets.all(17),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFE8ECE8))),
                    child: const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.lightbulb_outline_rounded, color: Color(0xFFB27A20)),
                        SizedBox(width: 10),
                        Expanded(child: Text('نقشه ایران و دماهای شهرها در این نسخه نمایشی هستند؛ برای اطلاعات زنده آب‌وهوا و مسیرها باید سرویس‌های مربوط متصل شوند.', style: TextStyle(fontSize: 12, height: 1.8, color: Colors.black54))),
                      ],
                    ),
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FeatureTile extends StatelessWidget {
  const FeatureTile({super.key, required this.icon, required this.title, required this.subtitle});
  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE8ECE8))),
          child: Row(children: [
            Container(width: 43, height: 43, decoration: BoxDecoration(color: Theme.of(context).colorScheme.primaryContainer, borderRadius: BorderRadius.circular(14)), child: Icon(icon, color: Theme.of(context).colorScheme.primary)),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.bold)), const SizedBox(height: 4), Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.black54))])),
            const Icon(Icons.chevron_left_rounded, color: Colors.black38),
          ]),
        ),
      );
}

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
  String _transport = 'خودرو';
  String _pace = 'متعادل';
  final Set<String> _interests = {'مکان‌های تاریخی', 'موزه‌ها'};

  @override
  void dispose() {
    _origin.dispose();
    _destination.dispose();
    super.dispose();
  }

  String _dateLabel(DateTime? date) => date == null ? 'انتخاب تاریخ' : '${date.year}/${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}';

  Future<void> _pickDate(bool isStart) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: (isStart ? _start : _end) ?? now,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: DateTime(now.year + 3),
      helpText: isStart ? 'تاریخ شروع سفر' : 'تاریخ پایان سفر',
    );
    if (picked != null) setState(() { if (isStart) { _start = picked; if (_end != null && _end!.isBefore(picked)) _end = null; } else { _end = picked; } });
  }

  void _createPlan() {
    if (_origin.text.trim().isEmpty || _destination.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('مبدأ و مقصد را وارد کن.')));
      return;
    }
    if (_start == null || _end == null || _end!.isBefore(_start!)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تاریخ شروع و پایان معتبر را انتخاب کن.')));
      return;
    }
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => TripPreviewPage(
      origin: _origin.text.trim(), destination: _destination.text.trim(), start: _start!, end: _end!, transport: _transport, pace: _pace, interests: _interests.toList(),
    )));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('برنامه سفر جدید', style: TextStyle(fontWeight: FontWeight.bold)), backgroundColor: const Color(0xFFF6F7F4)),
        body: ListView(padding: const EdgeInsets.all(20), children: [
          const Text('مسیر سفرت را مشخص کن', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
          const SizedBox(height: 7),
          const Text('چند مشخصات ساده وارد کن تا برنامه سفر آماده شود.', style: TextStyle(color: Colors.black54)),
          const SizedBox(height: 24),
          TextField(controller: _origin, textInputAction: TextInputAction.next, decoration: const InputDecoration(labelText: 'مبدأ', hintText: 'مثلاً هامبورگ', prefixIcon: Icon(Icons.trip_origin_rounded))),
          const SizedBox(height: 13),
          TextField(controller: _destination, textInputAction: TextInputAction.next, decoration: const InputDecoration(labelText: 'مقصد', hintText: 'مثلاً مونیخ', prefixIcon: Icon(Icons.location_on_outlined))),
          const SizedBox(height: 20),
          const Text('زمان سفر', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(child: OutlinedButton.icon(onPressed: () => _pickDate(true), icon: const Icon(Icons.calendar_today_outlined), label: Text(_dateLabel(_start)), style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 15)))),
            const SizedBox(width: 10),
            Expanded(child: OutlinedButton.icon(onPressed: () => _pickDate(false), icon: const Icon(Icons.event_outlined), label: Text(_dateLabel(_end)), style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 15)))),
          ]),
          const SizedBox(height: 22),
          const Text('وسیله نقلیه', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 9),
          Wrap(spacing: 8, children: ['خودرو', 'قطار', 'اتوبوس', 'پیاده'].map((v) => ChoiceChip(label: Text(v), selected: _transport == v, onSelected: (_) => setState(() => _transport = v)).toWidget()).toList()),
          const SizedBox(height: 20),
          const Text('سبک سفر', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 9),
          Wrap(spacing: 8, children: ['آرام', 'متعادل', 'فشرده'].map((v) => ChoiceChip(label: Text(v), selected: _pace == v, onSelected: (_) => setState(() => _pace = v)).toWidget()).toList()),
          const SizedBox(height: 20),
          const Text('علاقه‌مندی‌ها', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 9),
          Wrap(spacing: 8, runSpacing: 4, children: ['مکان‌های تاریخی', 'موزه‌ها', 'طبیعت', 'معماری', 'غذا و کافه', 'خرید'].map((v) => FilterChip(label: Text(v), selected: _interests.contains(v), onSelected: (selected) => setState(() { selected ? _interests.add(v) : _interests.remove(v); })).toWidget()).toList()),
          const SizedBox(height: 28),
          FilledButton.icon(onPressed: _createPlan, icon: const Icon(Icons.auto_awesome_rounded), label: const Text('ساخت برنامه سفر'), style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16))),
        ]),
      );
}

extension on Widget {
  Widget toWidget() => this;
}

class TripPreviewPage extends StatelessWidget {
  const TripPreviewPage({super.key, required this.origin, required this.destination, required this.start, required this.end, required this.transport, required this.pace, required this.interests});
  final String origin, destination, transport, pace;
  final DateTime start, end;
  final List<String> interests;

  @override
  Widget build(BuildContext context) {
    final days = end.difference(start).inDays + 1;
    return Scaffold(
      appBar: AppBar(title: const Text('خلاصه سفر')),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: const Color(0xFF145C50), borderRadius: BorderRadius.circular(22)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('سفر تو آماده برنامه‌ریزی است', style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 12),
          Text('$origin  ←  $destination', style: const TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('$days روز • $transport • سبک $pace', style: const TextStyle(color: Colors.white70)),
        ])),
        const SizedBox(height: 20),
        const Text('علاقه‌مندی‌های انتخاب‌شده', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
        const SizedBox(height: 10),
        Wrap(spacing: 8, runSpacing: 8, children: interests.map((e) => Chip(label: Text(e))).toList()),
        const SizedBox(height: 20),
        const Text('گام بعدی', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
        const SizedBox(height: 8),
        const Text('در نسخه بعدی، جاذبه‌های واقعی در طول مسیر و مقصد دریافت می‌شوند و بر اساس فاصله، ساعت بازدید و مدت سفر در برنامه روزانه قرار می‌گیرند.', style: TextStyle(height: 1.9, color: Colors.black54)),
        const SizedBox(height: 14),
        const _NextStep(icon: Icons.map_outlined, title: 'یافتن جاذبه‌ها و شهرهای بین مسیر'),
        const _NextStep(icon: Icons.route_outlined, title: 'مرتب‌سازی توقف‌ها بر اساس مسیر'),
        const _NextStep(icon: Icons.calendar_view_week_outlined, title: 'ساخت برنامه روزبه‌روز'),
      ]),
    );
  }
}

class _NextStep extends StatelessWidget {
  const _NextStep({required this.icon, required this.title});
  final IconData icon;
  final String title;
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 9), child: Row(children: [Icon(icon, color: Theme.of(context).colorScheme.primary), const SizedBox(width: 10), Text(title, style: const TextStyle(fontSize: 13))]));
}
