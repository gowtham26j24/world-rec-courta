import 'package:courta/app.dart';
import 'package:courta/features/learning/presentation/screens/learning_section_screen.dart';
import 'package:courta/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:courta/features/splash/presentation/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pumpPastSplash(WidgetTester tester) async {
  // Advance past the 2.4s splash timer and allow the 450ms fade transition to complete.
  await tester.pump(const Duration(milliseconds: 2500));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('splash transitions to onboarding and Get Started opens home', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const CourtaApp());
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.text('Courta'), findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);

    await _pumpPastSplash(tester);

    // Page 1: Court Terms
    expect(find.byType(SplashScreen), findsNothing);
    expect(find.byType(OnboardingScreen), findsOneWidget);
    expect(find.text('Master Court Terms'), findsOneWidget);

    // Page 2: Legal Awareness
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Build Legal Awareness'), findsOneWidget);

    // Page 3: Learning Activities
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Learning Activities'), findsOneWidget);

    // Navigate to HomeScreen
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingScreen), findsNothing);
    expect(find.text('Welcome to Courta'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);
    expect(find.text('Learning Shortcuts'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
  });

  testWidgets('Skip opens desktop home and connects search, categories, shortcuts', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const CourtaApp());
    await _pumpPastSplash(tester);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);

    // Toggle dark mode.
    await tester.tap(find.byTooltip('Switch to dark mode'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Switch to light mode'), findsOneWidget);

    // Search filters live and navigates to the matching section.
    await tester.enterText(find.byType(TextField), 'Subpoena');
    await tester.pumpAndSettle();
    final searchResult = find.descendant(
      of: find.byType(ListTile),
      matching: find.text('Subpoena'),
    );
    expect(searchResult, findsOneWidget);

    await tester.tap(searchResult);
    await tester.pumpAndSettle();
    expect(find.byType(LearningSectionScreen), findsOneWidget);
    expect(find.text('Showing results for "Subpoena"'), findsOneWidget);

    // Navigate back and open a category card.
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Legal Awareness'));
    await tester.tap(find.text('Legal Awareness'));
    await tester.pumpAndSettle();
    expect(find.text('Right to Legal Aid'), findsOneWidget);

    // Navigate back and open a learning shortcut.
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Start Quiz'));
    await tester.tap(find.text('Start Quiz'));
    await tester.pumpAndSettle();
    expect(find.text('Courtroom Roles Quiz'), findsOneWidget);
  });
}
