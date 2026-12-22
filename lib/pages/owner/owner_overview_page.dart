import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/models/owner_booking.dart';
import 'package:gharmanager_advance/pages/owner/staff_page.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:gharmanager_advance/widgets/owner_booking_card.dart';
import 'package:gharmanager_advance/widgets/page_title.dart';
import 'package:gharmanager_advance/widgets/stat_box.dart';
import 'package:gharmanager_advance/widgets/status_label.dart';
import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/viewmodels/owner_view_model.dart';

// Hotel owner Overview: numbers, today's check-ins and inventory issues
class OwnerOverviewPage extends StatefulWidget {
  final OwnerViewModel viewModel;
  final VoidCallback onOpenBookings;

  const OwnerOverviewPage({
    super.key,
    required this.viewModel,
    required this.onOpenBookings,
  });

  @override
  State<OwnerOverviewPage> createState() => _OwnerOverviewPageState();
}

class _OwnerOverviewPageState extends State<OwnerOverviewPage> {
  // Ask the ViewModel to check the guest in, then show a message
  void checkIn(OwnerBooking booking) {
    widget.viewModel.checkIn(booking);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("${booking.guestName} is checked in")),
    );
  }

  // Open the staff page
  void openStaff() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => StaffPage(viewModel: widget.viewModel),
      ),
    );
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
    int available = viewModel.countRooms("Available");
    int occupied = viewModel.countRooms("Occupied");
    int maintenance = viewModel.countRooms("Maintenance");
    List<OwnerBooking> today = viewModel.todayBookings;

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
            title: ownerHotelName,
            subtitle: "Hotel overview · $ownerHotelCity",
          ),

          // 4 number boxes in 2 rows
          Row(
            children: [
              Expanded(
                child: StatBox(
                  label: "Available",
                  value: "$available",
                  note: "${viewModel.percent(available)} of rooms",
                  dotColor: context.colors.confirmedText,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatBox(
                  label: "Occupied",
                  value: "$occupied",
                  note: "${viewModel.percent(occupied)} of rooms",
                  dotColor: context.colors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: StatBox(
                  label: "To collect",
                  value: viewModel.moneyToCollect,
                  note: "${viewModel.partlyPaidCount} partly paid",
                  dotColor: context.colors.heart,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatBox(
                  label: "Maintenance",
                  value: "$maintenance",
                  note: "rooms closed",
                  dotColor: context.colors.pendingText,
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSizes.sectionGap),

          // Today's arrivals
          Row(
            children: [
              Expanded(child: Text("Today", style: context.text.section)),
              TextButton(
                onPressed: widget.onOpenBookings,
                child: const Text("All bookings"),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (today.isEmpty)
            Text(
              "No arrivals today.",
              style: TextStyle(color: context.colors.textSecondary),
            ),
          for (OwnerBooking booking in today)
            OwnerBookingCard(
              booking: booking,
              buttonText: booking.status == "Confirmed" ? "Check in" : null,
              onButtonPressed: () => checkIn(booking),
            ),

          const SizedBox(height: 8),

          // Inventory issues
          Text("Inventory issues", style: context.text.section),
          const SizedBox(height: 12),
          inventoryCard(),

          const SizedBox(height: AppSizes.sectionGap),

          // Staff
          staffCard(),
        ],
      ),
    );
  }

  // White card with one row per inventory problem
  Widget inventoryCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        border: Border.all(color: context.colors.border),
        boxShadow: AppSizes.cardShadow,
      ),
      child: Column(
        children: [
          if (inventoryItems.isEmpty)
            Text("No problems.", style: context.text.body),
          for (int i = 0; i < inventoryItems.length; i++)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  Icon(
                    Icons.inventory_2_outlined,
                    size: 20,
                    color: context.colors.textSecondary,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(inventoryItems[i], style: context.text.body),
                  ),
                  StatusLabel(status: inventoryProblems[i]),
                ],
              ),
            ),
        ],
      ),
    );
  }

  // Card that opens the staff page
  Widget staffCard() {
    return GestureDetector(
      onTap: openStaff,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: context.colors.card,
          borderRadius: BorderRadius.circular(AppSizes.cardRadius),
          border: Border.all(color: context.colors.border),
          boxShadow: AppSizes.cardShadow,
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: context.colors.lightBlue,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.groups_outlined, color: context.colors.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Staff", style: context.text.cardTitle),
                  Text(
                    "${widget.viewModel.staff.length} members",
                    style: context.text.caption,
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: context.colors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}
