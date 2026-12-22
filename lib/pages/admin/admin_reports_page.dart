import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/widgets/glass_card.dart';
import 'package:gharmanager_advance/models/money.dart';
import 'package:gharmanager_advance/models/report_booking.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:gharmanager_advance/widgets/filter_button.dart';
import 'package:gharmanager_advance/widgets/page_title.dart';
import 'package:gharmanager_advance/widgets/status_label.dart';
import 'package:gharmanager_advance/viewmodels/admin_view_model.dart';

// Admin Reports: bookings on all hotels, with filters and a report
class AdminReportsPage extends StatefulWidget {
  final AdminViewModel viewModel;

  const AdminReportsPage({super.key, required this.viewModel});

  @override
  State<AdminReportsPage> createState() => _AdminReportsPageState();
}

class _AdminReportsPageState extends State<AdminReportsPage> {
  // Show the report in a pop-up
  void openReport(List<ReportBooking> list) {
    showGlassDialog(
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
              Text("Booking report", style: context.text.section),
              const SizedBox(height: 4),
              Text(
                "Filter: ${widget.viewModel.reportFilter} · ${list.length} bookings",
                style: context.text.caption,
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
                          style: context.text.body,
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
                  Expanded(child: Text("Total", style: context.text.cardTitle)),
                  Text(
                    rupees(widget.viewModel.total(list)),
                    style: context.text.price,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                "Saving the report as a file comes with the cloud database step.",
                style: context.text.caption,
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
    // ListenableBuilder draws the screen again when the ViewModel changes
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, child) => buildPage(),
    );
  }

  Widget buildPage() {
    AdminViewModel viewModel = widget.viewModel;
    List<ReportBooking> filtered = viewModel.filteredReport;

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
            title: "Reports",
            subtitle: "Bookings across the platform",
          ),

          // Filter buttons
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (String filter in viewModel.reportFilters)
                  FilterButton(
                    text: filter,
                    selected: viewModel.reportFilter == filter,
                    onTap: () => viewModel.selectReportFilter(filter),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Navy summary card
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: context.colors.navy,
              borderRadius: BorderRadius.circular(AppSizes.cardRadius),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Bookings",
                        style: TextStyle(color: context.colors.onNavyMuted),
                      ),
                      Text(
                        "${filtered.length}",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: context.colors.onPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Total",
                        style: TextStyle(color: context.colors.onNavyMuted),
                      ),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          rupees(viewModel.total(filtered)),
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: context.colors.onPrimary,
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
    );
  }

  // White card for one booking
  Widget bookingCard(ReportBooking booking) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSizes.cardGap),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        border: Border.all(color: context.colors.border),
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
                  style: context.text.cardTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  "${booking.hotelName} · ${booking.dates}",
                  style: context.text.caption,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(rupees(booking.amount), style: context.text.price),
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
