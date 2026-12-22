import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/models/admin_hotel.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';
import 'package:gharmanager_advance/widgets/status_label.dart';

// One hotel card for the admin: icon, name, a grey line and a badge.
// "child" is an optional part at the bottom, for example Approve/Reject buttons.
class AdminHotelCard extends StatelessWidget {
  final AdminHotel hotel;
  final String subtitle;
  final String status; // the text in the badge
  final VoidCallback? onTap;
  final Widget? child;

  const AdminHotelCard({
    super.key,
    required this.hotel,
    required this.subtitle,
    required this.status,
    this.onTap,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSizes.cardGap),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(AppSizes.cardRadius),
          border: Border.all(color: AppColors.border),
          boxShadow: AppSizes.cardShadow,
        ),
        child: Column(
          children: [
            Row(
              children: [
                // Hotel icon
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.lightBlue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.apartment_rounded,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 12),

                // Name and grey line
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        hotel.name,
                        style: AppTextStyles.cardTitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: AppTextStyles.caption,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                StatusLabel(status: status),
              ],
            ),

            // Optional bottom part
            if (child != null) ...[const SizedBox(height: 12), child!],
          ],
        ),
      ),
    );
  }
}
