import 'package:flutter/material.dart';

import '../domain/models/trip.dart';
import '../features/home/presentation/home_page.dart';
import '../features/trips/presentation/trip_form_page.dart';
import '../features/trips/presentation/trip_preview_page.dart';

abstract final class AppRoutes {
  static const home = '/';
  static const newTrip = '/trips/new';
  static const tripPreview = '/trips/preview';
}

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case AppRoutes.home:
      return MaterialPageRoute<void>(
        settings: settings,
        builder: (_) => const HomePage(),
      );
    case AppRoutes.newTrip:
      return MaterialPageRoute<void>(
        settings: settings,
        builder: (_) => const TripFormPage(),
      );
    case AppRoutes.tripPreview:
      final trip = settings.arguments;
      if (trip is! Trip) {
        throw FlutterError(
          'The ${AppRoutes.tripPreview} route requires a Trip argument.',
        );
      }
      return MaterialPageRoute<void>(
        settings: settings,
        builder: (_) => TripPreviewPage(trip: trip),
      );
    default:
      throw FlutterError('Unknown route: ${settings.name}');
  }
}
