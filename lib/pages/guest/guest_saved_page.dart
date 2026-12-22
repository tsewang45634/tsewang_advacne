import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/models/hotel.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:gharmanager_advance/widgets/hotel_card.dart';
import 'package:gharmanager_advance/widgets/page_title.dart';
import 'package:material_ui/material_ui.dart';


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
        const Divider(height: 1),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const PageTitle(
                title: "Saved hotels",
                subtitle: "Places you want to stay at later",
              ),

              // Search box
              TextField(
                decoration: InputDecoration(
                  hintText: "Search",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: AppColors.searchColor,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    searchText = value;
                  });
                },
              ),

              const SizedBox(height: 16),

              if (results.isEmpty) const Text("No hotels found."),

              for (Hotel hotel in results) HotelCard(hotel: hotel),
            ],
          ),
        ),
      ],
    );
  }
}
