import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/models/booking.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';
import 'package:gharmanager_advance/widgets/hotel_image.dart';
import 'package:gharmanager_advance/widgets/status_label.dart';

// Shows the details of one booking in a pop-up.
// If the booking can still be cancelled, it shows a Cancel button.
// It returns true if the user cancelled the booking.
Future<bool> showBookingDialog(BuildContext context, Booking booking) async {
  bool canCancel = booking.status == "Confirmed" || booking.status == "Pending";

  bool? result = await showDialog<bool>(
    context: context,
    builder: (context) {
      return Dialog(
        backgroundColor: AppColors.card,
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
                      style: AppTextStyles.section,
                    ),
                  ),
                  StatusLabel(status: booking.status),
                ],
              ),
              const SizedBox(height: 6),

              // City and price
              Row(
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    size: 14,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      booking.hotel.city,
                      style: AppTextStyles.caption,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text("Rs ${booking.hotel.price}", style: AppTextStyles.price),
                  const Text(" /night", style: AppTextStyles.caption),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                "Floor ${booking.hotel.floor} · up to ${booking.hotel.maxGuests} guests",
                style: AppTextStyles.caption,
              ),
              const SizedBox(height: 16),

              // Check in and check out boxes
              Row(
                children: [
                  Expanded(child: dateBox("Check in", booking.checkIn)),
                  const SizedBox(width: 10),
                  Expanded(child: dateBox("Check out", booking.checkOut)),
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
                      foregroundColor: AppColors.heart,
                      side: const BorderSide(color: AppColors.heart),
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

  if (result == true) {
    booking.status = "Cancelled";
    return true;
  }
  return false;
}

// A light blue box with a label and a date
Widget dateBox(String label, String date) {
  return Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: AppColors.lightBlue,
      borderRadius: BorderRadius.circular(AppSizes.buttonRadius),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.caption),
        const SizedBox(height: 4),
        Text(
          date,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    ),
  );
}
