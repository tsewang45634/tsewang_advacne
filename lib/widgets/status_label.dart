import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';

// The small coloured badge: Confirmed, Pending, Completed, Cancelled,
// Active or Suspended. Soft background with strong text.
class StatusLabel extends StatelessWidget {
  final String status;

  const StatusLabel({super.key, required this.status});

  // Background colour for each status
  Color getBackground() {
    if (status == "Confirmed") {
      return AppColors.confirmedBg;
    } else if (status == "Pending") {
      return AppColors.pendingBg;
    } else if (status == "Completed") {
      return AppColors.completedBg;
    } else if (status == "Active") {
      return AppColors.activeBg;
    } else if (status == "Suspended") {
      return AppColors.suspendedBg;
    } else {
      return AppColors.cancelledBg;
    }
  }

  // Text colour for each status
  Color getTextColor() {
    if (status == "Confirmed") {
      return AppColors.confirmedText;
    } else if (status == "Pending") {
      return AppColors.pendingText;
    } else if (status == "Completed") {
      return AppColors.completedText;
    } else if (status == "Active") {
      return AppColors.activeText;
    } else if (status == "Suspended") {
      return AppColors.suspendedText;
    } else {
      return AppColors.cancelledText;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: getBackground(),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: getTextColor(),
        ),
      ),
    );
  }
}
