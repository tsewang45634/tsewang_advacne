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

    return PageWithHeader(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSizes.pagePadding,
          AppSizes.headerSpace,
          AppSizes.pagePadding,
          AppSizes.navSpace,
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
              Expanded(
                child: Text("Saved hotels", style: context.text.section),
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
          Text("Notifications", style: context.text.section),
          const SizedBox(height: 12),
          notificationCard(),
        ],
      ),
    );
  }

  // The big navy card for the next stay
  Widget nextStayCard(Booking booking) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: context.colors.navy,
        borderRadius: BorderRadius.circular(24),
        // A soft blue glow at the top-right makes the glass boxes shine
        gradient: RadialGradient(
          center: Alignment.topRight,
          radius: 1.4,
          colors: [context.colors.primary, context.colors.navy],
        ),
        boxShadow: AppSizes.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Small "Next stay" label
          // Small gold "Next stay" label
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: context.colors.gold.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: context.colors.gold.withValues(alpha: 0.6),
              ),
            ),
            child: Text(
              "Next stay",
              style: TextStyle(
                color: context.colors.gold,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            booking.hotel.name,
            style: TextStyle(
              color: context.colors.onPrimary,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 16,
                color: context.colors.onNavyMuted,
              ),
              const SizedBox(width: 4),
              Text(
                booking.hotel.city,
                style: TextStyle(color: context.colors.onNavyMuted),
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
                    backgroundColor: context.colors.onNavy,
                    foregroundColor: context.colors.onNavyText,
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
                    foregroundColor: context.colors.onPrimary,
                    side: BorderSide(color: context.colors.onNavyMuted),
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
  // Glass box on the navy card: see-through with a light shine
  Widget dateBox(String label, String date) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.buttonRadius),
        border: Border.all(
          color: context.colors.onNavy.withValues(alpha: 0.18),
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            context.colors.onNavy.withValues(alpha: 0.18),
            context.colors.onNavy.withValues(alpha: 0.06),
          ],
        ),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(color: context.colors.onNavyMuted, fontSize: 12),
          ),
          const SizedBox(height: 4),
          Text(
            date,
            style: TextStyle(
              color: context.colors.onPrimary,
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
        color: context.colors.card,
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        border: Border.all(color: context.colors.border),
        boxShadow: AppSizes.cardShadow,
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: context.colors.lightBlue,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: context.colors.primary, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "$number",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: context.colors.textPrimary,
                  ),
                ),
                Text(label, style: context.text.caption),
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
        color: context.colors.card,
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        border: Border.all(color: context.colors.border),
        boxShadow: AppSizes.cardShadow,
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: context.colors.lightBlue,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.star_outline_rounded,
              color: context.colors.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Review your last stay", style: context.text.cardTitle),
                SizedBox(height: 2),
                Text("Boudha stay, 3 days ago", style: context.text.caption),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: context.colors.primary,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              "New",
              style: TextStyle(
                color: context.colors.onPrimary,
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
        color: context.colors.card,
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        border: Border.all(color: context.colors.border),
      ),
      child: Text(text, style: context.text.body),
    );
  }
}
