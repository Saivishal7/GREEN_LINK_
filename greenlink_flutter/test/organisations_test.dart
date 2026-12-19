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
    demoSessionController.enterDemo();
  });

  Future<void> pumpOrganisations(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    appRouter.go(AppRoutes.landing);
    appRouter.go(AppRoutes.organisations);
    await tester.pumpWidget(const GreenLinkApp());
    await tester.pumpAndSettle();
  }

  group('Organisation Management tests', () {
    testWidgets('overview renders and Edit Organisation opens Profile tab',
        (tester) async {
      await pumpOrganisations(tester, const Size(1440, 900));

      expect(
        find.text('Organisation Identity, Capabilities & Facilities'),
        findsOneWidget,
      );
      expect(find.text('Apex Tech Campus Bengaluru'), findsWidgets);

      final editBtn = find.byKey(const Key('org_edit_button'));
      await tester.ensureVisible(editBtn);
      await tester.tap(editBtn);
      await tester.pumpAndSettle();

      expect(find.text('Edit Organisation Profile'), findsOneWidget);

      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('org_profile_name')),
          matching: find.byType(TextFormField),
        ),
        'Apex Circular Campus',
      );
      final saveBtn = find.byKey(const Key('org_profile_save_button'));
      await tester.ensureVisible(saveBtn);
      await tester.tap(saveBtn);
      await tester.pumpAndSettle();

      final overviewTab = find.text('Overview').last;
      await tester.ensureVisible(overviewTab);
      await tester.tap(overviewTab);
      await tester.pumpAndSettle();
      expect(find.text('Apex Circular Campus'), findsWidgets);
      expect(tester.takeException(), isNull);
    });

    testWidgets('capabilities tab supports multiple capability selection',
        (tester) async {
      await pumpOrganisations(tester, const Size(1440, 900));

      await tester.tap(find.text('Capabilities'));
      await tester.pumpAndSettle();

      expect(find.text('Organisation Capabilities (1 Active)'), findsOneWidget);

      await tester.tap(find.text('Collection'));
      await tester.pumpAndSettle();
      expect(find.text('Organisation Capabilities (2 Active)'), findsOneWidget);

      final seg = find.text('Segregation');
      await tester.ensureVisible(seg);
      await tester.tap(seg);
      await tester.pumpAndSettle();
      expect(find.text('Organisation Capabilities (3 Active)'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('members tab invites, updates permission, and removes member',
        (tester) async {
      await pumpOrganisations(tester, const Size(1440, 900));

      await tester.tap(find.text('Members'));
      await tester.pumpAndSettle();
      expect(find.text('Members & Permissions (4)'), findsOneWidget);

      await tester.tap(find.byKey(const Key('invite_member_button')));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('invite_member_name')),
          matching: find.byType(TextFormField),
        ),
        'Priya Verma',
      );
      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('invite_member_email')),
          matching: find.byType(TextFormField),
        ),
        'priya@organisation.demo',
      );
      await tester.tap(find.byKey(const Key('invite_member_submit')));
      await tester.pumpAndSettle();

      expect(find.text('Members & Permissions (5)'), findsOneWidget);
      expect(find.text('Priya Verma'), findsOneWidget);

      final removeBtn = find.byTooltip('Remove Priya Verma');
      await tester.ensureVisible(removeBtn);
      await tester.tap(removeBtn);
      await tester.pumpAndSettle();

      await tester.tap(find.text('Remove'));
      await tester.pumpAndSettle();
      expect(find.text('Members & Permissions (4)'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('locations tab adds a new facility', (tester) async {
      await pumpOrganisations(tester, const Size(1440, 900));

      await tester.tap(find.text('Locations'));
      await tester.pumpAndSettle();
      expect(find.text('Locations & Facilities (3)'), findsOneWidget);

      await tester.tap(find.byKey(const Key('add_facility_button')));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('facility_name_field')),
          matching: find.byType(TextFormField),
        ),
        'South Recovery Annex',
      );
      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('facility_address_field')),
          matching: find.byType(TextFormField),
        ),
        'Plot 99, Hosur Road',
      );
      await tester.enterText(
        find.descendant(
          of: find.byKey(const Key('facility_contact_field')),
          matching: find.byType(TextFormField),
        ),
        '+91 80 4120 9900',
      );

      final saveFacility = find.byKey(const Key('facility_save_button'));
      await tester.ensureVisible(saveFacility);
      await tester.tap(saveFacility);
      await tester.pumpAndSettle();

      expect(find.text('Locations & Facilities (4)'), findsOneWidget);
      expect(find.text('South Recovery Annex'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('verification tab switches between demo states',
        (tester) async {
      await pumpOrganisations(tester, const Size(1440, 900));

      await tester.tap(find.text('Verification'));
      await tester.pumpAndSettle();
      expect(find.text('VERIFICATION PROGRESS (100%)'), findsOneWidget);

      final underReviewChip =
          find.byKey(const Key('verify_state_underReview'));
      await tester.ensureVisible(underReviewChip);
      await tester.tap(underReviewChip);
      await tester.pumpAndSettle();
      expect(find.text('VERIFICATION PROGRESS (75%)'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('renders without overflow on tablet (800x1024)',
        (tester) async {
      await pumpOrganisations(tester, const Size(800, 1024));
      expect(find.text('Apex Tech Campus Bengaluru'), findsWidgets);
      expect(tester.takeException(), isNull);
    });

    testWidgets('renders without overflow on mobile (390x844)',
        (tester) async {
      await pumpOrganisations(tester, const Size(390, 844));
      expect(find.text('Apex Tech Campus Bengaluru'), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  });
}
