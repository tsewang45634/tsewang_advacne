import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/models/admin_hotel.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';
import 'package:gharmanager_advance/widgets/admin_hotel_card.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:gharmanager_advance/widgets/filter_button.dart';
import 'package:gharmanager_advance/widgets/page_title.dart';
import 'package:gharmanager_advance/widgets/status_label.dart';

// Admin Hotels: every hotel on the platform, with search and filters
class AdminHotelsPage extends StatefulWidget {
  const AdminHotelsPage({super.key});

  @override
  State<AdminHotelsPage> createState() => _AdminHotelsPageState();
}

class _AdminHotelsPageState extends State<AdminHotelsPage> {
  final searchController = TextEditingController();

  List<String> filters = ["All", "Active", "Pending", "Suspended"];
  String selectedFilter = "All";
  String searchText = "";

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // Hotels that match the filter AND the search text
  List<AdminHotel> getFilteredHotels() {
    List<AdminHotel> result = [];
    String search = searchText.toLowerCase();

    for (AdminHotel hotel in adminHotels) {
      bool filterOk = selectedFilter == "All" || hotel.status == selectedFilter;
      bool searchOk =
          hotel.name.toLowerCase().contains(search) ||
          hotel.city.toLowerCase().contains(search) ||
          hotel.owner.toLowerCase().contains(search);

      if (filterOk && searchOk) {
        result.add(hotel);
      }
    }
    return result;
  }

  // Open a pop-up with the hotel details
  void openHotel(AdminHotel hotel) async {
    await showDialog(
      context: context,
      builder: (context) => hotelDialog(hotel),
    );
    setState(() {}); // the status may have changed
  }

  // Suspend an active hotel, or make a suspended hotel active again
  void changeStatus(AdminHotel hotel) {
    if (hotel.status == "Active") {
      hotel.status = "Suspended";
    } else {
      hotel.status = "Active";
    }
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("${hotel.name} is now ${hotel.status}")),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<AdminHotel> filtered = getFilteredHotels();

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
                subtitle: "${adminHotels.length} hotels on the platform",
              ),

              // Search box
              TextField(
                controller: searchController,
                decoration: const InputDecoration(
                  hintText: "Search hotel, city or owner",
                  prefixIcon: Icon(Icons.search_rounded),
                ),
                onChanged: (value) {
                  setState(() {
                    searchText = value;
                  });
                },
              ),
              const SizedBox(height: 16),

              // Filter buttons in one row that scrolls sideways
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
