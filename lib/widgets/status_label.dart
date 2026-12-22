import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';


// The small coloured label: Completed, Confirmed, Pending or Cancelled
class StatusLabel extends StatelessWidget {
  final String status;

  const StatusLabel({super.key, required this.status});

  // Pick a colour for each status
  Color getColor() {
    if (status == "Completed") {
      return AppColors.completed;
    } else if (status == "Confirmed") {
      return AppColors.confirmed;
    } else if (status == "Pending") {
      return AppColors.pending;
    } else {
      return AppColors.cancelled;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: getColor(),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: const TextStyle(fontSize: 12, color: Colors.white),
      ),
    );
  }
}
