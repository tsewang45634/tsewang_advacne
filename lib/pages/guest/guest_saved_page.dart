import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/models/hotel.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:gharmanager_advance/widgets/hotel_card.dart';
import 'package:gharmanager_advance/widgets/page_title.dart';

// Guest Saved: saved hotels with a search box
class GuestSavedPage extends StatefulWidget {
  const GuestSavedPage({super.key});

  @override
  State<GuestSavedPage> createState() => _GuestSavedPageState();
}

class _GuestSavedPageState extends State<GuestSavedPage> {
  String searchText = "";

  // Return the saved hotels whose name has the search text
  List<Hotel> getSearchResults() {
    List<Hotel> result = [];
    for (Hotel hotel in savedHotels) {
      if (hotel.name.toLowerCase().contains(searchText.toLowerCase())) {
        result.add(hotel);
      }
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    List<Hotel> results = getSearchResults();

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
                title: "Saved hotels",
                subtitle: "Places you want to stay at later",
              ),

              // Search box with a soft shadow
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppSizes.inputRadius),
                  boxShadow: AppSizes.cardShadow,
                ),
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: "Search saved hotels",
                    prefixIcon: Icon(Icons.search_rounded),
                  ),
                  onChanged: (value) {
                    setState(() {
                      searchText = value;
                    });
                  },
                ),
              ),

              const SizedBox(height: 20),

              if (results.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(top: 40),
                  child: Center(
                    child: Text(
                      "No hotels found.",
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ),
                ),

              // Big image cards with a heart
              for (Hotel hotel in results)
                HotelCard(hotel: hotel, large: true, showHeart: true),
            ],
          ),
        ),
      ],
    );
  }
}
