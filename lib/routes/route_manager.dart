import 'package:flutter/material.dart';
import 'package:sabeel/features/home_page/views/home_view.dart';
import 'package:sabeel/features/onBoarding/views/onboarding_view.dart';
import 'package:sabeel/pages/splash_screen.dart';

class RouteManager {
  static const String loadingPage = '/';
  static const String homePage = '/home';
  static const String onboard = '/onboard';
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case loadingPage:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case homePage:
        return MaterialPageRoute(builder: (_) => const HomePage());
      case onboard:
        return MaterialPageRoute(builder: (_) => const OnBoarding());
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('Page not found'),
            ),
          ),
        );
    }
  }
}
