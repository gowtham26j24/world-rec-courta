import 'package:flutter/material.dart';

import '../../features/home/presentation/screens/home_screen.dart';

/// Named route definitions for Courta.
class AppRoutes {
  AppRoutes._();

  static const String home = '/';

  static Map<String, WidgetBuilder> buildRoutes({
    required ThemeMode themeMode,
    required VoidCallback onToggleTheme,
  }) {
    return {
      home: (_) => HomeScreen(
        themeMode: themeMode,
        onToggleTheme: onToggleTheme,
      ),
    };
  }
}
