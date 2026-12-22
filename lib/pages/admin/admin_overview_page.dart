import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/models/admin_hotel.dart';
import 'package:gharmanager_advance/models/money.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';
import 'package:gharmanager_advance/widgets/admin_hotel_card.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:gharmanager_advance/widgets/page_title.dart';
import 'package:gharmanager_advance/widgets/stat_box.dart';
import 'package:gharmanager_advance/viewmodels/admin_view_model.dart';

// Admin Overview: numbers for the whole platform and the latest requests
class AdminOverviewPage extends StatelessWidget {
  final AdminViewModel viewModel;
  final VoidCallback onOpenApprovals;

  const AdminOverviewPage({
    super.key,
    required this.viewModel,
    required this.onOpenApprovals,
  });

  @override
  Widget build(BuildContext context) {
    // ListenableBuilder draws the screen again when the ViewModel changes
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) => buildPage(context),
    );
  }

  Widget buildPage(BuildContext context) {
    List<AdminHotel> pending = viewModel.pendingHotels;

    return PageWithHeader(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSizes.pagePadding,
          AppSizes.headerSpace,
          AppSizes.pagePadding,
          AppSizes.navSpace,
        ),
        children: [
          PageTitle(
            title: "Overview",
            subtitle: "Platform activity · ${viewModel.today}",
          ),

          // 4 number boxes in 2 rows
          Row(
            children: [
              Expanded(
                child: StatBox(
                  label: "Hotels listed",
                  value: "${viewModel.hotels.length}",
                  note: "${viewModel.countHotels("Active")} active",
                  dotColor: context.colors.confirmedText,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: GestureDetector(
                  onTap: onOpenApprovals,
                  child: StatBox(
                    label: "Waiting",
                    value: "${pending.length}",
                    note: "Review now",
                    dotColor: context.colors.pendingText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: StatBox(
                  label: "Bookings",
                  value: "${viewModel.bookingCount}",
                  note: "on all hotels",
                  dotColor: context.colors.primary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatBox(
                  label: "Revenue",
                  value: rupees(viewModel.revenue),
                  note: "confirmed bookings",
                  dotColor: context.colors.gold,
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSizes.sectionGap),

          // Latest requests
          Row(
            children: [
              Expanded(
                child: Text("Latest requests", style: context.text.section),
              ),
              TextButton(
                onPressed: onOpenApprovals,
                child: const Text("See all"),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (pending.isEmpty)
            Text(
              "No hotels are waiting.",
              style: TextStyle(color: context.colors.textSecondary),
            ),
          for (AdminHotel hotel in pending)
            AdminHotelCard(
              hotel: hotel,
              subtitle: hotel.documentsComplete
                  ? "${hotel.city} · ready to review"
                  : "${hotel.city} · documents missing",
              status: "Pending",
              onTap: onOpenApprovals,
            ),
        ],
      ),
    );
  }
}
