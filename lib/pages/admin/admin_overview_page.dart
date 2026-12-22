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
      builder: (context, child) => buildPage(),
    );
  }

  Widget buildPage() {
    List<AdminHotel> pending = viewModel.pendingHotels;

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
                      dotColor: AppColors.confirmedText,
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
                        dotColor: AppColors.pendingText,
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
                      dotColor: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StatBox(
                      label: "Revenue",
                      value: rupees(viewModel.revenue),
                      note: "confirmed bookings",
                      dotColor: AppColors.heart,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppSizes.sectionGap),

              // Latest requests
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      "Latest requests",
                      style: AppTextStyles.section,
                    ),
                  ),
                  TextButton(
                    onPressed: onOpenApprovals,
                    child: const Text("See all"),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (pending.isEmpty)
                const Text(
                  "No hotels are waiting.",
                  style: TextStyle(color: AppColors.textSecondary),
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
        ),
      ],
    );
  }
}
