import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/models/booking.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:gharmanager_advance/widgets/booking_dialog.dart';
import 'package:gharmanager_advance/widgets/hotel_card.dart';
import 'package:gharmanager_advance/widgets/page_title.dart';
import 'package:material_ui/material_ui.dart';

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
      } else if (selectedFilter == "Upcoming" && booking.status == "Confirmed") {
        result.add(booking);
      } else if (booking.status == selectedFilter) {
        result.add(booking);
      }
    }
    return result;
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
        const Divider(height: 1),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const PageTitle(
                title: "My Bookings",
                subtitle: "Track, change or cancel stays",
              ),

              // Filter buttons
              Wrap(
                spacing: 8,
                children: [
                  for (String filter in filters)
                    ChoiceChip(
                      label: Text(filter),
                      selected: selectedFilter == filter,
                      showCheckmark: false,
                      selectedColor: AppColors.navy,
                      backgroundColor: Colors.white,
                      labelStyle: TextStyle(
                        color: selectedFilter == filter
                            ? Colors.white
                            : Colors.black,
                      ),
                      shape: const StadiumBorder(),
                      onSelected: (value) {
                        setState(() {
                          selectedFilter = filter;
                        });
                      },
                    ),
                ],
              ),

              const SizedBox(height: 16),

              if (filtered.isEmpty) const Text("No bookings here."),

              // Booking cards
              for (Booking booking in filtered)
                HotelCard(
                  hotel: booking.hotel,
                  status: booking.status,
                  onTap: () => openBooking(booking),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
