import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/app.dart';

import 'test_helpers.dart';

// Tests the hotel owner screens: log in, check in, rooms, bookings, staff.
void main() {
  testWidgets('hotel owner flow', (tester) async {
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

    // Log in as the hotel owner
    await tester.enterText(find.byType(TextFormField).at(0), 'owner@ghar.com');
    await tester.enterText(find.byType(TextFormField).at(1), '123456');
    await tester.tap(find.text('Login').last);
    await tester.pumpAndSettle();

    // Overview
    expect(find.text('Lakeside Apartments'), findsOneWidget);
    expect(find.text('To collect'), findsOneWidget);
    expect(find.text('Rs 7,000'), findsNWidgets(2)); // stat box and card
    expect(find.text('Check in'), findsNWidgets(2));

    // Check in the first guest
    await tester.tap(find.text('Check in').first);
    await tester.pumpAndSettle();
    expect(find.text('Check in'), findsOneWidget);
    await waitForSnackBars();

    // Staff page: add a new staff member
    await tester.scrollUntilVisible(find.text('Staff'), 200);
    await showInMiddle(tester, find.text('Staff'));
    await tester.tap(find.text('Staff'));
    await tester.pumpAndSettle();
    expect(find.text('Samir Gurung'), findsOneWidget);
    await tester.tap(find.text('Add staff'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    expect(find.text('This field is required'), findsNWidgets(3));
    await tester.enterText(find.byType(TextFormField).at(0), 'Pema Lama');
    await tester.enterText(find.byType(TextFormField).at(1), '9800000000');
    await tester.enterText(
      find.byType(TextFormField).at(2),
      'pema@apartment.com',
    );
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    expect(find.text('Pema Lama'), findsOneWidget);
    await waitForSnackBars();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('5 members'), findsOneWidget);

    // Rooms: add a new apartment
    await tester.tap(find.byIcon(Icons.meeting_room_rounded));
    await tester.pumpAndSettle();
    expect(find.text('5 apartments in Lakeside Apartments'), findsOneWidget);
    await tester.tap(find.text('Add apartment'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(0), 'A06');
    await tester.enterText(find.byType(TextFormField).at(1), 'Studio');
    await tester.enterText(find.byType(TextFormField).at(2), 'two');
    await tester.enterText(find.byType(TextFormField).at(3), '2');
    await tester.enterText(find.byType(TextFormField).at(4), '3,800');
    await tester.tap(find.text('Save apartment'));
    await tester.pumpAndSettle();
    expect(find.text('Enter a number'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField).at(2), '1');
    await tester.tap(find.text('Save apartment'));
    await tester.pumpAndSettle();
    expect(find.text('6 apartments in Lakeside Apartments'), findsOneWidget);
    await waitForSnackBars();

    // Rooms: edit an apartment (A04 from Maintenance to Available)
    await tester.tap(find.text('A04'));
    await tester.pumpAndSettle();
    expect(find.text('Edit apartment'), findsOneWidget);
    await tester.tap(find.text('Maintenance').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Available').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save apartment'));
    await tester.pumpAndSettle();
    expect(find.text('Maintenance'), findsNothing);
    await waitForSnackBars();

    // Calendar placeholder
    await tester.tap(find.byIcon(Icons.calendar_month_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Coming soon'), findsOneWidget);

    // Bookings: filter, search, check out
    await tester.tap(find.byIcon(Icons.receipt_long_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Guests, payments and check-ins'), findsOneWidget);
    await showInMiddle(tester, find.text('Checked-in').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Checked-in').first);
    await tester.pumpAndSettle();
    expect(find.text('Nima Tamang'), findsOneWidget);
    expect(find.text('Mishan Rai'), findsNothing);
    await showInMiddle(tester, find.text('All'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('All'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'mishan');
    await tester.pumpAndSettle();
    expect(find.text('Mishan Rai'), findsOneWidget);
    expect(find.text('Nima Tamang'), findsNothing);
    await tester.enterText(find.byType(TextField), 'nima');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Check out'));
    await tester.pumpAndSettle();
    expect(find.text('Check out'), findsNothing);
  });
}
