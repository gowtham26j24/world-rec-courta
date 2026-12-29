import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:skillflow/app.dart';
import 'package:skillflow/models/skillflow_data.dart';

void main() {
  testWidgets('Get Started opens registration and Register opens main app', (
    tester,
  ) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(milliseconds: 1900));
    expect(find.text('Welcome to SkillFlow'), findsOneWidget);
    expect(find.byKey(const Key('get_started_button')), findsOneWidget);
    expect(find.byKey(const Key('login_button')), findsOneWidget);

    await tester.tap(find.byKey(const Key('get_started_button')));
    await tester.pump();

    expect(find.byKey(const Key('register_name')), findsOneWidget);
    await tester.enterText(find.byKey(const Key('register_name')), 'Test Learner');
    await tester.enterText(
      find.byKey(const Key('register_email')),
      'learner@skillflow.app',
    );
    await tester.enterText(
      find.byKey(const Key('register_phone')),
      '9876543210',
    );
    await tester.enterText(
      find.byKey(const Key('register_password')),
      'password123',
    );
    await tester.tap(find.byKey(const Key('register_button')));
    await tester.pump();

    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });

  testWidgets('Login button opens the login form', (tester) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(milliseconds: 1900));

    await tester.tap(find.byKey(const Key('login_button')));
    await tester.pump();

    expect(find.byKey(const Key('email_field')), findsOneWidget);
    expect(find.byKey(const Key('password_field')), findsOneWidget);
    expect(find.byKey(const Key('submit_login_button')), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('email_field')),
      'learner@skillflow.app',
    );
    await tester.enterText(
      find.byKey(const Key('password_field')),
      'password123',
    );
    await tester.tap(find.byKey(const Key('submit_login_button')));
    await tester.pumpAndSettle();

    expect(find.text('SkillFlow'), findsOneWidget);
  });

  testWidgets('Every course card opens matching details and Back returns', (
    tester,
  ) async {
    await tester.pumpWidget(const SkillFlowApp());
    await tester.pump(const Duration(milliseconds: 1900));
    await tester.tap(find.byKey(const Key('login_button')));
    await tester.pump();
    await tester.enterText(
      find.byKey(const Key('email_field')),
      'learner@skillflow.app',
    );
    await tester.enterText(
      find.byKey(const Key('password_field')),
      'password123',
    );
    await tester.tap(find.byKey(const Key('submit_login_button')));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    for (final course in courses) {
      final cardKey = Key('course_${course.id}');
      await tester.scrollUntilVisible(
        find.byKey(cardKey),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.byKey(cardKey));
      await tester.pumpAndSettle();

      expect(
        find.byKey(Key('course_details_${course.id}')),
        findsOneWidget,
        reason: '${course.name} should open its details screen',
      );
      expect(find.text(course.name), findsWidgets);
      expect(find.text(course.description), findsOneWidget);
      expect(find.text('₹${course.fees}'), findsOneWidget);
      expect(find.text(course.duration), findsOneWidget);
      expect(find.text(course.location), findsOneWidget);
      expect(find.text(course.eligibility), findsOneWidget);
      expect(find.text('${course.rating} / 5'), findsOneWidget);

      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      expect(find.byKey(cardKey), findsOneWidget);
    }
  });
}
