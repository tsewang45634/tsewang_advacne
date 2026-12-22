import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/widgets/glass_card.dart';
import 'package:gharmanager_advance/models/booking.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';
import 'package:gharmanager_advance/widgets/hotel_image.dart';
import 'package:gharmanager_advance/widgets/status_label.dart';

// Shows the details of one booking in a pop-up.
// If the booking can still be cancelled, it shows a Cancel button.
// It returns true if the user pressed "Cancel stay".
Future<bool> showBookingDialog(BuildContext context, Booking booking) async {
  bool canCancel = booking.status == "Confirmed" || booking.status == "Pending";

  bool? result = await showGlassDialog<bool>(
    context: context,
    builder: (context) {
      return Dialog(
        backgroundColor: context.colors.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        // Scrolls if the screen is small or the text is big
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Picture
              const HotelImage(height: 120, iconSize: 48),
              const SizedBox(height: 16),

              // Name and status
              Row(
                children: [
                  Expanded(
                    child: Text(
                      booking.hotel.name,
                      style: context.text.section,
                    ),
                  ),
                  StatusLabel(status: booking.status),
                ],
              ),
              const SizedBox(height: 6),

              // City and price
              Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 14,
                    color: context.colors.textSecondary,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      booking.hotel.city,
                      style: context.text.caption,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text("Rs ${booking.hotel.price}", style: context.text.price),
                  Text(" /night", style: context.text.caption),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                "Floor ${booking.hotel.floor} · up to ${booking.hotel.maxGuests} guests",
                style: context.text.caption,
              ),
              const SizedBox(height: 16),

              // Check in and check out boxes
              Row(
                children: [
                  Expanded(
                    child: dateBox(context, "Check in", booking.checkIn),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: dateBox(context, "Check out", booking.checkOut),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Buttons
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context, false);
                  },
                  child: const Text("Close"),
                ),
              ),
              if (canCancel) ...[
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context, true);
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: context.colors.heart,
                      side: BorderSide(color: context.colors.heart),
                    ),
                    child: const Text("Cancel stay"),
                  ),
                ),
              ],
            ],
          ),
        ),
      );
    },
  );

  // The ViewModel changes the status, not this dialog
  return result == true;
}

// A light blue box with a label and a date
Widget dateBox(BuildContext context, String label, String date) {
  return Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: context.colors.lightBlue,
      borderRadius: BorderRadius.circular(AppSizes.buttonRadius),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: context.text.caption),
        const SizedBox(height: 4),
        Text(
          date,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: context.colors.textPrimary,
          ),
        ),
      ],
    ),
  );
}
