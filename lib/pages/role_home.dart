import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/models/user.dart';
import 'package:gharmanager_advance/pages/dashboard_page.dart';
import 'package:gharmanager_advance/pages/guest/guest_shell.dart';
import 'package:material_ui/material_ui.dart';

// After login or signup, open the right home screen for the user's role.
void openHomeForRole(BuildContext context, User user) {
  currentUser = user;

  Widget home;
  if (user.role == "Guest") {
    home = const GuestShell();
  } else {
    // Hotel Owner and Admin screens come in the next steps
    home = const DashboardPage();
  }

  // Open the home screen and remove Login/Signup from the back history,
  // so the back button does not go back to Login.
  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(builder: (context) => home),
    (route) => false,
  );
}
