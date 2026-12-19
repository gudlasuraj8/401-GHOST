import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:civiloop/app.dart';
import 'package:civiloop/shell/shell.dart';
import 'package:civiloop/features/dashboard/dashboard_page.dart';
import 'package:civiloop/features/map/map_page.dart';
import 'package:civiloop/features/auth/profile_pages.dart';
import 'package:civiloop/features/dashboard/quests_page.dart';
import 'package:civiloop/features/dashboard/impact_page.dart';
import 'package:civiloop/features/dashboard/waste_scanner_page.dart';
import 'package:civiloop/features/dashboard/waste_transformation_page.dart';
import 'package:civiloop/features/settings/settings_page.dart';
import 'package:civiloop/features/problems/reporting_pages.dart';

void main() {
  testWidgets('phone-sized dashboard and connected routes render',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.binding.setSurfaceSize(const Size(360, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const CivicLoopApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('demo-login')));
    await tester.pumpAndSettle();
    expect(find.byType(DashboardPage), findsOneWidget);

    final moduleCode = find.textContaining(RegExp(r'\bM[1-9]\d*(?:\.\d+)?\b'));
    expect(moduleCode, findsNothing);
    expect(find.byIcon(Icons.notifications), findsNothing);
    final dashboardScroll = find
        .descendant(
          of: find.byType(DashboardPage),
          matching: find.byType(Scrollable),
        )
        .first;
    await tester.scrollUntilVisible(
      find.text('Rewards you can redeem'),
      450,
      scrollable: dashboardScroll,
    );
    await tester.drag(dashboardScroll, const Offset(0, -800));
    await tester.pumpAndSettle();
    expect(find.text('Notifications'), findsNothing);
    expect(find.text('Your drain blockage report is now in progress.'),
        findsNothing);
    expect(moduleCode, findsNothing);

    const destinations = <String, Type>{
      '/profile': ProfilePage,
      '/map': MapPage,
      '/report': ReportLanding,
      '/quests': QuestsPage,
      '/impact': ImpactPage,
      '/waste/scan': WasteScannerPage,
      '/waste/transform': WasteTransformationPage,
      '/report/new': NewReportPage,
      '/settings': SettingsPage,
    };
    for (final entry in destinations.entries) {
      final nav = Navigator.of(tester.element(find.byType(Shell)));
      nav.pushNamed(entry.key);
      await tester.pumpAndSettle(const Duration(milliseconds: 100));
      expect(find.byType(entry.value), findsOneWidget, reason: entry.key);
      expect(moduleCode, findsNothing, reason: entry.key);
      expect(find.byIcon(Icons.notifications), findsNothing, reason: entry.key);
      // Exercise visible and lazy content near the bottom of phone screens.
      final scrollables = find.descendant(
        of: find.byType(entry.value),
        matching: find.byType(Scrollable),
      );
      if (scrollables.evaluate().isNotEmpty) {
        for (var n = 0; n < 6; n++) {
          await tester.drag(scrollables.first, const Offset(0, -420),
              warnIfMissed: false);
          await tester.pumpAndSettle();
        }
      }
      expect(tester.takeException(), isNull,
          reason: 'render error on ${entry.key}');
      nav.pop();
      await tester.pumpAndSettle();
    }
  });
}
