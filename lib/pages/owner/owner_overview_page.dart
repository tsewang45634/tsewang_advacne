import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/models/apartment.dart';
import 'package:gharmanager_advance/models/owner_booking.dart';
import 'package:gharmanager_advance/pages/owner/staff_page.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:gharmanager_advance/widgets/owner_booking_card.dart';
import 'package:gharmanager_advance/widgets/page_title.dart';
import 'package:gharmanager_advance/widgets/stat_box.dart';
import 'package:gharmanager_advance/widgets/status_label.dart';

// Hotel owner Overview: numbers, today's check-ins and inventory issues
class OwnerOverviewPage extends StatefulWidget {
  final VoidCallback onOpenBookings;

  const OwnerOverviewPage({super.key, required this.onOpenBookings});

  @override
  State<OwnerOverviewPage> createState() => _OwnerOverviewPageState();
}

class _OwnerOverviewPageState extends State<OwnerOverviewPage> {
  // Count the apartments with this status
  int countRooms(String status) {
    int count = 0;
    for (Apartment apartment in apartments) {
      if (apartment.status == status) {
        count++;
      }
    }
    return count;
  }

  // Percent of all apartments, for example 2 of 5 -> "40%"
  String percent(int count) {
    if (apartments.isEmpty) return "0%";
    int value = (count * 100 / apartments.length).round();
    return "$value%";
  }

  // Add up the amounts of all unpaid bookings
  int moneyToCollect() {
    int total = 0;
    for (OwnerBooking booking in ownerBookings) {
      if (booking.payment == "Unpaid") {
        // "17,200" -> 17200
        total += int.parse(booking.amount.replaceAll(",", ""));
      }
    }
    return total;
  }

  // Count bookings that are only partly paid
  int countPartlyPaid() {
    int count = 0;
    for (OwnerBooking booking in ownerBookings) {
      if (booking.payment == "Partly paid") {
        count++;
      }
    }
    return count;
  }

  // Put commas in a number: 17200 -> "17,200"
  String withCommas(int number) {
    String text = number.toString();
    String result = "";
    int digits = 0;
    for (int i = text.length - 1; i >= 0; i--) {
      result = text[i] + result;
      digits++;
      if (digits % 3 == 0 && i > 0) {
        result = ",$result";
      }
    }
    return result;
  }

  // Bookings where the guest arrives today
  List<OwnerBooking> todayBookings() {
    List<OwnerBooking> result = [];
    for (OwnerBooking booking in ownerBookings) {
      if (booking.isToday) {
        result.add(booking);
      }
    }
    return result;
  }

  // Check the guest in: booking becomes "Checked-in", room becomes "Occupied"
  void checkIn(OwnerBooking booking) {
    setState(() {
      booking.status = "Checked-in";
      for (Apartment apartment in apartments) {
        if (apartment.number == booking.apartmentNo) {
          apartment.status = "Occupied";
        }
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("${booking.guestName} is checked in")),
    );
  }

  // Open the staff page
  void openStaff() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const StaffPage()),
    );
    setState(() {}); // the staff number may have changed
  }

  @override
  Widget build(BuildContext context) {
    int available = countRooms("Available");
    int occupied = countRooms("Occupied");
    int maintenance = countRooms("Maintenance");
    List<OwnerBooking> today = todayBookings();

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
                title: ownerHotelName,
                subtitle: "Hotel overview · $ownerHotelCity",
              ),

              // 4 number boxes in 2 rows
              Row(
                children: [
                  Expanded(
                    child: StatBox(
                      label: "Available",
                      value: "$available",
                      note: "${percent(available)} of rooms",
                      dotColor: AppColors.confirmedText,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StatBox(
                      label: "Occupied",
                      value: "$occupied",
                      note: "${percent(occupied)} of rooms",
                      dotColor: AppColors.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: StatBox(
                      label: "To collect",
                      value: "Rs ${withCommas(moneyToCollect())}",
                      note: "${countPartlyPaid()} partly paid",
                      dotColor: AppColors.heart,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StatBox(
                      label: "Maintenance",
                      value: "$maintenance",
                      note: "rooms closed",
                      dotColor: AppColors.pendingText,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppSizes.sectionGap),

              // Today's arrivals
              Row(
                children: [
                  const Expanded(
                    child: Text("Today", style: AppTextStyles.section),
                  ),
                  TextButton(
                    onPressed: widget.onOpenBookings,
                    child: const Text("All bookings"),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (today.isEmpty)
                const Text(
                  "No arrivals today.",
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              for (OwnerBooking booking in today)
                OwnerBookingCard(
                  booking: booking,
                  buttonText: booking.status == "Confirmed" ? "Check in" : null,
                  onButtonPressed: () => checkIn(booking),
                ),

              const SizedBox(height: 8),

              // Inventory issues
              const Text("Inventory issues", style: AppTextStyles.section),
              const SizedBox(height: 12),
              inventoryCard(),

              const SizedBox(height: AppSizes.sectionGap),

              // Staff
              staffCard(),
            ],
          ),
        ),
      ],
    );
  }

  // White card with one row per inventory problem
  Widget inventoryCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        border: Border.all(color: AppColors.border),
        boxShadow: AppSizes.cardShadow,
      ),
      child: Column(
        children: [
          if (inventoryItems.isEmpty)
            const Text("No problems.", style: AppTextStyles.body),
          for (int i = 0; i < inventoryItems.length; i++)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  const Icon(
                    Icons.inventory_2_outlined,
                    size: 20,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(inventoryItems[i], style: AppTextStyles.body),
                  ),
                  StatusLabel(status: inventoryProblems[i]),
                ],
              ),
            ),
        ],
      ),
    );
  }

  // Card that opens the staff page
  Widget staffCard() {
    return GestureDetector(
      onTap: openStaff,
      child: Container(
        padding: const EdgeInsets.all(14),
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
                Icons.groups_outlined,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Staff", style: AppTextStyles.cardTitle),
                  Text(
                    "${staffList.length} members",
                    style: AppTextStyles.caption,
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: AppColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}
