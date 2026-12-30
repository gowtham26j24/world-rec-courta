import 'package:flutter/material.dart';

import 'core/constants/app_constants.dart';
import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';

/// Root widget configuring theming, routes, and adaptive light/dark mode.
class CourtaApp extends StatefulWidget {
  const CourtaApp({super.key});

  @override
  State<CourtaApp> createState() => _CourtaAppState();
}

class _CourtaAppState extends State<CourtaApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      initialRoute: AppRoutes.splash,
      onGenerateRoute: (settings) => AppRoutes.onGenerateRoute(
        settings,
        themeMode: _themeMode,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}
