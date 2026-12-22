import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';


// The top bar on every screen: logo, app name, user, and bell icon
class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    String role = currentUser?.role ?? "";
    String name = currentUser?.name ?? "";

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
      child: Row(
        children: [
          // Logo
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.logoBlue,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.home_outlined, color: Colors.white),
          ),

          const SizedBox(width: 10),

          // App name and user
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Ghar Manager",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  "$role, $name",
                  style: const TextStyle(fontSize: 13),
                ),
              ],
            ),
          ),

          // Bell icon
          const CircleAvatar(
            backgroundColor: AppColors.lightBlue,
            child: Icon(Icons.notifications_none, color: Colors.black),
          ),
        ],
      ),
    );
  }
}
