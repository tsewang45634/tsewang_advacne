import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/models/booking.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:gharmanager_advance/widgets/hotel_card.dart';
import 'package:gharmanager_advance/widgets/page_title.dart';
import 'package:gharmanager_advance/widgets/booking_dialog.dart';

// Guest Bookings: list of bookings with filter buttons
class GuestBookingsPage extends StatefulWidget {
  const GuestBookingsPage({super.key});

  @override
  State<GuestBookingsPage> createState() => _GuestBookingsPageState();
}

class _GuestBookingsPageState extends State<GuestBookingsPage> {
  List<String> filters = ["All", "Upcoming", "Completed", "Pending"];
  String selectedFilter = "All";

  // Return only the bookings that match the selected filter
  List<Booking> getFilteredBookings() {
    List<Booking> result = [];
    for (Booking booking in bookings) {
      if (selectedFilter == "All") {
        result.add(booking);
      } else if (selectedFilter == "Upcoming" &&
          booking.status == "Confirmed") {
        result.add(booking);
      } else if (booking.status == selectedFilter) {
        result.add(booking);
      }
    }
    return result;
  }

  // Short dates for the card, like "Fri 20 Dec – Fri 30 Dec".
  // It keeps only the part before the comma ("Fri 20 Dec, 2pm" -> "Fri 20 Dec").
  String shortDates(Booking booking) {
    String start = booking.checkIn.split(",").first;
    String end = booking.checkOut.split(",").first;
    return "$start – $end";
  }

  // Open the booking pop-up
  void openBooking(Booking booking) async {
    bool cancelled = await showBookingDialog(context, booking);
    if (cancelled) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    List<Booking> filtered = getFilteredBookings();

    return Column(
      children: [
        const AppHeader(),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSizes.pagePadding,
              8,
              AppSizes.pagePadding,
              AppSizes.pagePadding,
            ),
            children: [
              const PageTitle(
                title: "My Bookings",
                subtitle: "Track, change or cancel stays",
              ),

              // Filter buttons in one row that scrolls sideways
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [for (String filter in filters) filterChip(filter)],
                ),
              ),

              const SizedBox(height: 20),

              if (filtered.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(top: 40),
                  child: Center(
                    child: Text(
                      "No bookings here.",
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ),
                ),

              // Booking cards
              for (Booking booking in filtered)
                HotelCard(
                  hotel: booking.hotel,
                  status: booking.status,
                  dates: shortDates(booking),
                  onTap: () => openBooking(booking),
                ),
            ],
          ),
        ),
      ],
    );
  }

  // One filter button. The selected one is blue.
  Widget filterChip(String filter) {
    bool selected = selectedFilter == filter;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedFilter = filter;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          decoration: BoxDecoration(
            color: selected ? AppColors.primary : AppColors.card,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.border,
            ),
          ),
          child: Text(
            filter,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: selected ? Colors.white : AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}
