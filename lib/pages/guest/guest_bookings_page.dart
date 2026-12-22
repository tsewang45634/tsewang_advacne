import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/models/booking.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:gharmanager_advance/widgets/hotel_card.dart';
import 'package:gharmanager_advance/widgets/page_title.dart';
import 'package:gharmanager_advance/widgets/booking_dialog.dart';
import 'package:gharmanager_advance/viewmodels/guest_view_model.dart';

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
                  children: [
                    for (String filter in viewModel.bookingFilters)
                      filterChip(filter),
                  ],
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
                  dates: viewModel.shortDates(booking),
                  onTap: () => openBooking(context, booking),
                ),
            ],
          ),
        ),
      ],
    );
  }

  // One filter button. The selected one is blue.
  Widget filterChip(String filter) {
    bool selected = viewModel.selectedFilter == filter;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: () => viewModel.selectFilter(filter),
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
