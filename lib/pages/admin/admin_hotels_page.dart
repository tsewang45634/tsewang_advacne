import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/models/admin_hotel.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';
import 'package:gharmanager_advance/widgets/admin_hotel_card.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:gharmanager_advance/widgets/filter_button.dart';
import 'package:gharmanager_advance/widgets/page_title.dart';
import 'package:gharmanager_advance/widgets/status_label.dart';
import 'package:gharmanager_advance/viewmodels/admin_view_model.dart';

// Admin Hotels: every hotel on the platform, with search and filters
class AdminHotelsPage extends StatefulWidget {
  final AdminViewModel viewModel;

  const AdminHotelsPage({super.key, required this.viewModel});

  @override
  State<AdminHotelsPage> createState() => _AdminHotelsPageState();
}

class _AdminHotelsPageState extends State<AdminHotelsPage> {
  // The search box starts with the text the ViewModel remembers
  late final searchController = TextEditingController(
    text: widget.viewModel.searchText,
  );

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // Open a pop-up with the hotel details
  void openHotel(AdminHotel hotel) {
    showDialog(context: context, builder: (context) => hotelDialog(hotel));
  }

  // Suspend an active hotel, or make a suspended hotel active again
  void changeStatus(AdminHotel hotel) {
    widget.viewModel.toggleSuspend(hotel);
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("${hotel.name} is now ${hotel.status}")),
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
    List<AdminHotel> filtered = viewModel.filteredHotels;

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
                title: "Hotels",
                subtitle: "${viewModel.hotels.length} hotels on the platform",
              ),

              // Search box
              TextField(
                controller: searchController,
                decoration: const InputDecoration(
                  hintText: "Search hotel, city or owner",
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
                    for (String filter in viewModel.hotelFilters)
                      FilterButton(
                        text: filter,
                        selected: viewModel.hotelFilter == filter,
                        onTap: () => viewModel.selectHotelFilter(filter),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              if (filtered.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(top: 40),
                  child: Center(
                    child: Text(
                      "No hotels found.",
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ),
                ),

              for (AdminHotel hotel in filtered)
                AdminHotelCard(
                  hotel: hotel,
                  subtitle:
                      "${hotel.city} · ${hotel.rooms} rooms · from Rs ${hotel.price}",
                  status: hotel.status,
                  onTap: () => openHotel(hotel),
                ),
            ],
          ),
        ),
      ],
    );
  }

  // The pop-up with one hotel's details
  Widget hotelDialog(AdminHotel hotel) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.pagePadding),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(hotel.name, style: AppTextStyles.section)),
                StatusLabel(status: hotel.status),
              ],
            ),
            const SizedBox(height: 16),
            detailRow(Icons.place_outlined, "City", hotel.city),
            detailRow(Icons.person_outline_rounded, "Owner", hotel.owner),
            detailRow(Icons.meeting_room_outlined, "Rooms", "${hotel.rooms}"),
            detailRow(
              Icons.payments_outlined,
              "Price from",
              "Rs ${hotel.price} /night",
            ),
            detailRow(
              Icons.description_outlined,
              "Documents",
              hotel.documentsComplete ? "Complete" : "Missing",
            ),
            const SizedBox(height: 20),

            // Active -> Suspend button, Suspended -> Activate button
            if (hotel.status == "Active")
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => changeStatus(hotel),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.suspendedText,
                    side: const BorderSide(color: AppColors.suspendedText),
                  ),
                  child: const Text("Suspend hotel"),
                ),
              ),
            if (hotel.status == "Suspended")
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => changeStatus(hotel),
                  child: const Text("Activate hotel"),
                ),
              ),
            if (hotel.status == "Pending")
              const Text(
                "This hotel is waiting in Approvals.",
                style: AppTextStyles.caption,
              ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Close"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // One line in the pop-up: icon, label and value
  Widget detailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.textSecondary),
          const SizedBox(width: 10),
          Text(label, style: AppTextStyles.caption),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
