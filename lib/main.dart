import 'package:gharmanager_advance/app.dart';
import 'package:gharmanager_advance/theme/theme_controller.dart';
import 'package:material_ui/material_ui.dart';

void main() async {
  // Needed before reading saved settings
  WidgetsFlutterBinding.ensureInitialized();

  // Read the saved theme (Light, Dark or System) before the app starts
  await themeController.load();

  runApp(MyApp());
}
