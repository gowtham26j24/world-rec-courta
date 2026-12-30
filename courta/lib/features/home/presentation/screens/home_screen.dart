import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../shared/widgets/brand_logo.dart';
import '../../../../shared/widgets/responsive_container.dart';

class _NavItem {
  const _NavItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

class _HighlightItem {
  const _HighlightItem({
    required this.title,
    required this.description,
    required this.icon,
    required this.badge,
  });

  final String title;
  final String description;
  final IconData icon;
  final String badge;
}

/// Adaptive root shell for Courta supporting mobile, tablet, and desktop.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.themeMode,
    required this.onToggleTheme,
  });

  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static const _navItems = <_NavItem>[
    _NavItem(
      label: 'Overview',
      icon: Icons.dashboard_outlined,
      selectedIcon: Icons.dashboard_rounded,
    ),
    _NavItem(
      label: 'Explore',
      icon: Icons.explore_outlined,
      selectedIcon: Icons.explore_rounded,
    ),
    _NavItem(
      label: 'Activity',
      icon: Icons.calendar_today_outlined,
      selectedIcon: Icons.calendar_today_rounded,
    ),
    _NavItem(
      label: 'Settings',
      icon: Icons.settings_outlined,
      selectedIcon: Icons.settings_rounded,
    ),
  ];

  static const _highlights = <_HighlightItem>[
    _HighlightItem(
      title: 'Clean Architecture',
      description:
          'Organized into core, data, features, and shared modules so upcoming features slot in cleanly.',
      icon: Icons.layers_outlined,
      badge: 'Foundation',
    ),
    _HighlightItem(
      title: 'Design System',
      description:
          'Material 3 light and dark themes powered by centralized color, spacing, and typography tokens.',
      icon: Icons.palette_outlined,
      badge: 'Theme',
    ),
    _HighlightItem(
      title: 'Responsive Shell',
      description:
          'Adapts automatically from mobile bottom navigation to tablet and desktop navigation rails.',
      icon: Icons.devices_outlined,
      badge: 'Adaptive',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final isDesktop = Responsive.isDesktop(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: isMobile
            ? const BrandLogo(size: 32)
            : Text(_navItems[_selectedIndex].label),
        actions: [
          IconButton(
            tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
            onPressed: widget.onToggleTheme,
            icon: Icon(
              isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
            ),
          ),
          const SizedBox(width: AppConstants.spaceSm),
        ],
      ),
      body: Row(
        children: [
          if (!isMobile) ...[
            NavigationRail(
              selectedIndex: _selectedIndex,
              extended: isDesktop,
              onDestinationSelected: (index) {
                setState(() => _selectedIndex = index);
              },
              leading: Padding(
                padding: EdgeInsets.symmetric(
                  vertical: AppConstants.spaceMd,
                  horizontal: isDesktop ? AppConstants.spaceMd : 0,
                ),
                child: Align(
                  alignment: isDesktop ? Alignment.centerLeft : Alignment.center,
                  child: BrandLogo(size: 34, showLabel: isDesktop),
                ),
              ),
              destinations: [
                for (final item in _navItems)
                  NavigationRailDestination(
                    icon: Icon(item.icon),
                    selectedIcon: Icon(item.selectedIcon),
                    label: Text(item.label),
                  ),
              ],
            ),
            VerticalDivider(width: 1, color: theme.colorScheme.outline),
          ],
          Expanded(
            child: SingleChildScrollView(
              child: ResponsiveContainer(
                child: _buildBody(context),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: isMobile
          ? DecoratedBox(
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: theme.colorScheme.outline),
                ),
              ),
              child: NavigationBar(
                selectedIndex: _selectedIndex,
                onDestinationSelected: (index) {
                  setState(() => _selectedIndex = index);
                },
                destinations: [
                  for (final item in _navItems)
                    NavigationDestination(
                      icon: Icon(item.icon),
                      selectedIcon: Icon(item.selectedIcon),
                      label: item.label,
                    ),
                ],
              ),
            )
          : null,
    );
  }

  Widget _buildBody(BuildContext context) {
    final active = _navItems[_selectedIndex];
    if (_selectedIndex != 0) {
      return _PlaceholderSection(
        title: active.label,
        icon: active.selectedIcon,
      );
    }

    final theme = Theme.of(context);
    final columns = Responsive.gridColumns(context);
    final deviceLabel = switch (Responsive.deviceType(context)) {
      DeviceType.mobile => 'Mobile layout',
      DeviceType.tablet => 'Tablet layout',
      DeviceType.desktop => 'Desktop layout',
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _HeroBanner(
          deviceLabel: deviceLabel,
          onExplore: () => setState(() => _selectedIndex = 1),
        ),
        const SizedBox(height: AppConstants.spaceLg),
        Text(
          'Project Foundation',
          style: theme.textTheme.titleLarge,
        ),
        const SizedBox(height: AppConstants.spaceXs),
        Text(
          'Core building blocks configured for ${AppConstants.appName} v${AppConstants.appVersion}.',
          style: theme.textTheme.bodyMedium,
        ),
        const SizedBox(height: AppConstants.spaceMd),
        LayoutBuilder(
          builder: (context, constraints) {
            const spacing = AppConstants.spaceMd;
            final cardWidth =
                (constraints.maxWidth - spacing * (columns - 1)) / columns;

            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: [
                for (final item in _highlights)
                  SizedBox(
                    width: cardWidth,
                    child: _HighlightCard(item: item),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({
    required this.deviceLabel,
    required this.onExplore,
  });

  final String deviceLabel;
  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      child: Padding(
        padding: EdgeInsets.all(
          Responsive.isMobile(context)
              ? AppConstants.spaceLg
              : AppConstants.spaceXl,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.spaceSm + 4,
                vertical: AppConstants.spaceXs + 2,
              ),
              decoration: BoxDecoration(
                color: colorScheme.secondary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AppConstants.radiusXl),
              ),
              child: Text(
                deviceLabel,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colorScheme.secondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spaceMd),
            Text(
              'Welcome to ${AppConstants.appName}',
              style: theme.textTheme.displaySmall,
            ),
            const SizedBox(height: AppConstants.spaceSm),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Text(
                AppConstants.appTagline,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spaceLg),
            Wrap(
              spacing: AppConstants.spaceSm + 4,
              runSpacing: AppConstants.spaceSm,
              children: [
                ElevatedButton.icon(
                  onPressed: onExplore,
                  icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                  label: const Text('Explore'),
                ),
                OutlinedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Courta foundation is ready.'),
                      ),
                    );
                  },
                  child: const Text('Check Status'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _HighlightCard extends StatelessWidget {
  const _HighlightCard({required this.item});

  final _HighlightItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spaceLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: colorScheme.secondary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                  ),
                  child: Icon(
                    item.icon,
                    color: colorScheme.secondary,
                    size: 20,
                  ),
                ),
                const Spacer(),
                Text(
                  item.badge,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spaceMd),
            Text(
              item.title,
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: AppConstants.spaceSm),
            Text(
              item.description,
              style: theme.textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}

class _PlaceholderSection extends StatelessWidget {
  const _PlaceholderSection({
    required this.title,
    required this.icon,
  });

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.space2xl),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: colorScheme.secondary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppConstants.radiusLg),
                ),
                child: Icon(icon, color: colorScheme.secondary, size: 28),
              ),
              const SizedBox(height: AppConstants.spaceMd),
              Text(title, style: theme.textTheme.headlineMedium),
              const SizedBox(height: AppConstants.spaceSm),
              Text(
                'This module is ready for upcoming features.',
                style: theme.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
