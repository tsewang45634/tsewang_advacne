import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/models/admin_hotel.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/widgets/admin_hotel_card.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:gharmanager_advance/widgets/page_title.dart';

// Admin Approvals: new hotels that wait for a decision
class AdminApprovalsPage extends StatefulWidget {
  const AdminApprovalsPage({super.key});

  @override
  State<AdminApprovalsPage> createState() => _AdminApprovalsPageState();
}

class _AdminApprovalsPageState extends State<AdminApprovalsPage> {
  // Hotels with status "Pending"
  List<AdminHotel> pendingHotels() {
    List<AdminHotel> result = [];
    for (AdminHotel hotel in adminHotels) {
      if (hotel.status == "Pending") {
        result.add(hotel);
      }
    }
    return result;
  }

  // Approve: the hotel becomes Active
  void approve(AdminHotel hotel) {
    setState(() {
      hotel.status = "Active";
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("${hotel.name} approved")));
  }

  // Reject: the hotel becomes Rejected and leaves this list
  void reject(AdminHotel hotel) {
    setState(() {
      hotel.status = "Rejected";
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("${hotel.name} rejected")));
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
                title: "Approvals",
                subtitle: "${pending.length} hotels waiting for a decision",
              ),

              if (pending.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(top: 40),
                  child: Center(
                    child: Text(
                      "All done. No hotels are waiting.",
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ),
                ),

              for (AdminHotel hotel in pending)
                AdminHotelCard(
                  hotel: hotel,
                  subtitle: hotel.documentsComplete
                      ? "${hotel.city} · ${hotel.owner} · ready to review"
                      : "${hotel.city} · ${hotel.owner} · documents missing",
                  // Green "Ready" or amber "Missing"
                  status: hotel.documentsComplete ? "Ready" : "Missing",
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => reject(hotel),
                          child: const Text("Reject"),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          // A hotel with missing documents can't be approved
                          onPressed: hotel.documentsComplete
                              ? () => approve(hotel)
                              : null,
                          child: const Text("Approve"),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
