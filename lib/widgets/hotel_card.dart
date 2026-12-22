import 'package:gharmanager_advance/models/hotel.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/widgets/status_label.dart';
import 'package:material_ui/material_ui.dart';


// One card with a hotel icon, name and details.
// It can also show a status label on the right.
class HotelCard extends StatelessWidget {
  final Hotel hotel;
  final String? status;
  final VoidCallback? onTap;

  const HotelCard({
    super.key,
    required this.hotel,
    this.status,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.cardColor,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: AppColors.cardBorder),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.iconBox,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.apartment, color: AppColors.darkBlue),
        ),
        title: Text(
          hotel.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(hotel.details, style: const TextStyle(fontSize: 12)),
        trailing: status == null ? null : StatusLabel(status: status!),
      ),
    );
  }
}
