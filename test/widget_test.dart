import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/app.dart';

import 'test_helpers.dart';

void main() {
  testWidgets('guest flow', (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(0), 'guest@ghar.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'wrong');
    await tester.tap(find.text('Login').last);
    await tester.pumpAndSettle();
    expect(find.text('Wrong email or password'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField).at(1), '123456');
    await tester.tap(find.text('Login').last);
    await tester.pumpAndSettle();
    expect(find.text('Your trips'), findsOneWidget);
    expect(find.text('Hotel Annapurna'), findsOneWidget);
    await tester.tap(find.text('Cancel stay').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel stay').last);
    await tester.pumpAndSettle();
    expect(find.text('You have no upcoming stay.'), findsOneWidget);
    for (int i = 0; i < 3; i++) {
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();
    }
    await tester.tap(find.byIcon(Icons.calendar_month_rounded));
    await tester.pumpAndSettle();
    expect(find.text('My Bookings'), findsOneWidget);
    await tester.tap(find.text('Completed').first);
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.favorite_rounded).last);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'boud');
    await tester.pumpAndSettle();
    expect(find.text('Boudha stay'), findsOneWidget);
    expect(find.text('Lakeside inn'), findsNothing);
    await tester.tap(find.byIcon(Icons.person_rounded));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(0), 'Tsewang B');
    await showInMiddle(tester, find.text('Save Changes'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save Changes'));
    await tester.pumpAndSettle();
    expect(find.text('Guest · Tsewang B'), findsOneWidget);
    // See all on Home opens Saved
    await tester.tap(find.byIcon(Icons.home_rounded).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();
    expect(find.text('Saved hotels'), findsOneWidget);
  });
}
