import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/models/booking.dart';
import 'package:gharmanager_advance/models/hotel.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:gharmanager_advance/widgets/hotel_card.dart';
import 'package:gharmanager_advance/widgets/page_title.dart';
import 'package:gharmanager_advance/widgets/booking_dialog.dart';
import 'package:gharmanager_advance/viewmodels/guest_view_model.dart';

// Guest Home: "Your trips"
class GuestHomePage extends StatefulWidget {
  final GuestViewModel viewModel;
  final VoidCallback onOpenBookings;
  final VoidCallback onOpenSaved;

  const GuestHomePage({
    super.key,
    required this.viewModel,
    required this.onOpenBookings,
    required this.onOpenSaved,
  });

  @override
  State<GuestHomePage> createState() => _GuestHomePageState();
}

class _GuestHomePageState extends State<GuestHomePage> {
  // Ask the guest, then cancel the stay
  void cancelStay(Booking booking) async {
    bool cancelled = await showBookingDialog(context, booking);
    if (cancelled) {
      widget.viewModel.cancelBooking(booking);
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Your stay was cancelled")));
    }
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
    GuestViewModel viewModel = widget.viewModel;
    Booking? nextStay = viewModel.nextStay;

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
                title: "Your trips",
                subtitle: "${viewModel.firstName}, here is what is next",
              ),

              // Next stay card
              if (nextStay != null)
                nextStayCard(nextStay)
              else
                emptyCard("You have no upcoming stay."),

              const SizedBox(height: AppSizes.cardGap),

              // Upcoming and completed boxes
              Row(
                children: [
                  Expanded(
                    child: countBox(
                      Icons.event_available_rounded,
                      "Upcoming",
                      viewModel.upcomingCount,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: countBox(
                      Icons.check_circle_outline_rounded,
                      "Completed",
                      viewModel.completedCount,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppSizes.sectionGap),

              // Saved hotels title with "See all"
              Row(
                children: [
                  const Expanded(
                    child: Text("Saved hotels", style: AppTextStyles.section),
                  ),
                  TextButton(
                    onPressed: widget.onOpenSaved,
                    child: const Text("See all"),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Saved hotels in a row that scrolls sideways
              if (viewModel.saved.isEmpty)
                emptyCard("No saved hotels yet.")
              else
                SizedBox(
                  height: 300,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    clipBehavior: Clip.none,
                    children: [
                      for (Hotel hotel in viewModel.saved)
                        Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: SizedBox(
                            width: 250,
                            child: HotelCard(
                              hotel: hotel,
                              large: true,
                              showHeart: true,
                              imageHeight: 120,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

              const SizedBox(height: 8),

              // Notifications
              const Text("Notifications", style: AppTextStyles.section),
              const SizedBox(height: 12),
              notificationCard(),
            ],
          ),
        ),
      ],
    );
  }

  // The big navy card for the next stay
  Widget nextStayCard(Booking booking) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.navy,
        borderRadius: BorderRadius.circular(24),
        boxShadow: AppSizes.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Small "Next stay" label
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              "Next stay",
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            booking.hotel.name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                size: 16,
                color: Colors.white70,
              ),
              const SizedBox(width: 4),
              Text(
                booking.hotel.city,
                style: const TextStyle(color: Colors.white70),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Check in and check out
          Row(
            children: [
              Expanded(child: dateBox("Check in", booking.checkIn)),
              const SizedBox(width: 10),
              Expanded(child: dateBox("Check out", booking.checkOut)),
            ],
          ),
          const SizedBox(height: 16),

          // Buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: widget.onOpenBookings,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.card,
                    foregroundColor: AppColors.navy,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                  ),
                  child: const Text("Booking details"),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton(
                  onPressed: () => cancelStay(booking),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white54),
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                  ),
                  child: const Text("Cancel stay"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // A see-through box with a label and a date (inside the navy card)
  Widget dateBox(String label, String date) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppSizes.buttonRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
          const SizedBox(height: 4),
          Text(
            date,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // White box with an icon, a number and a label
  Widget countBox(IconData icon, String label, int number) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        border: Border.all(color: AppColors.border),
        boxShadow: AppSizes.cardShadow,
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: AppColors.lightBlue,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.primary, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "$number",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(label, style: AppTextStyles.caption),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget notificationCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        border: Border.all(color: AppColors.border),
        boxShadow: AppSizes.cardShadow,
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.lightBlue,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.star_outline_rounded,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Review your last stay", style: AppTextStyles.cardTitle),
                SizedBox(height: 2),
                Text("Boudha stay, 3 days ago", style: AppTextStyles.caption),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              "New",
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // A white card with a short message, used when a list is empty
  Widget emptyCard(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        border: Border.all(color: AppColors.border),
      ),
      child: Text(text, style: AppTextStyles.body),
    );
  }
}
