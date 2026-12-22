import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/models/money.dart';
import 'package:gharmanager_advance/models/report_booking.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:gharmanager_advance/widgets/filter_button.dart';
import 'package:gharmanager_advance/widgets/page_title.dart';
import 'package:gharmanager_advance/widgets/status_label.dart';

// Admin Reports: bookings on all hotels, with filters and a report
class AdminReportsPage extends StatefulWidget {
  const AdminReportsPage({super.key});

  @override
  State<AdminReportsPage> createState() => _AdminReportsPageState();
}

class _AdminReportsPageState extends State<AdminReportsPage> {
  List<String> filters = ["All", "Confirmed", "Pending", "Cancelled"];
  String selectedFilter = "All";

  // Bookings that match the selected filter
  List<ReportBooking> getFilteredBookings() {
    List<ReportBooking> result = [];
    for (ReportBooking booking in reportBookings) {
      if (selectedFilter == "All" || booking.status == selectedFilter) {
        result.add(booking);
      }
    }
    return result;
  }

  // Add up the money of a list of bookings
  int total(List<ReportBooking> list) {
    int sum = 0;
    for (ReportBooking booking in list) {
      sum += booking.amount;
    }
    return sum;
  }

  // Show the report in a pop-up
  void openReport(List<ReportBooking> list) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSizes.pagePadding),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Booking report", style: AppTextStyles.section),
              const SizedBox(height: 4),
              Text(
                "Filter: $selectedFilter · ${list.length} bookings",
                style: AppTextStyles.caption,
              ),
              const SizedBox(height: 16),
              for (ReportBooking booking in list)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          "${booking.id} · ${booking.guestName}",
                          style: AppTextStyles.body,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        rupees(booking.amount),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              const Divider(height: 24),
              Row(
                children: [
                  const Expanded(
                    child: Text("Total", style: AppTextStyles.cardTitle),
                  ),
                  Text(rupees(total(list)), style: AppTextStyles.price),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                "Saving the report as a file comes with the cloud database step.",
                style: AppTextStyles.caption,
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Close"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<ReportBooking> filtered = getFilteredBookings();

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
                title: "Reports",
                subtitle: "Bookings across the platform",
              ),

              // Filter buttons
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (String filter in filters)
                      FilterButton(
                        text: filter,
                        selected: selectedFilter == filter,
                        onTap: () {
                          setState(() {
                            selectedFilter = filter;
                          });
                        },
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Navy summary card
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.navy,
                  borderRadius: BorderRadius.circular(AppSizes.cardRadius),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Bookings",
                            style: TextStyle(color: Colors.white70),
                          ),
                          Text(
                            "${filtered.length}",
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Total",
                            style: TextStyle(color: Colors.white70),
                          ),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Text(
                              rupees(total(filtered)),
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // One card per booking
              for (ReportBooking booking in filtered) bookingCard(booking),

              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => openReport(filtered),
                  icon: const Icon(Icons.download_rounded),
                  label: const Text("Download report"),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // White card for one booking
  Widget bookingCard(ReportBooking booking) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSizes.cardGap),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        border: Border.all(color: AppColors.border),
        boxShadow: AppSizes.cardShadow,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  booking.guestName,
                  style: AppTextStyles.cardTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  "${booking.hotelName} · ${booking.dates}",
                  style: AppTextStyles.caption,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(rupees(booking.amount), style: AppTextStyles.price),
              ],
            ),
          ),
          const SizedBox(width: 8),
          StatusLabel(status: booking.status),
        ],
      ),
    );
  }
}
