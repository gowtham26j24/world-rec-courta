import 'package:courta/app.dart';
import 'package:courta/features/splash/presentation/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pumpPastSplash(WidgetTester tester) async {
  // Advance past the 2.4s splash timer and allow the 450ms fade transition to complete.
  await tester.pump(const Duration(milliseconds: 2500));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('displays splash screen and navigates to home', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const CourtaApp());
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.text('Courta'), findsOneWidget);
    expect(find.text('C'), findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    expect(find.text('Preparing your experience...'), findsOneWidget);

    await _pumpPastSplash(tester);

    expect(find.byType(SplashScreen), findsNothing);
    expect(find.text('Welcome to Courta'), findsOneWidget);
    expect(find.text('Mobile layout'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
  });

  testWidgets('switches to desktop rail and toggles theme mode', (tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const CourtaApp());
    await _pumpPastSplash(tester);

    expect(find.text('Desktop layout'), findsOneWidget);
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);

    await tester.tap(find.byTooltip('Switch to dark mode'));
    await tester.pumpAndSettle();

    expect(find.byTooltip('Switch to light mode'), findsOneWidget);
  });
}
