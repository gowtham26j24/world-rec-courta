import 'package:flutter/material.dart';

import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/learning/data/learning_sections.dart';
import '../../features/learning/presentation/screens/learning_section_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';

/// Named route definitions and transitions for Courta.
class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String home = '/home';
  static const String glossary = '/glossary';
  static const String awareness = '/awareness';
  static const String quizzes = '/quizzes';
  static const String scenarios = '/scenarios';
  static const String saved = '/saved';

  /// Builds routes with smooth transitions and forwards theme controls.
  static Route<dynamic> onGenerateRoute(
    RouteSettings settings, {
    required ThemeMode themeMode,
    required VoidCallback onToggleTheme,
  }) {
    final queryArg = settings.arguments is String
        ? settings.arguments as String
        : null;

    switch (settings.name) {
      case onboarding:
        return _fadeRoute(
          settings: settings,
          builder: (_) => const OnboardingScreen(),
        );
      case home:
        return _fadeRoute(
          settings: settings,
          builder: (_) => HomeScreen(
            themeMode: themeMode,
            onToggleTheme: onToggleTheme,
          ),
        );
      case glossary:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => LearningSectionScreen(
            section: glossarySection,
            highlightedQuery: queryArg,
          ),
        );
      case awareness:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => LearningSectionScreen(
            section: awarenessSection,
            highlightedQuery: queryArg,
          ),
        );
      case quizzes:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => LearningSectionScreen(
            section: quizzesSection,
            highlightedQuery: queryArg,
          ),
        );
      case scenarios:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => LearningSectionScreen(
            section: scenariosSection,
            highlightedQuery: queryArg,
          ),
        );
      case saved:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => LearningSectionScreen(
            section: savedSection,
            highlightedQuery: queryArg,
          ),
        );
      case splash:
      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const SplashScreen(),
        );
    }
  }

  static PageRouteBuilder<void> _fadeRoute({
    required RouteSettings settings,
    required WidgetBuilder builder,
  }) {
    return PageRouteBuilder<void>(
      settings: settings,
      transitionDuration: const Duration(milliseconds: 450),
      pageBuilder: (context, animation, secondaryAnimation) => builder(context),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: CurvedAnimation(
            parent: animation,
            curve: Curves.easeOut,
          ),
          child: child,
        );
      },
    );
  }
}
