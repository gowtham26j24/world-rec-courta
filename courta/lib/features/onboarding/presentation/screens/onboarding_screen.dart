import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../shared/widgets/brand_logo.dart';
import '../../data/onboarding_page_data.dart';

/// Three-page responsive onboarding flow introducing court terms,
/// legal awareness, and interactive learning activities.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    this.nextRoute = AppRoutes.home,
  });

  /// Route navigated to after skipping or completing onboarding.
  final String nextRoute;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static const _pages = courtaOnboardingPages;
  bool get _isLastPage => _currentPage == _pages.length - 1;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _completeOnboarding() {
    Navigator.of(context).pushReplacementNamed(widget.nextRoute);
  }

  void _goToNextPage() {
    if (_isLastPage) {
      _completeOnboarding();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

  void _goToPreviousPage() {
    if (_currentPage == 0) return;
    _pageController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isMobile = Responsive.isMobile(context);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(
              children: [
                // Top bar: brand mark and Skip button.
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal:
                        isMobile ? AppConstants.spaceMd : AppConstants.spaceLg,
                    vertical: AppConstants.spaceSm + 4,
                  ),
                  child: Row(
                    children: [
                      const BrandLogo(size: 32),
                      const Spacer(),
                      AnimatedOpacity(
                        opacity: _isLastPage ? 0.0 : 1.0,
                        duration: const Duration(milliseconds: 200),
                        child: IgnorePointer(
                          ignoring: _isLastPage,
                          child: TextButton(
                            onPressed: _completeOnboarding,
                            child: Text(
                              'Skip',
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Main swipeable pages.
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: _pages.length,
                    onPageChanged: (index) {
                      setState(() => _currentPage = index);
                    },
                    itemBuilder: (context, index) {
                      return _OnboardingPageView(
                        data: _pages[index],
                        pageIndex: index,
                        totalPages: _pages.length,
                      );
                    },
                  ),
                ),
                // Bottom indicator + navigation actions.
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    isMobile ? AppConstants.spaceMd : AppConstants.spaceLg,
                    AppConstants.spaceSm,
                    isMobile ? AppConstants.spaceMd : AppConstants.spaceLg,
                    AppConstants.spaceLg,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _PageIndicator(
                        count: _pages.length,
                        currentIndex: _currentPage,
                        activeColor: _pages[_currentPage].accentColor,
                      ),
                      const SizedBox(height: AppConstants.spaceLg),
                      Row(
                        children: [
                          if (_currentPage > 0) ...[
                            IconButton.outlined(
                              tooltip: 'Previous',
                              onPressed: _goToPreviousPage,
                              icon: const Icon(Icons.arrow_back_rounded),
                              style: IconButton.styleFrom(
                                minimumSize: const Size(48, 48),
                                side: BorderSide(
                                  color: theme.colorScheme.outline,
                                ),
                              ),
                            ),
                            const SizedBox(width: AppConstants.spaceSm + 4),
                          ],
                          Expanded(
                            child: SizedBox(
                              height: 50,
                              child: ElevatedButton.icon(
                                onPressed: _goToNextPage,
                                iconAlignment: IconAlignment.end,
                                icon: Icon(
                                  _isLastPage
                                      ? Icons.check_rounded
                                      : Icons.arrow_forward_rounded,
                                  size: 20,
                                ),
                                label: Text(
                                  _isLastPage ? 'Get Started' : 'Next',
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OnboardingPageView extends StatelessWidget {
  const _OnboardingPageView({
    required this.data,
    required this.pageIndex,
    required this.totalPages,
  });

  final OnboardingPageData data;
  final int pageIndex;
  final int totalPages;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isMobile = Responsive.isMobile(context);

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? AppConstants.spaceMd : AppConstants.spaceLg,
        vertical: AppConstants.spaceSm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Stylized visual banner for the topic.
          Container(
            height: isMobile ? 210 : 240,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  data.accentColor,
                  Color.lerp(data.accentColor, Colors.black, 0.35)!,
                ],
              ),
              borderRadius: BorderRadius.circular(AppConstants.radiusXl),
            ),
            child: Stack(
              children: [
                Positioned(
                  top: -36,
                  right: -28,
                  child: _DecorativeCircle(
                    diameter: 140,
                    color: Colors.white.withValues(alpha: 0.1),
                  ),
                ),
                Positioned(
                  bottom: -44,
                  left: -24,
                  child: _DecorativeCircle(
                    diameter: 160,
                    color: Colors.white.withValues(alpha: 0.08),
                  ),
                ),
                Center(
                  child: Container(
                    width: isMobile ? 88 : 100,
                    height: isMobile ? 88 : 100,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.32),
                        width: 1.5,
                      ),
                    ),
                    child: Icon(
                      data.icon,
                      size: isMobile ? 44 : 50,
                      color: Colors.white,
                    ),
                  ),
                ),
                Positioned(
                  top: AppConstants.spaceMd,
                  left: AppConstants.spaceMd,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(
                        AppConstants.radiusXl,
                      ),
                    ),
                    child: Text(
                      '${pageIndex + 1} of $totalPages',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppConstants.spaceLg),
          // Eyebrow pill.
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: data.accentColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AppConstants.radiusXl),
              ),
              child: Text(
                data.eyebrow,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.brightness == Brightness.dark
                      ? colorScheme.primary
                      : data.accentColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppConstants.spaceSm + 4),
          Text(
            data.title,
            style: theme.textTheme.displaySmall?.copyWith(
              fontSize: isMobile ? 28 : 32,
            ),
          ),
          const SizedBox(height: AppConstants.spaceSm),
          Text(
            data.description,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppConstants.spaceLg),
          // Key takeaway bullets.
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.spaceMd),
              child: Column(
                children: [
                  for (var i = 0; i < data.highlights.length; i++) ...[
                    if (i > 0) const SizedBox(height: AppConstants.spaceSm + 4),
                    Row(
                      children: [
                        Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            color: data.accentColor.withValues(alpha: 0.14),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.check_rounded,
                            size: 15,
                            color: theme.brightness == Brightness.dark
                                ? colorScheme.primary
                                : data.accentColor,
                          ),
                        ),
                        const SizedBox(width: AppConstants.spaceSm + 4),
                        Expanded(
                          child: Text(
                            data.highlights[i],
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: colorScheme.onSurface,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DecorativeCircle extends StatelessWidget {
  const _DecorativeCircle({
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
          color: color,
        ),
      ),
    );
  }
}

class _PageIndicator extends StatelessWidget {
  const _PageIndicator({
    required this.count,
    required this.currentIndex,
    required this.activeColor,
  });

  final int count;
  final int currentIndex;
  final Color activeColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final resolvedActive = isDark ? theme.colorScheme.primary : activeColor;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (index) {
        final isActive = index == currentIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 28 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: isActive
                ? resolvedActive
                : theme.colorScheme.outline.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(AppConstants.radiusXl),
          ),
        );
      }),
    );
  }
}
