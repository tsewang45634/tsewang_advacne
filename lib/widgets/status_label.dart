import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';

// The small coloured badge for every status in the app
// (bookings, rooms, payments, hotels). Soft background with strong text.
class StatusLabel extends StatelessWidget {
  final String status;

  const StatusLabel({super.key, required this.status});

  // Background colour for each status
  Color getBackground() {
    // Green
    if (status == "Confirmed" ||
        status == "Active" ||
        status == "Available" ||
        status == "Paid" ||
        status == "Ready") {
      return AppColors.confirmedBg;
    }
    // Amber
    if (status == "Pending" ||
        status == "Maintenance" ||
        status == "Partly paid" ||
        status == "Missing") {
      return AppColors.pendingBg;
    }
    // Blue
    if (status == "Completed" ||
        status == "Checked-in" ||
        status == "Occupied") {
      return AppColors.completedBg;
    }
    // Red
    if (status == "Suspended" || status == "Unpaid" || status == "Damaged") {
      return AppColors.suspendedBg;
    }
    // Grey: Cancelled, Checked-out and anything else
    return AppColors.cancelledBg;
  }

  // Text colour for each status
  Color getTextColor() {
    if (status == "Confirmed" ||
        status == "Active" ||
        status == "Available" ||
        status == "Paid" ||
        status == "Ready") {
      return AppColors.confirmedText;
    }
    if (status == "Pending" ||
        status == "Maintenance" ||
        status == "Partly paid" ||
        status == "Missing") {
      return AppColors.pendingText;
    }
    if (status == "Completed" ||
        status == "Checked-in" ||
        status == "Occupied") {
      return AppColors.completedText;
    }
    if (status == "Suspended" || status == "Unpaid" || status == "Damaged") {
      return AppColors.suspendedText;
    }
    return AppColors.cancelledText;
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
