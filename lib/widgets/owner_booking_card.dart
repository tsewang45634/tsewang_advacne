import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/models/owner_booking.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';
import 'package:gharmanager_advance/widgets/status_label.dart';
import 'package:gharmanager_advance/theme/app_motion.dart';

// One booking card for the hotel owner.
// If buttonText is given, a blue button is shown at the bottom
// (for example "Check in").
class OwnerBookingCard extends StatelessWidget {
  final OwnerBooking booking;
  final String? buttonText;
  final VoidCallback? onButtonPressed;

  const OwnerBookingCard({
    super.key,
    required this.booking,
    this.buttonText,
    this.onButtonPressed,
  });

  @override
  Widget build(BuildContext context) {
    // The card fades in and slides up a little when it appears
    return FadeSlideIn(child: cardBody(context));
  }

  Widget cardBody(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSizes.cardGap),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        border: Border.all(color: context.colors.border),
        boxShadow: AppSizes.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Guest icon
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: context.colors.lightBlue,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.person_outline_rounded,
                  color: context.colors.primary,
                ),
              ),
              const SizedBox(width: 12),

              // Guest name and booking info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      booking.guestName,
                      style: context.text.cardTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "${booking.id} · Apt ${booking.apartmentNo}",
                      style: context.text.caption,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      booking.dates,
                      style: context.text.caption,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              StatusLabel(status: booking.status),
            ],
          ),
          const SizedBox(height: 12),

          // Price and payment
          Row(
            children: [
              Expanded(
                child: Text("Rs ${booking.amount}", style: context.text.price),
              ),
              StatusLabel(status: booking.payment),
            ],
          ),

          // Optional button
          if (buttonText != null) ...[
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onButtonPressed,
                child: Text(buttonText!),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
