import 'package:flutter/material.dart';

import '../constants/app_constants.dart';

/// Device size categories derived from screen width.
enum DeviceType { mobile, tablet, desktop }

/// Responsive layout helpers for adapting UI across mobile, tablet, and desktop.
class Responsive {
  Responsive._();

  static DeviceType deviceType(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= AppConstants.tabletBreakpoint) {
      return DeviceType.desktop;
    }
    if (width >= AppConstants.mobileBreakpoint) {
      return DeviceType.tablet;
    }
    return DeviceType.mobile;
  }

  static bool isMobile(BuildContext context) =>
      deviceType(context) == DeviceType.mobile;

  static bool isTablet(BuildContext context) =>
      deviceType(context) == DeviceType.tablet;

  static bool isDesktop(BuildContext context) =>
      deviceType(context) == DeviceType.desktop;

  static EdgeInsets pagePadding(BuildContext context) {
    return switch (deviceType(context)) {
      DeviceType.mobile => const EdgeInsets.all(AppConstants.spaceMd),
      DeviceType.tablet => const EdgeInsets.all(AppConstants.spaceLg),
      DeviceType.desktop => const EdgeInsets.symmetric(
        horizontal: AppConstants.spaceXl,
        vertical: AppConstants.spaceLg,
      ),
    };
  }

  static int gridColumns(BuildContext context) {
    return switch (deviceType(context)) {
      DeviceType.mobile => 1,
      DeviceType.tablet => 2,
      DeviceType.desktop => 3,
    };
  }
}

/// Switches between [mobile], [tablet], and [desktop] builders cleanly.
class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  final WidgetBuilder mobile;
  final WidgetBuilder? tablet;
  final WidgetBuilder? desktop;

  @override
  Widget build(BuildContext context) {
    return switch (Responsive.deviceType(context)) {
      DeviceType.desktop => (desktop ?? tablet ?? mobile)(context),
      DeviceType.tablet => (tablet ?? mobile)(context),
      DeviceType.mobile => mobile(context),
    };
  }
}
