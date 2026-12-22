import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/models/hotel.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';
import 'package:gharmanager_advance/widgets/hotel_image.dart';
import 'package:gharmanager_advance/widgets/status_label.dart';

// One hotel card. It has two looks:
// - compact (default): small image on the left, text on the right
// - large: big image on top with a heart, text below
class HotelCard extends StatelessWidget {
  final Hotel hotel;
  final String? status; // shows a status badge if given
  final String? dates; // shows a dates line if given, like "20 Dec – 30 Dec"
  final bool large; // true = big image card
  final bool showHeart; // true = show a heart on the image
  final double imageHeight; // height of the big image (large card only)
  final VoidCallback? onTap;

  const HotelCard({
    super.key,
    required this.hotel,
    this.status,
    this.dates,
    this.large = false,
    this.showHeart = false,
    this.imageHeight = 160,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSizes.cardGap),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        border: Border.all(color: AppColors.border),
        boxShadow: AppSizes.cardShadow,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppSizes.cardRadius),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: large ? largeLayout() : compactLayout(),
          ),
        ),
      ),
    );
  }

  // Small image on the left, text on the right
  Widget compactLayout() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const HotelImage(width: 72, height: 72, radius: 14, iconSize: 30),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      hotel.name,
                      style: AppTextStyles.cardTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (status != null) ...[
                    const SizedBox(width: 8),
                    StatusLabel(status: status!),
                  ],
                ],
              ),
              const SizedBox(height: 4),
              iconLine(Icons.location_on_outlined, hotel.city),
              if (dates != null) ...[
                const SizedBox(height: 2),
                iconLine(Icons.calendar_today_outlined, dates!),
              ],
              const SizedBox(height: 6),
              priceLine(),
            ],
          ),
        ),
      ],
    );
  }

  // Big image on top, text below
  Widget largeLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            HotelImage(height: imageHeight, iconSize: 56),
            if (showHeart)
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: const BoxDecoration(
                    color: AppColors.card,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.favorite_rounded,
                    color: AppColors.heart,
                    size: 20,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: Text(
                hotel.name,
                style: AppTextStyles.cardTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (status != null) StatusLabel(status: status!),
          ],
        ),
        const SizedBox(height: 4),
        iconLine(Icons.location_on_outlined, hotel.city),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(child: priceLine()),
            Text(
              "Up to ${hotel.maxGuests} guests",
              style: AppTextStyles.caption,
            ),
          ],
        ),
      ],
    );
  }

  // A small grey icon with text, like a location pin + "Pokhara"
  Widget iconLine(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 14, color: AppColors.textSecondary),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            text,
            style: AppTextStyles.caption,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  // "Rs 3,500 /night" as one line of text with two styles.
  // If there is not enough space it ends with "...".
  Widget priceLine() {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: "Rs ${hotel.price}", style: AppTextStyles.price),
          const TextSpan(text: " /night", style: AppTextStyles.caption),
        ],
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}
