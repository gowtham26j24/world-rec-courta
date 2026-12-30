import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../shared/widgets/responsive_container.dart';
import '../../data/learning_sections.dart';

/// Full-page screen wrapper for pushed learning module routes.
class LearningSectionScreen extends StatelessWidget {
  const LearningSectionScreen({
    super.key,
    required this.section,
    this.highlightedQuery,
  });

  final LearningSectionData section;
  final String? highlightedQuery;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(section.title),
      ),
      body: LearningSectionBody(
        section: section,
        highlightedQuery: highlightedQuery,
      ),
    );
  }
}

/// Reusable body widget used both in pushed screens and Home navigation tabs.
class LearningSectionBody extends StatelessWidget {
  const LearningSectionBody({
    super.key,
    required this.section,
    this.highlightedQuery,
  });

  final LearningSectionData section;
  final String? highlightedQuery;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isMobile = Responsive.isMobile(context);
    final query = (highlightedQuery ?? '').trim().toLowerCase();

    final entries = query.isEmpty
        ? section.entries
        : section.entries.where((entry) {
            return entry.title.toLowerCase().contains(query) ||
                entry.subtitle.toLowerCase().contains(query) ||
                entry.tag.toLowerCase().contains(query);
          }).toList();

    return SingleChildScrollView(
      child: ResponsiveContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section summary banner.
            Card(
              child: Padding(
                padding: EdgeInsets.all(sectionCardPadding(isMobile)),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: section.accentColor.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(
                          AppConstants.radiusMd,
                        ),
                      ),
                      child: Icon(
                        section.icon,
                        color: theme.brightness == Brightness.dark
                            ? colorScheme.primary
                            : section.accentColor,
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: AppConstants.spaceMd),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  section.title,
                                  style: theme.textTheme.titleLarge,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: colorScheme.secondary.withValues(
                                    alpha: 0.12,
                                  ),
                                  borderRadius: BorderRadius.circular(
                                    AppConstants.radiusXl,
                                  ),
                                ),
                                child: Text(
                                  section.countLabel,
                                  style: theme.textTheme.labelMedium?.copyWith(
                                    color: colorScheme.secondary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppConstants.spaceXs + 2),
                          Text(
                            section.description,
                            style: theme.textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (query.isNotEmpty) ...[
              const SizedBox(height: AppConstants.spaceMd),
              Text(
                'Showing results for "$highlightedQuery"',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colorScheme.secondary,
                ),
              ),
            ],
            const SizedBox(height: AppConstants.spaceLg),
            Text(
              'Featured Topics',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: AppConstants.spaceSm + 4),
            if (entries.isEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppConstants.spaceXl),
                  child: Center(
                    child: Text(
                      'No matching topics in ${section.title}.',
                      style: theme.textTheme.bodyMedium,
                    ),
                  ),
                ),
              )
            else
              Column(
                children: [
                  for (var i = 0; i < entries.length; i++) ...[
                    if (i > 0) const SizedBox(height: AppConstants.spaceSm + 4),
                    _EntryTile(
                      entry: entries[i],
                      accentColor: section.accentColor,
                      onTap: () => _showEntrySheet(context, entries[i]),
                    ),
                  ],
                ],
              ),
          ],
        ),
      ),
    );
  }

  void _showEntrySheet(BuildContext context, LearningEntry entry) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppConstants.radiusXl),
        ),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(
            AppConstants.spaceLg,
            AppConstants.spaceSm,
            AppConstants.spaceLg,
            AppConstants.spaceXl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.secondary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppConstants.radiusXl),
                ),
                child: Text(
                  entry.tag,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colorScheme.secondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.spaceSm + 4),
              Text(entry.title, style: theme.textTheme.headlineMedium),
              const SizedBox(height: AppConstants.spaceXs),
              Text(
                entry.subtitle,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppConstants.spaceMd),
              Text(entry.summary, style: theme.textTheme.bodyLarge),
              const SizedBox(height: AppConstants.spaceLg),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Close'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _EntryTile extends StatelessWidget {
  const _EntryTile({
    required this.entry,
    required this.accentColor,
    required this.onTap,
  });

  final LearningEntry entry;
  final Color accentColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final resolvedAccent =
        theme.brightness == Brightness.dark ? colorScheme.primary : accentColor;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spaceMd),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                ),
                child: Icon(
                  Icons.article_outlined,
                  color: resolvedAccent,
                  size: 20,
                ),
              ),
              const SizedBox(width: AppConstants.spaceMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(entry.title, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(
                      entry.subtitle,
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppConstants.spaceSm),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(AppConstants.radiusSm),
                ),
                child: Text(
                  entry.tag,
                  style: theme.textTheme.labelMedium,
                ),
              ),
              const SizedBox(width: AppConstants.spaceXs),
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
