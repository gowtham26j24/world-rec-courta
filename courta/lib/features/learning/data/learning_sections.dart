import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_colors.dart';

/// Represents a preview entry inside a Courta learning module.
class LearningEntry {
  const LearningEntry({
    required this.title,
    required this.subtitle,
    required this.summary,
    required this.tag,
  });

  final String title;
  final String subtitle;
  final String summary;
  final String tag;
}

/// Content definition for each navigable Courta learning section.
class LearningSectionData {
  const LearningSectionData({
    required this.id,
    required this.route,
    required this.title,
    required this.description,
    required this.icon,
    required this.accentColor,
    required this.countLabel,
    required this.entries,
  });

  final String id;
  final String route;
  final String title;
  final String description;
  final IconData icon;
  final Color accentColor;
  final String countLabel;
  final List<LearningEntry> entries;
}

const LearningSectionData glossarySection = LearningSectionData(
  id: 'glossary',
  route: AppRoutes.glossary,
  title: 'Court Terms',
  description:
      'Plain-English definitions of common courtroom phrases, roles, and filings.',
  icon: Icons.gavel_rounded,
  accentColor: AppColors.primary,
  countLabel: '48 terms',
  entries: [
    LearningEntry(
      title: 'Affidavit',
      subtitle: 'Written sworn statement',
      summary:
          'A formal written statement of facts confirmed by oath or affirmation for use as evidence in court.',
      tag: 'Document',
    ),
    LearningEntry(
      title: 'Plaintiff',
      subtitle: 'Party initiating a civil case',
      summary:
          'The person or organization who files a formal complaint asking the court for a legal remedy.',
      tag: 'Role',
    ),
    LearningEntry(
      title: 'Subpoena',
      subtitle: 'Official court summons',
      summary:
          'A court-issued order requiring a witness to appear in court or produce specific documents.',
      tag: 'Order',
    ),
    LearningEntry(
      title: 'Adjournment',
      subtitle: 'Postponing a hearing',
      summary:
          'A temporary pause or rescheduling of a court proceeding to a later date or time.',
      tag: 'Procedure',
    ),
  ],
);

const LearningSectionData awarenessSection = LearningSectionData(
  id: 'awareness',
  route: AppRoutes.awareness,
  title: 'Legal Awareness',
  description:
      'Practical guides covering everyday citizen rights, duties, and court processes.',
  icon: Icons.balance_rounded,
  accentColor: AppColors.secondary,
  countLabel: '16 guides',
  entries: [
    LearningEntry(
      title: 'Right to Legal Aid',
      subtitle: 'Accessing representation',
      summary:
          'Learn when free or subsidized legal representation is available and how to request it early.',
      tag: 'Rights',
    ),
    LearningEntry(
      title: 'Understanding Court Notices',
      subtitle: 'How to read & respond',
      summary:
          'Key dates, case numbers, and response steps to verify whenever you receive an official notice.',
      tag: 'Guide',
    ),
    LearningEntry(
      title: 'Consumer Protection Basics',
      subtitle: 'Disputes & fair remedies',
      summary:
          'An overview of documenting complaints, warranty claims, and formal dispute resolution channels.',
      tag: 'Everyday Law',
    ),
  ],
);

const LearningSectionData quizzesSection = LearningSectionData(
  id: 'quizzes',
  route: AppRoutes.quizzes,
  title: 'Learning Quizzes',
  description:
      'Quick, focused practice quizzes to reinforce court vocabulary and legal concepts.',
  icon: Icons.quiz_rounded,
  accentColor: AppColors.accent,
  countLabel: '12 quizzes',
  entries: [
    LearningEntry(
      title: 'Courtroom Roles Quiz',
      subtitle: '5 questions • Beginner',
      summary:
          'Identify the responsibilities of judges, clerks, bailiffs, plaintiffs, and defense counsel.',
      tag: '5 mins',
    ),
    LearningEntry(
      title: 'Common Filings Challenge',
      subtitle: '8 questions • Intermediate',
      summary:
          'Distinguish between affidavits, petitions, motions, injunctions, and subpoenas.',
      tag: '8 mins',
    ),
    LearningEntry(
      title: 'Rights & Remedies Check',
      subtitle: '6 questions • Beginner',
      summary:
          'Test your grasp of everyday legal protections and standard dispute resolution steps.',
      tag: '6 mins',
    ),
  ],
);

const LearningSectionData scenariosSection = LearningSectionData(
  id: 'scenarios',
  route: AppRoutes.scenarios,
  title: 'Case Scenarios',
  description:
      'Step-by-step realistic situations showing how legal concepts apply in daily life.',
  icon: Icons.menu_book_rounded,
  accentColor: Color(0xFF4338CA),
  countLabel: '8 scenarios',
  entries: [
    LearningEntry(
      title: 'Preparing for a Small Claims Hearing',
      subtitle: 'Evidence & timeline walkthrough',
      summary:
          'Follow how to organize receipts, written correspondence, and concise talking points.',
      tag: 'Civil',
    ),
    LearningEntry(
      title: 'Responding to a Tenancy Notice',
      subtitle: 'Reviewing deadlines & terms',
      summary:
          'Understand notice periods, written documentation, and mediation options before escalation.',
      tag: 'Housing',
    ),
    LearningEntry(
      title: 'Serving as a Witness',
      subtitle: 'What to expect on hearing day',
      summary:
          'Walk through check-in, oath procedure, direct questioning, and courtroom etiquette.',
      tag: 'Procedure',
    ),
  ],
);

const LearningSectionData savedSection = LearningSectionData(
  id: 'saved',
  route: AppRoutes.saved,
  title: 'Saved Items',
  description:
      'Your bookmarked court terms, awareness guides, and practice modules in one place.',
  icon: Icons.bookmark_rounded,
  accentColor: AppColors.primaryLight,
  countLabel: '2 saved',
  entries: [
    LearningEntry(
      title: 'Affidavit',
      subtitle: 'Saved from Court Terms',
      summary:
          'A formal written statement of facts confirmed by oath or affirmation for use as evidence in court.',
      tag: 'Term',
    ),
    LearningEntry(
      title: 'Right to Legal Aid',
      subtitle: 'Saved from Legal Awareness',
      summary:
          'Learn when free or subsidized legal representation is available and how to request it early.',
      tag: 'Guide',
    ),
  ],
);

const List<LearningSectionData> allLearningSections = [
  glossarySection,
  awarenessSection,
  quizzesSection,
  scenariosSection,
];

/// Utility for looking up spacing consistently inside learning modules.
double sectionCardPadding(bool isMobile) =>
    isMobile ? AppConstants.spaceMd : AppConstants.spaceLg;
