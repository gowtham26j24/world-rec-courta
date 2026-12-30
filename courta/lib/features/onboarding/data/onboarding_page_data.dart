import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Content model for a single Courta onboarding slide.
class OnboardingPageData {
  const OnboardingPageData({
    required this.eyebrow,
    required this.title,
    required this.description,
    required this.icon,
    required this.accentColor,
    required this.highlights,
  });

  final String eyebrow;
  final String title;
  final String description;
  final IconData icon;
  final Color accentColor;
  final List<String> highlights;
}

/// Three curated onboarding pages introducing Courta's core modules.
const List<OnboardingPageData> courtaOnboardingPages = [
  OnboardingPageData(
    eyebrow: 'Court Essentials',
    title: 'Master Court Terms',
    description:
        'Understand everyday courtroom vocabulary, filings, and legal roles explained in clear, plain language.',
    icon: Icons.gavel_rounded,
    accentColor: AppColors.primary,
    highlights: [
      'Plain-English glossary of key terms',
      'Common courtroom roles & phrases',
      'Quick reference for legal documents',
    ],
  ),
  OnboardingPageData(
    eyebrow: 'Know Your Rights',
    title: 'Build Legal Awareness',
    description:
        'Explore practical guides on citizen rights, court procedures, and responsible decision-making in daily life.',
    icon: Icons.balance_rounded,
    accentColor: AppColors.secondary,
    highlights: [
      'Essential rights & responsibilities',
      'Step-by-step procedural overviews',
      'Clear, trustworthy civic guidance',
    ],
  ),
  OnboardingPageData(
    eyebrow: 'Practice & Grow',
    title: 'Learning Activities',
    description:
        'Reinforce what you learn with interactive quizzes, realistic scenarios, and guided milestones at your own pace.',
    icon: Icons.school_rounded,
    accentColor: AppColors.accent,
    highlights: [
      'Bite-sized term & concept quizzes',
      'Real-world legal awareness scenarios',
      'Track your learning progress easily',
    ],
  ),
];
