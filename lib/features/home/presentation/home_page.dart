import 'package:flutter/material.dart';

import '../../../app/app_controller.dart';
import '../../../app/app_dependencies.dart';
import '../../../app/app_router.dart';
import '../../trips/presentation/feature_tile.dart';
import '../../weather/presentation/iran_map_weather_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  AppController? _controller;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final controller = AppDependencies.of(context).controller;
    if (_controller != controller) {
      _controller = controller;
      controller.loadCityWeather();
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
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
                          child: const Icon(
                            Icons.explore_rounded,
                            color: Colors.white,
                            size: 27,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'هم‌سفر',
                              style: TextStyle(
                                fontSize: 21,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              'سفر بعدی‌ات را هوشمندانه بچین',
                              style: TextStyle(
                                color: Colors.black54,
                                fontSize: 12,
                              ),
                            ),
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
                          const Text(
                            'هر مسیر، یک ماجراجویی',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 23,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 9),
                          const Text(
                            'مبدأ، مقصد و علاقه‌مندی‌هایت را مشخص کن؛ برنامه سفر را قدم‌به‌قدم بساز.',
                            style: TextStyle(
                              color: Colors.white70,
                              height: 1.8,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton.icon(
                              style: FilledButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: const Color(0xFF145C50),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 15),
                              ),
                              onPressed: () => Navigator.of(context)
                                  .pushNamed(AppRoutes.newTrip),
                              icon: const Icon(Icons.add_road_rounded),
                              label: const Text(
                                'برنامه‌ریزی سفر جدید',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                    const IranMapWeatherCard(),
                    const SizedBox(height: 28),
                    const Text(
                      'چه چیزی در انتظارت است؟',
                      style:
                          TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 14),
                    const FeatureTile(
                      icon: Icons.account_tree_outlined,
                      title: 'مسیر و توقف‌ها',
                      subtitle: 'بررسی شهرها و جاذبه‌های بین راه',
                    ),
                    const FeatureTile(
                      icon: Icons.account_balance_outlined,
                      title: 'تاریخ و فرهنگ',
                      subtitle: 'کشف بناها، موزه‌ها و مکان‌های تاریخی',
                    ),
                    const FeatureTile(
                      icon: Icons.calendar_month_outlined,
                      title: 'برنامه روزانه',
                      subtitle: 'تقسیم بازدیدها بر اساس زمان سفر',
                    ),
                    const SizedBox(height: 22),
                    Container(
                      padding: const EdgeInsets.all(17),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFFE8ECE8)),
                      ),
                      child: const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.lightbulb_outline_rounded,
                            color: Color(0xFFB27A20),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'نقشه ایران و دماهای شهرها در این نسخه نمایشی هستند؛ برای اطلاعات زنده آب‌وهوا و مسیرها باید سرویس‌های مربوط متصل شوند.',
                              style: TextStyle(
                                fontSize: 12,
                                height: 1.8,
                                color: Colors.black54,
                              ),
                            ),
                          ),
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
