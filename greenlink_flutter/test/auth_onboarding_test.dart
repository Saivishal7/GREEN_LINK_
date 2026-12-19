import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:greenlink/core/constants/app_routes.dart';
import 'package:greenlink/features/demo/demo_session_controller.dart';
import 'package:greenlink/main.dart';
import 'package:greenlink/routing/app_router.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  setUp(() {
    demoSessionController.exitDemo();
  });

  Future<void> pumpRoute(
    WidgetTester tester,
    String route,
    Size size,
  ) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    appRouter.go(route);
    await tester.pumpWidget(const GreenLinkApp());
    await tester.pumpAndSettle();
  }

  group('Login Page tests', () {
    testWidgets('renders cleanly on desktop, tablet, and mobile',
        (tester) async {
      for (final size in const [
        Size(1440, 900),
        Size(800, 1024),
        Size(390, 844),
      ]) {
        await pumpRoute(tester, AppRoutes.login, size);
        expect(find.text('Welcome back to GreenLink.'), findsOneWidget);
        expect(find.byKey(const Key('login_email_field')), findsOneWidget);
        expect(find.byKey(const Key('login_password_field')), findsOneWidget);
        expect(find.text('Remember me'), findsOneWidget);
        expect(find.text('Forgot password?'), findsOneWidget);
        expect(find.text('Continue Exploring Demo'), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
    });

    testWidgets('Continue Exploring Demo enters Demo Mode and goes to dashboard',
        (tester) async {
      await pumpRoute(tester, AppRoutes.login, const Size(1440, 900));

      final demoBtn = find.byKey(const Key('login_continue_demo_button'));
      await tester.ensureVisible(demoBtn);
      await tester.tap(demoBtn);
      await tester.pumpAndSettle();

      expect(demoSessionController.isDemoActive, isTrue);
      expect(find.text('DEMO MODE'), findsOneWidget);
      expect(find.text('Listed Materials & Pickup Requests'), findsOneWidget);
    });

    testWidgets('navigates from login to forgot password and reset password',
        (tester) async {
      await pumpRoute(tester, AppRoutes.login, const Size(1440, 900));

      final forgotBtn = find.text('Forgot password?');
      await tester.ensureVisible(forgotBtn);
      await tester.tap(forgotBtn);
      await tester.pumpAndSettle();
      expect(find.text('Reset your password.'), findsOneWidget);

      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('forgot_email_field')),
          matching: find.byType(TextFormField),
        ),
        'ops@greenlink.in',
      );
      final forgotSubmit = find.byKey(const Key('forgot_submit_button'));
      await tester.ensureVisible(forgotSubmit);
      await tester.tap(forgotSubmit);
      await tester.pumpAndSettle();

      final toResetBtn = find.byKey(const Key('forgot_to_reset_button'));
      expect(toResetBtn, findsOneWidget);
      await tester.ensureVisible(toResetBtn);
      await tester.tap(toResetBtn);
      await tester.pumpAndSettle();

      expect(find.text('Set a new password.'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('Registration & Email Verification tests', () {
    testWidgets('validates required fields, terms, and navigates to verify',
        (tester) async {
      await pumpRoute(tester, AppRoutes.register, const Size(1440, 900));

      // Submit empty form to trigger validation
      final submitBtn = find.byKey(const Key('register_submit_button'));
      await tester.ensureVisible(submitBtn);
      await tester.tap(submitBtn);
      await tester.pumpAndSettle();

      expect(find.text('Full name is required'), findsOneWidget);
      expect(find.text('Email address is required'), findsOneWidget);
      expect(
        find.text('You must accept the Terms & Conditions to continue'),
        findsOneWidget,
      );

      // Fill valid registration details
      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('register_full_name')),
          matching: find.byType(TextFormField),
        ),
        'Aarav Sharma',
      );
      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('register_email')),
          matching: find.byType(TextFormField),
        ),
        'aarav@ecocircuit.in',
      );
      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('register_org_name')),
          matching: find.byType(TextFormField),
        ),
        'EcoCircuit Recovery',
      );
      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('register_phone')),
          matching: find.byType(TextFormField),
        ),
        '9876543210',
      );
      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('register_password')),
          matching: find.byType(TextFormField),
        ),
        'SecurePass123',
      );
      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('register_confirm_password')),
          matching: find.byType(TextFormField),
        ),
        'SecurePass123',
      );

      final terms = find.byKey(const Key('register_terms_checkbox'));
      await tester.ensureVisible(terms);
      await tester.tap(terms);
      await tester.pumpAndSettle();

      await tester.ensureVisible(submitBtn);
      await tester.tap(submitBtn);
      await tester.pumpAndSettle();

      expect(find.text('Verify your email address.'), findsOneWidget);
      expect(find.text('aarav@ecocircuit.in'), findsOneWidget);

      // Continue to Organisation Onboarding
      await tester.tap(find.byKey(const Key('verify_email_continue_button')));
      await tester.pumpAndSettle();

      expect(find.text('Step 1: Organisation Information'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('Organisation Onboarding tests', () {
    testWidgets(
        'supports multi-capability selection and completes 3-step onboarding',
        (tester) async {
      await pumpRoute(tester, AppRoutes.roleSelection, const Size(1440, 900));

      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('onboarding_org_name')),
          matching: find.byType(TextFormField),
        ),
        'Meridian Circular',
      );
      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('onboarding_description')),
          matching: find.byType(TextFormField),
        ),
        'Multi-stream sorting and dismantling hub.',
      );
      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('onboarding_address')),
          matching: find.byType(TextFormField),
        ),
        'Electronic City, Bengaluru',
      );
      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('onboarding_contact')),
          matching: find.byType(TextFormField),
        ),
        '+91 9876543210',
      );

      final nextStep1 = find.byKey(const Key('onboarding_next_button'));
      await tester.ensureVisible(nextStep1);
      await tester.tap(nextStep1);
      await tester.pumpAndSettle();

      expect(
        find.text('Step 2: Select Organisation Capabilities'),
        findsOneWidget,
      );

      // Select multiple capabilities (Collection is pre-selected)
      for (final cap in const ['Segregation', 'Dismantling', 'Recycling']) {
        final tile = find.text(cap);
        await tester.ensureVisible(tile);
        await tester.tap(tile);
      }
      await tester.pumpAndSettle();

      final nextBtn = find.byKey(const Key('onboarding_next_button'));
      await tester.ensureVisible(nextBtn);
      await tester.tap(nextBtn);
      await tester.pumpAndSettle();

      expect(find.text('Step 3: Review & Confirmation'), findsOneWidget);
      expect(find.text('SELECTED CAPABILITIES (4)'), findsOneWidget);

      final confirmBtn = find.byKey(const Key('onboarding_confirm_button'));
      await tester.ensureVisible(confirmBtn);
      await tester.tap(confirmBtn);
      await tester.pumpAndSettle();

      expect(find.text('Meridian Circular is ready.'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('onboarding renders cleanly on mobile (390x844)',
        (tester) async {
      await pumpRoute(tester, AppRoutes.roleSelection, const Size(390, 844));
      expect(find.text('Step 1: Organisation Information'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}

