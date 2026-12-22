import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/models/booking.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:gharmanager_advance/widgets/hotel_card.dart';
import 'package:gharmanager_advance/widgets/page_title.dart';
import 'package:gharmanager_advance/widgets/booking_dialog.dart';
import 'package:gharmanager_advance/viewmodels/guest_view_model.dart';
import 'package:gharmanager_advance/widgets/filter_button.dart';

// Guest Bookings: list of bookings with filter buttons
class GuestBookingsPage extends StatelessWidget {
  final GuestViewModel viewModel;

  const GuestBookingsPage({super.key, required this.viewModel});

  // Open the booking pop-up
  void openBooking(BuildContext context, Booking booking) async {
    bool cancelled = await showBookingDialog(context, booking);
    if (cancelled) {
      viewModel.cancelBooking(booking);
    }
  }

  @override
  Widget build(BuildContext context) {
    // ListenableBuilder draws the screen again when the ViewModel changes
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) => buildPage(context),
    );
  }

  Widget buildPage(BuildContext context) {
    List<Booking> filtered = viewModel.filteredBookings;

    return PageWithHeader(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSizes.pagePadding,
          AppSizes.headerSpace,
          AppSizes.pagePadding,
          AppSizes.navSpace,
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
              children: [
                for (String filter in viewModel.bookingFilters)
                  filterChip(context, filter),
              ],
            ),
          ),

          const SizedBox(height: 20),

          if (filtered.isEmpty)
            Padding(
              padding: EdgeInsets.only(top: 40),
              child: Center(
                child: Text(
                  "No bookings here.",
                  style: TextStyle(color: context.colors.textSecondary),
                ),
              ),
            ),

          // Booking cards
          for (Booking booking in filtered)
            HotelCard(
              hotel: booking.hotel,
              status: booking.status,
              dates: viewModel.shortDates(booking),
              onTap: () => openBooking(context, booking),
            ),
        ],
      ),
    );
  }

  // One filter button. The selected one is blue.
  // Uses the shared FilterButton, so all filters look and move the same.
  Widget filterChip(BuildContext context, String filter) {
    return FilterButton(
      text: filter,
      selected: viewModel.selectedFilter == filter,
      onTap: () => viewModel.selectFilter(filter),
    );
  }
}
