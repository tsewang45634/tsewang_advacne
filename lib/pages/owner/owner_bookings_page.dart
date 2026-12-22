import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/models/owner_booking.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:gharmanager_advance/widgets/owner_booking_card.dart';
import 'package:gharmanager_advance/widgets/page_title.dart';
import 'package:gharmanager_advance/viewmodels/owner_view_model.dart';

// Hotel owner Bookings: search, filter and check guests in
class OwnerBookingsPage extends StatefulWidget {
  final OwnerViewModel viewModel;

  const OwnerBookingsPage({super.key, required this.viewModel});

  @override
  State<OwnerBookingsPage> createState() => _OwnerBookingsPageState();
}

class _OwnerBookingsPageState extends State<OwnerBookingsPage> {
  // The search box starts with the text the ViewModel remembers
  late final searchController = TextEditingController(
    text: widget.viewModel.searchText,
  );

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // Ask the ViewModel to move the booking on, then show a message
  void nextStatus(OwnerBooking booking) {
    widget.viewModel.nextStatus(booking);
    String message = "${booking.guestName}: ${booking.status}";
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    // ListenableBuilder draws the screen again when the ViewModel changes
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, child) => buildPage(),
    );
  }

  Widget buildPage() {
    OwnerViewModel viewModel = widget.viewModel;
    List<OwnerBooking> filtered = viewModel.filteredBookings;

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
                onChanged: viewModel.search,
              ),
              const SizedBox(height: 16),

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
                      "No bookings found.",
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ),
                ),

              for (OwnerBooking booking in filtered)
                OwnerBookingCard(
                  booking: booking,
                  buttonText: viewModel.buttonFor(booking),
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
    bool selected = widget.viewModel.selectedFilter == filter;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: () => widget.viewModel.selectFilter(filter),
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
