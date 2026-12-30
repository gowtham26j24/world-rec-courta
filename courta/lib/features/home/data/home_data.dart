import 'package:flutter/material.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../learning/data/learning_sections.dart';

/// Quick-access shortcut displayed on the Home screen.
class LearningShortcut {
  const LearningShortcut({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    required this.route,
    this.argument,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final String route;
  final String? argument;
}

/// Flattened search item mapping live queries to their target screens.
class SearchTopicItem {
  const SearchTopicItem({
    required this.title,
    required this.subtitle,
    required this.category,
    required this.icon,
    required this.route,
    required this.queryArgument,
  });

  final String title;
  final String subtitle;
  final String category;
  final IconData icon;
  final String route;
  final String queryArgument;
}

/// Learning shortcuts displayed below the category cards on Home.
const List<LearningShortcut> homeLearningShortcuts = [
  LearningShortcut(
    title: 'Daily Term',
    subtitle: 'Review "Affidavit" today',
    icon: Icons.bolt_rounded,
    accentColor: AppColors.primary,
    route: AppRoutes.glossary,
    argument: 'Affidavit',
  ),
  LearningShortcut(
    title: 'Start Quiz',
    subtitle: '5-question courtroom check',
    icon: Icons.play_arrow_rounded,
    accentColor: AppColors.accent,
    route: AppRoutes.quizzes,
  ),
  LearningShortcut(
    title: 'Know Your Rights',
    subtitle: 'Essential civic guides',
    icon: Icons.shield_outlined,
    accentColor: AppColors.secondary,
    route: AppRoutes.awareness,
  ),
  LearningShortcut(
    title: 'Saved Items',
    subtitle: 'Revisit bookmarked topics',
    icon: Icons.bookmark_outline_rounded,
    accentColor: AppColors.primaryLight,
    route: AppRoutes.saved,
  ),
];

/// Builds a searchable index across all learning categories and entries.
List<SearchTopicItem> buildSearchIndex() {
  final items = <SearchTopicItem>[];
  for (final section in [...allLearningSections, savedSection]) {
    for (final entry in section.entries) {
      items.add(
        SearchTopicItem(
          title: entry.title,
          subtitle: entry.subtitle,
          category: section.title,
          icon: section.icon,
          route: section.route,
          queryArgument: entry.title,
        ),
      );
    }
  }
  return items;
}
