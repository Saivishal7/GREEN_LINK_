import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:greenlink/core/constants/app_routes.dart';
import 'package:greenlink/features/demo/demo_session_controller.dart';
import 'package:greenlink/features/demo/models/demo_persona.dart';
import 'package:greenlink/features/notifications/services/notifications_controller.dart';
import 'package:greenlink/main.dart';
import 'package:greenlink/routing/app_router.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  setUp(() {
    demoSessionController.enterDemo(
      perspective: DemoStakeholderPerspective.materialProvider,
    );
    notificationsController.restoreDemoNotifications();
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

    appRouter.go(AppRoutes.landing);
    appRouter.go(route);
    await tester.pumpWidget(const GreenLinkApp());
    await tester.pumpAndSettle();
  }

  group('Profile & Notifications tests', () {
    testWidgets(
        'renders profile, validates and saves edits, and displays organisation context',
        (tester) async {
      await pumpRoute(tester, AppRoutes.profile, const Size(1440, 900));

      expect(find.text('User Profile & Preferences'), findsOneWidget);
      expect(find.text('Vikramaditya Nair'), findsOneWidget);
      expect(find.text('Apex Tech Campus Bengaluru'), findsWidgets);
      expect(find.byKey(const Key('profile_org_context_card')), findsOneWidget);
      expect(find.byKey(const Key('profile_security_card')), findsOneWidget);

      // Edit profile with validation check then valid save
      await tester.tap(find.byKey(const Key('profile_edit_toggle_btn')));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const Key('profile_name_field')),
        'A',
      );
      final saveBtn = find.byKey(const Key('profile_save_btn'));
      await tester.ensureVisible(saveBtn);
      await tester.tap(saveBtn);
      await tester.pumpAndSettle();
      expect(find.text('Enter your full name (min 2 characters).'), findsOneWidget);

      await tester.enterText(
        find.byKey(const Key('profile_name_field')),
        'Vikram Nair Updated',
      );
      await tester.ensureVisible(saveBtn);
      await tester.tap(saveBtn);
      await tester.pumpAndSettle();

      expect(find.text('Vikram Nair Updated'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
        'AppShell notification preview opens, navigates to centre, filters, marks read, and deletes',
        (tester) async {
      await pumpRoute(tester, AppRoutes.dashboard, const Size(1440, 900));

      expect(find.byKey(const Key('appshell_unread_badge')), findsOneWidget);
      await tester.tap(find.byKey(const Key('appshell_notifications_btn')));
      await tester.pumpAndSettle();

      expect(
        find.byKey(const Key('notification_preview_dialog')),
        findsOneWidget,
      );
      await tester.tap(find.byKey(const Key('view_all_notifications_btn')));
      await tester.pumpAndSettle();

      expect(find.text('Notification Centre'), findsOneWidget);
      expect(find.byKey(const Key('notif_item_NTF-1001')), findsOneWidget);

      // Filter by Unread Only
      await tester.tap(find.byKey(const Key('notif_unread_filter')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('notif_item_NTF-1001')), findsOneWidget);
      expect(find.byKey(const Key('notif_item_NTF-1006')), findsNothing);

      // Turn off unread filter, filter by category, delete item, mark all read
      await tester.tap(find.byKey(const Key('notif_unread_filter')));
      await tester.pumpAndSettle();

      await tester.tap(
        find.byKey(const Key('notif_filter_collectionUpdates')),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('notif_item_NTF-1001')), findsOneWidget);
      expect(find.byKey(const Key('notif_item_NTF-1006')), findsNothing);

      await tester.tap(find.byKey(const Key('notif_filter_all')));
      await tester.pumpAndSettle();

      final deleteBtn = find.byKey(const Key('notif_delete_NTF-1006'));
      await tester.ensureVisible(deleteBtn);
      await tester.tap(deleteBtn);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('notif_item_NTF-1006')), findsNothing);

      final markAllBtn = find.byKey(const Key('notif_mark_all_read_btn'));
      await tester.ensureVisible(markAllBtn);
      await tester.tap(markAllBtn);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('appshell_unread_badge')), findsNothing);

      // Navigate to related module from detail panel
      final openModule = find.byKey(const Key('notif_open_module_btn'));
      await tester.ensureVisible(openModule);
      await tester.tap(openModule);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('notif_detail_panel')), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('persona switching updates profile and notifications',
        (tester) async {
      await pumpRoute(tester, AppRoutes.notifications, const Size(1440, 900));
      expect(find.byKey(const Key('notif_item_NTF-1010')), findsNothing);

      demoSessionController.switchPerspective(
        DemoStakeholderPerspective.platformAdmin,
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('notif_item_NTF-1010')), findsOneWidget);
    });

    testWidgets('renders profile & notifications cleanly on tablet and mobile',
        (tester) async {
      await pumpRoute(tester, AppRoutes.profile, const Size(800, 1024));
      expect(find.text('User Profile & Preferences'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await pumpRoute(tester, AppRoutes.notifications, const Size(390, 844));
      expect(find.text('Notification Centre'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}

