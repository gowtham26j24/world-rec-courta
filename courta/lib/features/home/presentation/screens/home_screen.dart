import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../shared/widgets/brand_logo.dart';
import '../../../../shared/widgets/responsive_container.dart';
import '../../../learning/data/learning_sections.dart';
import '../../../learning/presentation/screens/learning_section_screen.dart';
import '../../data/home_data.dart';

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

/// Adaptive root shell featuring the redesigned Home dashboard and
/// direct navigation tabs for Glossary, Quizzes, and Saved items.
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
      label: 'Home',
      icon: Icons.home_outlined,
      selectedIcon: Icons.home_rounded,
    ),
    _NavItem(
      label: 'Glossary',
      icon: Icons.gavel_outlined,
      selectedIcon: Icons.gavel_rounded,
    ),
    _NavItem(
      label: 'Quizzes',
      icon: Icons.quiz_outlined,
      selectedIcon: Icons.quiz_rounded,
    ),
    _NavItem(
      label: 'Saved',
      icon: Icons.bookmark_outline_rounded,
      selectedIcon: Icons.bookmark_rounded,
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
            tooltip: 'Saved items',
            onPressed: () {
              Navigator.of(context).pushNamed(AppRoutes.saved);
            },
            icon: const Icon(Icons.bookmark_outline_rounded),
          ),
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
            child: _buildSelectedTab(),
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

  Widget _buildSelectedTab() {
    return switch (_selectedIndex) {
      1 => const LearningSectionBody(section: glossarySection),
      2 => const LearningSectionBody(section: quizzesSection),
      3 => const LearningSectionBody(section: savedSection),
      _ => const _HomeDashboard(),
    };
  }
}

class _HomeDashboard extends StatefulWidget {
  const _HomeDashboard();

  @override
  State<_HomeDashboard> createState() => _HomeDashboardState();
}

class _HomeDashboardState extends State<_HomeDashboard> {
  final TextEditingController _searchController = TextEditingController();
  late final List<SearchTopicItem> _searchIndex = buildSearchIndex();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openRoute(String route, {String? argument}) {
    Navigator.of(context).pushNamed(route, arguments: argument);
  }

