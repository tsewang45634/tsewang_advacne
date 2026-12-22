import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:gharmanager_advance/app.dart';
import 'package:gharmanager_advance/theme/theme_controller.dart';
import 'package:gharmanager_advance/widgets/floating_nav_bar.dart';

import 'test_helpers.dart';

// Final checks for the redesign:
// - System Default follows the phone's Light / Dark setting
// - the Appearance switch in Guest Profile works
// - every tab of every role opens
// - the floating bottom bar never hides the end of a page
// - the app still works when the phone asks for less motion

// Opens the app and logs in
Future<void> logIn(WidgetTester tester, String email) async {
  await tester.pumpWidget(const MyApp());
  await tester.pumpAndSettle();
  await tester.tap(find.text('Get Started'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Next'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Next'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Get Started'));
  await tester.pumpAndSettle();
  await tester.enterText(find.byType(TextFormField).at(0), email);
  await tester.enterText(find.byType(TextFormField).at(1), '123456');
  await tester.tap(find.text('Login').last);
  await tester.pumpAndSettle();
}

Brightness brightness(WidgetTester tester) {
  return Theme.of(tester.element(find.byType(FloatingNavBar))).brightness;
}

// Scrolls to the very end of the page and checks that the real
// content ends above the floating bar, so the last item can be
// seen and tapped. (The page keeps empty space at the bottom,
// AppSizes.navSpace, for this.)
Future<void> checkBottomNotHidden(WidgetTester tester) async {
  Finder list = find.byType(ListView).first;
  await tester.drag(list, const Offset(0, -5000));
  await tester.pumpAndSettle();

  ScrollableState scrollable = tester.state<ScrollableState>(
    find.descendant(of: list, matching: find.byType(Scrollable)).first,
  );
  RenderBox viewport = scrollable.context.findRenderObject() as RenderBox;

  // Where the scrolled content ends on the screen
  double contentEnd =
      viewport.localToGlobal(Offset.zero).dy +
      viewport.size.height -
      scrollable.position.extentAfter;

  // Minus the empty space at the bottom of the list
  ListView listView = tester.widget<ListView>(list);
  EdgeInsets padding = listView.padding! as EdgeInsets;
  double lastItemEnd = contentEnd - padding.bottom;

  double barTop = tester.getTopLeft(find.byType(FloatingNavBar)).dy;
  expect(lastItemEnd, lessThanOrEqualTo(barTop));
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    themeController.value = ThemeMode.system;
  });

  testWidgets('System Default follows the phone', (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

    await logIn(tester, 'guest@ghar.com');
    expect(brightness(tester), Brightness.dark);

    // The phone switches to light: the app follows
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.light;
    await tester.pumpAndSettle();
    expect(brightness(tester), Brightness.light);
  });

  testWidgets('Appearance switch in Guest Profile', (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    await logIn(tester, 'guest@ghar.com');

    await tester.tap(find.byIcon(Icons.person_rounded));
    await tester.pumpAndSettle();
    await showInMiddle(tester, find.text('Dark'));
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    expect(brightness(tester), Brightness.dark);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('theme_mode'), 'dark');

    await tester.tap(find.text('Light'));
    await tester.pumpAndSettle();
    expect(brightness(tester), Brightness.light);
    expect(prefs.getString('theme_mode'), 'light');
  });

  // Every tab of every role, in Light and Dark, with and without
  // reduced motion. On each tab the end of the page must not be
  // hidden by the floating bar.
  final Map<String, List<IconData>> roles = {
    'guest@ghar.com': [
      Icons.home_rounded,
      Icons.calendar_month_rounded,
      Icons.favorite_rounded,
      Icons.person_rounded,
    ],
    'owner@ghar.com': [
      Icons.dashboard_rounded,
      Icons.meeting_room_rounded,
      Icons.calendar_month_rounded,
      Icons.receipt_long_rounded,
    ],
    'admin@ghar.com': [
      Icons.dashboard_rounded,
      Icons.apartment_rounded,
      Icons.task_alt_rounded,
      Icons.bar_chart_rounded,
    ],
  };

  for (String email in roles.keys) {
    for (ThemeMode mode in [ThemeMode.light, ThemeMode.dark]) {
      for (bool lessMotion in [false, true]) {
        testWidgets('$email ${mode.name} lessMotion=$lessMotion', (
          tester,
        ) async {
          tester.view.physicalSize = const Size(1170, 2532);
          tester.view.devicePixelRatio = 3;
          if (lessMotion) {
            tester.platformDispatcher.accessibilityFeaturesTestValue =
                FakeAccessibilityFeatures(disableAnimations: true);
            addTearDown(
              tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
            );
          }
          themeController.value = mode;
          await logIn(tester, email);

          for (IconData icon in roles[email]!) {
            // Tap the tab in the bottom bar
            await tester.tap(
              find.descendant(
                of: find.byType(FloatingNavBar),
                matching: find.byIcon(icon),
              ),
            );
            await tester.pumpAndSettle();
            expect(tester.takeException(), isNull);
            await checkBottomNotHidden(tester);
          }
        });
      }
    }
  }
}
