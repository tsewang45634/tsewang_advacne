import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:material_ui/material_ui.dart';


// Placeholder for Hotel Owner and Admin.
// Their real screens come in the next steps.
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const AppHeader(),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text("${currentUser?.role} dashboard (coming soon)"),
            ),
          ],
        ),
      ),
    );
  }
}
