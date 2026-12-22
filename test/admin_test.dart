import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/app.dart';
import 'package:gharmanager_advance/widgets/filter_button.dart';

import 'test_helpers.dart';

// Tests the admin screens: overview, hotels, approvals and reports.
void main() {
  testWidgets('admin flow', (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;

    // Wait until pop-up messages at the bottom are gone
    Future<void> waitForSnackBars() async {
      for (int i = 0; i < 3; i++) {
        await tester.pump(const Duration(seconds: 5));
        await tester.pumpAndSettle();
      }
    }

    // Go from Splash to Login
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    // Log in as the admin
    await tester.enterText(find.byType(TextFormField).at(0), 'admin@ghar.com');
    await tester.enterText(find.byType(TextFormField).at(1), '123456');
    await tester.tap(find.text('Login').last);
    await tester.pumpAndSettle();

    // Overview
    expect(find.text('Hotels listed'), findsOneWidget);
    expect(find.text('Rs 41,700'), findsOneWidget); // confirmed revenue
    expect(find.text('Latest requests'), findsOneWidget);

    // "See all" opens Approvals
    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();
    expect(find.text('3 hotels waiting for a decision'), findsOneWidget);

    // Approve the first hotel, reject the second
    await tester.tap(find.text('Approve').first);
    await tester.pumpAndSettle();
    expect(find.text('2 hotels waiting for a decision'), findsOneWidget);
    await waitForSnackBars();
    await tester.tap(find.text('Reject').first);
    await tester.pumpAndSettle();
    expect(find.text('1 hotels waiting for a decision'), findsOneWidget);
    await waitForSnackBars();

    // Himalaya Retreat has missing documents, so Approve does nothing
    await tester.tap(find.text('Approve'));
    await tester.pumpAndSettle();
    expect(find.text('1 hotels waiting for a decision'), findsOneWidget);

    // Hotels: filter and search
    await tester.tap(find.byIcon(Icons.apartment_rounded).last);
    await tester.pumpAndSettle();
    expect(find.text('Lakeside inn'), findsOneWidget); // approved = Active
    expect(find.text('Patan hotel'), findsOneWidget); // rejected
    expect(find.text('Rejected'), findsOneWidget); // grey badge
    await showInMiddle(tester, find.widgetWithText(FilterButton, 'Suspended'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilterButton, 'Suspended'));
    await tester.pumpAndSettle();
    expect(find.text('Boudha stay'), findsOneWidget);
    expect(find.text('Hotel Annapurna'), findsNothing);

    // Activate the suspended hotel
    await tester.tap(find.text('Boudha stay'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Activate hotel'));
    await tester.pumpAndSettle();
    expect(find.text('Boudha stay'), findsNothing);
    await waitForSnackBars();

    await showInMiddle(tester, find.widgetWithText(FilterButton, 'All'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilterButton, 'All'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'lalitpur');
    await tester.pumpAndSettle();
    expect(find.text('Patan hotel'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'dharan');
    await tester.pumpAndSettle();
    expect(find.text('No hotels found.'), findsOneWidget);

    // Reports: filter, then open the report
    await tester.tap(find.byIcon(Icons.bar_chart_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Bookings across the platform'), findsOneWidget);
    await showInMiddle(tester, find.widgetWithText(FilterButton, 'Cancelled'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilterButton, 'Cancelled'));
    await tester.pumpAndSettle();
    expect(find.text('Dawa Sherpa'), findsOneWidget);
    expect(find.text('Tashi Lama'), findsNothing);
    await tester.tap(find.text('Download report'));
    await tester.pumpAndSettle();
    expect(find.text('Booking report'), findsOneWidget);
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
    expect(find.text('Booking report'), findsNothing);
  });
}
