import 'package:flutter/material.dart';
import 'package:wealthstats/screens/home_screen.dart';
import 'package:wealthstats/screens/onboarding_screen.dart';
import 'package:wealthstats/screens/predictive_analytics_screen.dart';
import 'package:wealthstats/screens/budget_screen.dart';

class AppRouter {
  static const String onboarding = '/';
  static const String home = '/home';
  static const String predictive = '/predictive';
  static const String budget = '/budget';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case predictive:
        return MaterialPageRoute(builder: (_) => const PredictiveAnalyticsScreen());
      case budget:
        return MaterialPageRoute(builder: (_) => const BudgetScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}