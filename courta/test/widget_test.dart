import 'package:courta/app.dart';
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
    expect(find.text('Next'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);

    // Page 2: Legal Awareness
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Build Legal Awareness'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);

    // Page 3: Learning Activities
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Learning Activities'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    // Navigate to HomeScreen
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingScreen), findsNothing);
    expect(find.text('Welcome to Courta'), findsOneWidget);
    expect(find.text('Mobile layout'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
  });

  testWidgets('Skip jumps directly from onboarding to home', (tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const CourtaApp());
    await _pumpPastSplash(tester);

    expect(find.byType(OnboardingScreen), findsOneWidget);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingScreen), findsNothing);
    expect(find.text('Desktop layout'), findsOneWidget);
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);

    await tester.tap(find.byTooltip('Switch to dark mode'));
    await tester.pumpAndSettle();

    expect(find.byTooltip('Switch to light mode'), findsOneWidget);
  });
}