  List<SearchTopicItem> get _filteredResults {
    final normalized = _query.trim().toLowerCase();
    if (normalized.isEmpty) return const [];
    return _searchIndex.where((item) {
      return item.title.toLowerCase().contains(normalized) ||
          item.subtitle.toLowerCase().contains(normalized) ||
          item.category.toLowerCase().contains(normalized);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isMobile = Responsive.isMobile(context);
    final isDesktop = Responsive.isDesktop(context);
    final results = _filteredResults;
    final hasQuery = _query.trim().isNotEmpty;

    return SingleChildScrollView(
      child: ResponsiveContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome header.
            _WelcomeHeader(
              onViewTour: () => _openRoute(AppRoutes.onboarding),
            ),
            const SizedBox(height: AppConstants.spaceLg),
            // Search bar.
            TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _query = value),
              textInputAction: TextInputAction.search,
              onSubmitted: (_) {
                if (results.isNotEmpty) {
                  final first = results.first;
                  _openRoute(first.route, argument: first.queryArgument);
                }
              },
              decoration: InputDecoration(
                hintText: 'Search court terms, guides, quizzes...',
                prefixIcon: Icon(
                  Icons.search_rounded,
                  color: colorScheme.onSurfaceVariant,
                ),
                suffixIcon: hasQuery
                    ? IconButton(
                        tooltip: 'Clear search',
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                        icon: const Icon(Icons.close_rounded),
                      )
                    : null,
              ),
            ),
            if (hasQuery) ...[
              const SizedBox(height: AppConstants.spaceSm + 4),
              _SearchResultsPanel(
                query: _query.trim(),
                results: results,
                onSelect: (item) => _openRoute(
                  item.route,
                  argument: item.queryArgument,
                ),
              ),
            ],
            const SizedBox(height: AppConstants.spaceLg),
            // Categories header.
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Categories', style: theme.textTheme.titleLarge),
                      const SizedBox(height: 2),
                      Text(
                        'Choose a topic to explore',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () => _openRoute(AppRoutes.glossary),
                  child: const Text('See all'),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spaceSm + 4),
            // Categories responsive grid.
            LayoutBuilder(
              builder: (context, constraints) {
                const spacing = AppConstants.spaceMd;
                final columns = isDesktop ? 4 : 2;
                final cardWidth =
                    (constraints.maxWidth - spacing * (columns - 1)) / columns;

                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: [
                    for (final section in allLearningSections)
                      SizedBox(
                        width: isMobile && constraints.maxWidth < 340
                            ? constraints.maxWidth
                            : cardWidth,
                        child: _CategoryCard(
                          section: section,
                          onTap: () => _openRoute(section.route),
                        ),
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: AppConstants.spaceLg),
            // Learning shortcuts.
            Text('Learning Shortcuts', style: theme.textTheme.titleLarge),
            const SizedBox(height: 2),
            Text(
              'Jump straight into your next activity',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: AppConstants.spaceSm + 4),
            LayoutBuilder(
              builder: (context, constraints) {
                const spacing = AppConstants.spaceSm + 4;
                final columns = isMobile ? 1 : 2;
                final tileWidth =
                    (constraints.maxWidth - spacing * (columns - 1)) / columns;

                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: [
                    for (final shortcut in homeLearningShortcuts)
                      SizedBox(
                        width: tileWidth,
                        child: _ShortcutTile(
                          shortcut: shortcut,
                          onTap: () => _openRoute(
                            shortcut.route,
                            argument: shortcut.argument,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: AppConstants.spaceLg),
            // Compact walkthrough replay banner.
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.spaceMd),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: colorScheme.secondary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(
                          AppConstants.radiusMd,
                        ),
                      ),
                      child: Icon(
                        Icons.explore_outlined,
                        color: colorScheme.secondary,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: AppConstants.spaceMd),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'New to Courta?',
                            style: theme.textTheme.titleMedium,
                          ),
                          Text(
                            'Revisit the quick guide to court terms and activities.',
                            style: theme.textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppConstants.spaceSm),
                    OutlinedButton(
                      onPressed: () => _openRoute(AppRoutes.onboarding),
                      child: const Text('View Tour'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WelcomeHeader extends StatelessWidget {
  const _WelcomeHeader({required this.onViewTour});

  final VoidCallback onViewTour;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isMobile = Responsive.isMobile(context);

    return Card(
      child: Padding(
        padding: EdgeInsets.all(
          isMobile ? AppConstants.spaceLg : AppConstants.spaceXl,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.secondary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(
                        AppConstants.radiusXl,
                      ),
                    ),
                    child: Text(
                      'Legal Learning Hub',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: colorScheme.secondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppConstants.spaceSm + 4),
                  Text(
                    'Welcome to Courta',
                    style: theme.textTheme.displaySmall?.copyWith(
                      fontSize: isMobile ? 26 : 32,
                    ),
                  ),
                  const SizedBox(height: AppConstants.spaceXs + 2),
                  Text(
                    'Explore court terms, build legal awareness, and practice every day.',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            if (!isMobile) ...[
              const SizedBox(width: AppConstants.spaceLg),
              OutlinedButton.icon(
                onPressed: onViewTour,
                icon: const Icon(Icons.play_circle_outline_rounded, size: 18),
                label: const Text('Quick Tour'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SearchResultsPanel extends StatelessWidget {
  const _SearchResultsPanel({
    required this.query,
    required this.results,
    required this.onSelect,
  });

  final String query;
  final List<SearchTopicItem> results;
  final ValueChanged<SearchTopicItem> onSelect;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    if (results.isEmpty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spaceMd),
          child: Row(
            children: [
              Icon(
                Icons.search_off_rounded,
                color: colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: AppConstants.spaceSm + 4),
              Expanded(
                child: Text(
                  'No topics found for "$query".',
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          for (var i = 0; i < results.length && i < 5; i++) ...[
            if (i > 0) const Divider(height: 1),
            ListTile(
              leading: Icon(results[i].icon, color: colorScheme.secondary),
              title: Text(results[i].title, style: theme.textTheme.titleMedium),
              subtitle: Text(
                '${results[i].category} • ${results[i].subtitle}',
                style: theme.textTheme.bodyMedium,
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => onSelect(results[i]),
            ),
          ],
        ],
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.section,
    required this.onTap,
  });

  final LearningSectionData section;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final resolvedAccent = theme.brightness == Brightness.dark
        ? colorScheme.primary
        : section.accentColor;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spaceMd),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: section.accentColor.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(
                        AppConstants.radiusMd,
                      ),
                    ),
                    child: Icon(
                      section.icon,
                      color: resolvedAccent,
                      size: 22,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.arrow_outward_rounded,
                    size: 18,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.spaceMd),
              Text(
                section.title,
                style: theme.textTheme.titleMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                section.countLabel,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colorScheme.secondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ShortcutTile extends StatelessWidget {
  const _ShortcutTile({
    required this.shortcut,
    required this.onTap,
  });

  final LearningShortcut shortcut;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final resolvedAccent = theme.brightness == Brightness.dark
        ? colorScheme.primary
        : shortcut.accentColor;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spaceMd),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: shortcut.accentColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                ),
                child: Icon(
                  shortcut.icon,
                  color: resolvedAccent,
                  size: 22,
                ),
              ),
              const SizedBox(width: AppConstants.spaceMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(shortcut.title, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(
                      shortcut.subtitle,
                      style: theme.textTheme.bodyMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
