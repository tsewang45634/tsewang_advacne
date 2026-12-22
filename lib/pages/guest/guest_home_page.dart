import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/models/booking.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:gharmanager_advance/widgets/booking_dialog.dart';
import 'package:gharmanager_advance/widgets/hotel_card.dart';
import 'package:gharmanager_advance/widgets/page_title.dart';
import 'package:material_ui/material_ui.dart';

// Guest Home: "Your trips"
class GuestHomePage extends StatefulWidget {
  final VoidCallback onOpenBookings;

  const GuestHomePage({super.key, required this.onOpenBookings});

  @override
  State<GuestHomePage> createState() => _GuestHomePageState();
}

class _GuestHomePageState extends State<GuestHomePage> {
  // Find the next confirmed stay. Returns null if there is none.
  Booking? getNextStay() {
    for (Booking booking in bookings) {
      if (booking.status == "Confirmed") {
        return booking;
      }
    }
    return null;
  }

  // Count bookings that are still coming (Confirmed or Pending)
  int countUpcoming() {
    int count = 0;
    for (Booking booking in bookings) {
      if (booking.status == "Confirmed" || booking.status == "Pending") {
        count++;
      }
    }
    return count;
  }

  // Count bookings that are finished
  int countCompleted() {
    int count = 0;
    for (Booking booking in bookings) {
      if (booking.status == "Completed") {
        count++;
      }
    }
    return count;
  }

  // Ask the guest, then cancel the stay
  void cancelStay(Booking booking) async {
    bool cancelled = await showBookingDialog(context, booking);
    if (cancelled) {
      setState(() {});
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Your stay was cancelled")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    Booking? nextStay = getNextStay();
    String firstName = currentUser?.name.split(" ").first ?? "";

    return Column(
      children: [
        const AppHeader(),
        const Divider(height: 1),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              PageTitle(
                title: "Your trips",
                subtitle: "$firstName, here is what is next",
              ),

              // Next stay card
              if (nextStay != null)
                nextStayCard(nextStay)
              else
                const Text("You have no upcoming stay."),

              const SizedBox(height: 16),

              // Upcoming and completed boxes
              Row(
                children: [
                  Expanded(
                    child: countBox(
                      "Upcoming",
                      countUpcoming(),
                      nextStay == null ? "No stay yet" : "Next: ${nextStay.checkIn}",
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: countBox(
                      "Completed",
                      countCompleted(),
                      "Thanks for staying",
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Saved hotels (show only the first one)
              const Text(
                "Saved Hotels",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              if (savedHotels.isNotEmpty)
                HotelCard(hotel: savedHotels.first)
              else
                const Text("No saved hotels yet."),

              const SizedBox(height: 12),

              // Notifications
              const Text(
                "Notifications",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              notificationCard(),
            ],
          ),
        ),
      ],
    );
  }

  // The big dark blue card
  Widget nextStayCard(Booking booking) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.darkBlue,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Next stay", style: TextStyle(color: Colors.white70)),
          Text(
            booking.hotel.name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            booking.hotel.city,
            style: const TextStyle(color: Colors.white),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: dateText("Check in", booking.checkIn)),
              Expanded(child: dateText("Check out", booking.checkOut)),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: blueButton("Booking details", widget.onOpenBookings),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: blueButton("Cancel stay", () => cancelStay(booking)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget dateText(String label, String date) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white70)),
        Text(
          date,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget blueButton(String text, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.buttonBlue,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
      child: Text(text),
    );
  }

  // Light blue box with a number
  Widget countBox(String title, int number, String note) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.lightBlue,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(
            "$number",
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(note, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget notificationCard() {
    return Card(
      color: AppColors.cardColor,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: AppColors.cardBorder),
      ),
      child: ListTile(
        title: const Text(
          "Review your last stay",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: const Text("Boudha stay, 3 days ago"),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFFCFC3C3),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text("new"),
        ),
      ),
    );
  }
}
