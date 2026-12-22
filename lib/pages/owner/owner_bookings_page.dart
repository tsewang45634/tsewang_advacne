import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/models/owner_booking.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:gharmanager_advance/widgets/owner_booking_card.dart';
import 'package:gharmanager_advance/widgets/page_title.dart';

// Hotel owner Bookings: search, filter and check guests in
class OwnerBookingsPage extends StatefulWidget {
  const OwnerBookingsPage({super.key});

  @override
  State<OwnerBookingsPage> createState() => _OwnerBookingsPageState();
}

class _OwnerBookingsPageState extends State<OwnerBookingsPage> {
  final searchController = TextEditingController();

  List<String> filters = ["All", "Confirmed", "Checked-in", "Checked-out"];
  String selectedFilter = "All";
  String searchText = "";

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // Bookings that match the filter AND the search text
  List<OwnerBooking> getFilteredBookings() {
    List<OwnerBooking> result = [];
    String search = searchText.toLowerCase();

    for (OwnerBooking booking in ownerBookings) {
      bool filterOk =
          selectedFilter == "All" || booking.status == selectedFilter;

      bool searchOk =
          booking.guestName.toLowerCase().contains(search) ||
          booking.id.toLowerCase().contains(search) ||
          booking.apartmentNo.toLowerCase().contains(search);

      if (filterOk && searchOk) {
        result.add(booking);
      }
    }
    return result;
  }

  // Button text for a booking: Confirmed -> "Check in",
  // Checked-in -> "Check out", Checked-out -> no button
  String? buttonFor(OwnerBooking booking) {
    if (booking.status == "Confirmed") return "Check in";
    if (booking.status == "Checked-in") return "Check out";
    return null;
  }

  // Move the booking to the next status
  void nextStatus(OwnerBooking booking) {
    String message;
    setState(() {
      if (booking.status == "Confirmed") {
        booking.status = "Checked-in";
      } else if (booking.status == "Checked-in") {
        booking.status = "Checked-out";
      }
    });
    message = "${booking.guestName}: ${booking.status}";
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    List<OwnerBooking> filtered = getFilteredBookings();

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
                title: "Bookings",
                subtitle: "Guests, payments and check-ins",
              ),

              // Search box
              TextField(
                controller: searchController,
                decoration: const InputDecoration(
                  hintText: "Search guest, booking or apartment",
                  prefixIcon: Icon(Icons.search_rounded),
                ),
                onChanged: (value) {
                  setState(() {
                    searchText = value;
                  });
                },
              ),
              const SizedBox(height: 16),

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
                      "No bookings found.",
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ),
                ),

              for (OwnerBooking booking in filtered)
                OwnerBookingCard(
                  booking: booking,
                  buttonText: buttonFor(booking),
                  onButtonPressed: () => nextStatus(booking),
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
