import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/pages/owner/owner_overview_page.dart';
import 'package:gharmanager_advance/pages/owner/owner_rooms_page.dart';
import 'package:gharmanager_advance/pages/owner/owner_calendar_page.dart';
import 'package:gharmanager_advance/pages/owner/owner_bookings_page.dart';
import 'package:gharmanager_advance/widgets/floating_nav_bar.dart';

// The main screen for a hotel owner.
// It has 4 tabs at the bottom: Overview, Rooms, Calendar, Bookings.
class OwnerShell extends StatefulWidget {
  const OwnerShell({super.key});

  @override
  State<OwnerShell> createState() => _OwnerShellState();
}

class _OwnerShellState extends State<OwnerShell> {
  int selectedIndex = 0;

  // Change the tab
  void changeTab(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // The 4 pages, in the same order as the tabs
    List<Widget> pages = [
      OwnerOverviewPage(onOpenBookings: () => changeTab(3)),
      const OwnerRoomsPage(),
      const OwnerCalendarPage(),
      const OwnerBookingsPage(),
    ];

    return Scaffold(
      body: SafeArea(child: pages[selectedIndex]),
      bottomNavigationBar: FloatingNavBar(
        selectedIndex: selectedIndex,
        onTap: changeTab,
        icons: const [
          Icons.dashboard_rounded,
          Icons.meeting_room_rounded,
          Icons.calendar_month_rounded,
          Icons.receipt_long_rounded,
        ],
        labels: const ["Overview", "Rooms", "Calendar", "Bookings"],
      ),
    );
  }
}
