import 'package:flutter/widgets.dart';

import 'app_controller.dart';
import '../core/config/app_config.dart';

class AppDependencies extends InheritedWidget {
  const AppDependencies({
    required this.controller,
    required this.config,
    required super.child,
    super.key,
  });

  final AppController controller;
  final AppConfig config;

  static AppDependencies of(BuildContext context) {
    final dependencies = context
        .dependOnInheritedWidgetOfExactType<AppDependencies>();
    assert(
      dependencies != null,
      'AppDependencies is missing above this widget.',
    );
    return dependencies!;
  }

  @override
  bool updateShouldNotify(AppDependencies oldWidget) =>
      controller != oldWidget.controller || config != oldWidget.config;
}
