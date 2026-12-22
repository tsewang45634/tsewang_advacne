import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/widgets/glass_card.dart';
import 'package:gharmanager_advance/models/hotel.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';
import 'package:gharmanager_advance/widgets/hotel_image.dart';
import 'package:gharmanager_advance/widgets/status_label.dart';
import 'package:gharmanager_advance/theme/app_motion.dart';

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
    // The card fades in, and shrinks a little when pressed
    return FadeSlideIn(child: PressScale(child: cardBody(context)));
  }

  Widget cardBody(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSizes.cardGap),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        border: Border.all(color: context.colors.border),
        boxShadow: AppSizes.cardShadow,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppSizes.cardRadius),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: large ? largeLayout(context) : compactLayout(context),
          ),
        ),
      ),
    );
  }

  // Small image on the left, text on the right
  Widget compactLayout(BuildContext context) {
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
                      style: context.text.cardTitle,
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
              iconLine(context, Icons.location_on_outlined, hotel.city),
              if (dates != null) ...[
                const SizedBox(height: 2),
                iconLine(context, Icons.calendar_today_outlined, dates!),
              ],
              const SizedBox(height: 6),
              priceLine(context),
            ],
          ),
        ),
      ],
    );
  }

  // Big image on top, text below
  Widget largeLayout(BuildContext context) {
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
                // Small round glass chip (no blur: lists stay fast)
                child: // The heart grows in softly when the card appears
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.6, end: 1),
                  duration: AppMotion.reduced(context)
                      ? Duration.zero
                      : AppMotion.card,
                  curve: AppMotion.curve,
                  builder: (context, value, child) {
                    return Transform.scale(scale: value, child: child);
                  },
                  child: GlassCard(
                    circle: true,
                    padding: const EdgeInsets.all(8),
                    child: Icon(
                      Icons.favorite_rounded,
                      color: context.colors.heart,
                      size: 20,
                    ),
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
                style: context.text.cardTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (status != null) StatusLabel(status: status!),
          ],
        ),
        const SizedBox(height: 4),
        iconLine(context, Icons.location_on_outlined, hotel.city),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(child: priceLine(context)),
            Text(
              "Up to ${hotel.maxGuests} guests",
              style: context.text.caption,
            ),
          ],
        ),
      ],
    );
  }

  // A small grey icon with text, like a location pin + "Pokhara"
  Widget iconLine(BuildContext context, IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 14, color: context.colors.textSecondary),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            text,
            style: context.text.caption,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  // "Rs 3,500 /night" as one line of text with two styles.
  // If there is not enough space it ends with "...".
  Widget priceLine(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: "Rs ${hotel.price}", style: context.text.price),
          TextSpan(text: " /night", style: context.text.caption),
        ],
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}
