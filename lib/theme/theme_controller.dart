import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Remembers which theme the user picked: Light, Dark or System.
//
// It is a ValueNotifier (built into Flutter), like a very small ViewModel.
// MaterialApp listens to it, so the whole app changes at once.
// The choice is saved on the phone with shared_preferences, so it is
// still there after the app is closed.
class ThemeController extends ValueNotifier<ThemeMode> {
  ThemeController() : super(ThemeMode.system);

  static const String _key = "theme_mode";

  // Read the saved choice when the app starts
  Future<void> load() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? saved = prefs.getString(_key);
      if (saved == "light") value = ThemeMode.light;
      if (saved == "dark") value = ThemeMode.dark;
      if (saved == "system") value = ThemeMode.system;
    } catch (error) {
      // No storage (for example in tests): keep System Default
    }
  }

  // Change the theme and save the choice
  Future<void> setMode(ThemeMode mode) async {
    value = mode;
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString(_key, mode.name); // "light", "dark" or "system"
    } catch (error) {
      // No storage (for example in tests): the choice works until restart
    }
  }
}

// One controller for the whole app
final ThemeController themeController = ThemeController();
