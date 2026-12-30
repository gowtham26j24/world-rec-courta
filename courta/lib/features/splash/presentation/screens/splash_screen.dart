import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/brand_logo.dart';

/// Attractive animated splash screen displaying the Courta logo, name,
/// tagline, and loading animation before transitioning to [HomeScreen].
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    this.displayDuration = const Duration(milliseconds: 2400),
    this.nextRoute = AppRoutes.onboarding,
  });

  /// Total duration before navigating to [nextRoute].
  final Duration displayDuration;

  /// Route name navigated to once the splash animation finishes.
  final String nextRoute;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _introController;
  late final AnimationController _pulseController;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoOpacity;
  late final Animation<double> _textOpacity;
  late final Animation<Offset> _textSlide;
  late final Animation<double> _progress;
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();

    _introController = AnimationController(
      vsync: this,
      duration: widget.displayDuration,
    );

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();

    _logoOpacity = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.0, 0.35, curve: Curves.easeOut),
    );

    _logoScale = Tween<double>(begin: 0.72, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.0, 0.42, curve: Curves.easeOutBack),
      ),
    );

    _textOpacity = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.22, 0.56, curve: Curves.easeOut),
    );

    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.22, 0.58, curve: Curves.easeOutCubic),
      ),
    );

    _progress = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.1, 1.0, curve: Curves.easeInOut),
    );

    _introController.forward();

    _navigationTimer = Timer(widget.displayDuration, _navigateToNext);
  }

  void _navigateToNext() {
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(widget.nextRoute);
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _introController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isCompact = size.width < AppConstants.mobileBreakpoint;
    final logoSize = isCompact ? 76.0 : 88.0;
    final titleSize = isCompact ? 34.0 : 42.0;

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF081421),
              AppColors.primary,
              Color(0xFF0F3D4C),
              Color(0xFF0B5F5B),
            ],
            stops: [0.0, 0.4, 0.78, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // Subtle ambient decorative circles for depth.
            Positioned(
              top: -size.shortestSide * 0.22,
              right: -size.shortestSide * 0.18,
              child: _AmbientRing(
                diameter: size.shortestSide * 0.7,
                color: AppColors.secondaryLight.withValues(alpha: 0.08),
              ),
            ),
            Positioned(
              bottom: -size.shortestSide * 0.26,
              left: -size.shortestSide * 0.16,
              child: _AmbientRing(
                diameter: size.shortestSide * 0.78,
                color: Colors.white.withValues(alpha: 0.05),
              ),
            ),
            SafeArea(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.spaceLg,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Animated Courta logo with soft outer glow.
                      FadeTransition(
                        opacity: _logoOpacity,
                        child: ScaleTransition(
                          scale: _logoScale,
                          child: AnimatedBuilder(
                            animation: _pulseController,
                            builder: (context, child) {
                              final glow =
                                  0.22 + (0.14 * (0.5 - (_pulseController.value - 0.5).abs()) * 2);
                              return Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                    AppConstants.radiusXl + 4,
                                  ),
                                  color: Colors.white.withValues(alpha: 0.06),
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.14),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.secondaryLight
                                          .withValues(alpha: glow),
                                      blurRadius: 36,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: child,
                              );
                            },
                            child: BrandLogo(
                              size: logoSize,
                              showLabel: false,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppConstants.spaceLg),
                      // Animated app name and tagline.
                      FadeTransition(
                        opacity: _textOpacity,
                        child: SlideTransition(
                          position: _textSlide,
                          child: Column(
                            children: [
                              Text(
                                AppConstants.appName,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: titleSize,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -1.0,
                                  height: 1.1,
                                ),
                              ),
                              const SizedBox(height: AppConstants.spaceSm),
                              Text(
                                AppConstants.appTagline,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.78),
                                  fontSize: isCompact ? 15 : 16,
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: 0.1,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: AppConstants.space2xl),
                      // Animated loading progress bar + pulsing dots.
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 220),
                        child: AnimatedBuilder(
                          animation: _progress,
                          builder: (context, _) {
                            return ClipRRect(
                              borderRadius:
                                  BorderRadius.circular(AppConstants.radiusXl),
                              child: LinearProgressIndicator(
                                value: _progress.value,
                                minHeight: 5,
                                backgroundColor:
                                    Colors.white.withValues(alpha: 0.16),
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  AppColors.secondaryLight,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: AppConstants.spaceMd),
                      _PulsingDotsLoader(controller: _pulseController),
                      const SizedBox(height: AppConstants.spaceSm),
                      Text(
                        'Preparing your experience...',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.65),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Footer version badge.
            Positioned(
              left: 0,
              right: 0,
              bottom: AppConstants.spaceLg,
              child: SafeArea(
                top: false,
                child: Text(
                  'v${AppConstants.appVersion}',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.45),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AmbientRing extends StatelessWidget {
  const _AmbientRing({
    required this.diameter,
    required this.color,
  });

  final double diameter;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: diameter,
        height: diameter,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: color, width: 1.5),
          gradient: RadialGradient(
            colors: [color, color.withValues(alpha: 0)],
          ),
        ),
      ),
    );
  }
}

class _PulsingDotsLoader extends StatelessWidget {
  const _PulsingDotsLoader({required this.controller});

  final AnimationController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (index) {
            final phase = (controller.value - (index * 0.18)) % 1.0;
            final distance = (phase - 0.5).abs() * 2;
            final strength = 1.0 - distance;
            final scale = 0.72 + (strength * 0.42);
            final opacity = 0.4 + (strength * 0.6);

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Transform.scale(
                scale: scale,
                child: Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.secondaryLight.withValues(alpha: opacity),
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}
