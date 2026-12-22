import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/models/hotel.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:gharmanager_advance/widgets/hotel_card.dart';
import 'package:gharmanager_advance/widgets/page_title.dart';
import 'package:gharmanager_advance/viewmodels/guest_view_model.dart';

// Guest Saved: saved hotels with a search box
class GuestSavedPage extends StatefulWidget {
  final GuestViewModel viewModel;

  const GuestSavedPage({super.key, required this.viewModel});

  @override
  State<GuestSavedPage> createState() => _GuestSavedPageState();
}

class _GuestSavedPageState extends State<GuestSavedPage> {
  // The search box starts with the text the ViewModel remembers
  late final searchController = TextEditingController(
    text: widget.viewModel.searchText,
  );

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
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
    List<Hotel> results = widget.viewModel.searchResults;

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
                  controller: searchController,
                  decoration: const InputDecoration(
                    hintText: "Search saved hotels",
                    prefixIcon: Icon(Icons.search_rounded),
                  ),
                  onChanged: widget.viewModel.search,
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
