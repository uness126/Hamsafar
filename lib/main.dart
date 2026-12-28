import 'package:flutter/material.dart';

import 'app/app_controller.dart';
import 'app/app_dependencies.dart';
import 'app/travel_mate_app.dart';
import 'core/config/app_config.dart';
import 'data/repositories/sample_city_weather_repository.dart';

void main() => runApp(const AppBootstrap());

class AppBootstrap extends StatefulWidget {
  const AppBootstrap({super.key});

  @override
  State<AppBootstrap> createState() => _AppBootstrapState();
}

class _AppBootstrapState extends State<AppBootstrap> {
  late final AppController _controller;
  late final AppConfig _config;

  @override
  void initState() {
    super.initState();
    _config = AppConfig.fromEnvironment();
    _controller = AppController(
      cityWeatherRepository: const SampleCityWeatherRepository(),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AppDependencies(
        controller: _controller,
        config: _config,
        child: const TravelMateApp(),
      );
}
