import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/models/admin_hotel.dart';
import 'package:gharmanager_advance/models/money.dart';
import 'package:gharmanager_advance/models/report_booking.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';
import 'package:gharmanager_advance/widgets/admin_hotel_card.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:gharmanager_advance/widgets/page_title.dart';
import 'package:gharmanager_advance/widgets/stat_box.dart';

// Admin Overview: numbers for the whole platform and the latest requests
class AdminOverviewPage extends StatelessWidget {
  final VoidCallback onOpenApprovals;

  const AdminOverviewPage({super.key, required this.onOpenApprovals});

  // Count hotels with this status
  int countHotels(String status) {
    int count = 0;
    for (AdminHotel hotel in adminHotels) {
      if (hotel.status == status) {
        count++;
      }
    }
    return count;
  }

  // Add up the money of all confirmed bookings
  int revenue() {
    int total = 0;
    for (ReportBooking booking in reportBookings) {
      if (booking.status == "Confirmed") {
        total += booking.amount;
      }
    }
    return total;
  }

  // Hotels that wait for a decision
  List<AdminHotel> pendingHotels() {
    List<AdminHotel> result = [];
    for (AdminHotel hotel in adminHotels) {
      if (hotel.status == "Pending") {
        result.add(hotel);
      }
    }
    return result;
  }

  // Today's date, like "22 Dec 2026"
  String today() {
    List<String> months = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec",
    ];
    DateTime now = DateTime.now();
    return "${now.day} ${months[now.month - 1]} ${now.year}";
  }

  @override
  Widget build(BuildContext context) {
    List<AdminHotel> pending = pendingHotels();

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
                subtitle: "Platform activity · ${today()}",
              ),

              // 4 number boxes in 2 rows
              Row(
                children: [
                  Expanded(
                    child: StatBox(
                      label: "Hotels listed",
                      value: "${adminHotels.length}",
                      note: "${countHotels("Active")} active",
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
                      value: "${reportBookings.length}",
                      note: "on all hotels",
                      dotColor: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StatBox(
                      label: "Revenue",
                      value: rupees(revenue()),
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
