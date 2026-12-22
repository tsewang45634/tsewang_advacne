import 'package:gharmanager_advance/pages/guest/guest_bookings_page.dart';
import 'package:gharmanager_advance/pages/guest/guest_home_page.dart';
import 'package:gharmanager_advance/pages/guest/guest_profile_page.dart';
import 'package:gharmanager_advance/pages/guest/guest_saved_page.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';


// The main screen for a guest.
// It has 4 tabs at the bottom: Home, Bookings, Saved, Profile.
class GuestShell extends StatefulWidget {
  const GuestShell({super.key});

  @override
  State<GuestShell> createState() => _GuestShellState();
}

class _GuestShellState extends State<GuestShell> {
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
      GuestHomePage(onOpenBookings: () => changeTab(1)),
      const GuestBookingsPage(),
      const GuestSavedPage(),
      const GuestProfilePage(),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: pages[selectedIndex]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: changeTab,
        backgroundColor: Colors.white,
        indicatorColor: AppColors.iconBox,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: "Home"),
          NavigationDestination(
            icon: Icon(Icons.calendar_today_outlined),
            label: "Bookings",
          ),
          NavigationDestination(icon: Icon(Icons.favorite_border), label: "Saved"),
          NavigationDestination(icon: Icon(Icons.person_outline), label: "Profile"),
        ],
      ),
    );
  }
}
