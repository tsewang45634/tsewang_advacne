import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:gharmanager_advance/app.dart';
import 'package:gharmanager_advance/theme/theme_controller.dart';

// Tests Light / Dark / System and that the choice is saved.
void main() {
  testWidgets('theme switch', (tester) async {
    SharedPreferences.setMockInitialValues({});
    themeController.value = ThemeMode.system;
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;

    // The brightness of the screen right now
    Brightness brightness() {
      return Theme.of(tester.element(find.text('Ghar Manager').first))
          .brightness;
    }

    // Log in as the owner
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(0), 'owner@ghar.com');
    await tester.enterText(find.byType(TextFormField).at(1), '123456');
    await tester.tap(find.text('Login').last);
    await tester.pumpAndSettle();
    expect(brightness(), Brightness.light); // the test phone is light

    // Sun button -> sheet -> Dark
    await tester.tap(find.byIcon(Icons.light_mode_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Appearance'), findsOneWidget);
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    expect(brightness(), Brightness.dark);

    // The choice is saved
    SharedPreferences prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('theme_mode'), 'dark');

    // A new controller reads the saved choice
    ThemeController fresh = ThemeController();
    await fresh.load();
    expect(fresh.value, ThemeMode.dark);

    // Back to System -> light again
    await tester.tap(find.text('System'));
    await tester.pumpAndSettle();
    expect(brightness(), Brightness.light);
    expect(prefs.getString('theme_mode'), 'system');
  });
}
