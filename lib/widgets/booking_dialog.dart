import 'package:gharmanager_advance/models/booking.dart';
import 'package:material_ui/material_ui.dart';


// Shows the details of one booking in a pop-up.
// If the booking can still be cancelled, it shows a Cancel button.
// It returns true if the user cancelled the booking.
Future<bool> showBookingDialog(BuildContext context, Booking booking) async {
  bool canCancel =
      booking.status == "Confirmed" || booking.status == "Pending";

  bool? result = await showDialog<bool>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text(booking.hotel.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("City: ${booking.hotel.city}"),
            Text(booking.hotel.details),
            const Divider(),
            Text("Check in: ${booking.checkIn}"),
            Text("Check out: ${booking.checkOut}"),
            Text("Status: ${booking.status}"),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, false);
            },
            child: const Text("Close"),
          ),
          if (canCancel)
            TextButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text(
                "Cancel stay",
                style: TextStyle(color: Colors.red),
              ),
            ),
        ],
      );
    },
  );

  if (result == true) {
    booking.status = "Cancelled";
    return true;
  }
  return false;
}
