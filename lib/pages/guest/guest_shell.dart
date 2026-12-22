import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/widgets/floating_nav_bar.dart';
import 'package:gharmanager_advance/pages/guest/guest_home_page.dart';
import 'package:gharmanager_advance/pages/guest/guest_bookings_page.dart';
import 'package:gharmanager_advance/pages/guest/guest_saved_page.dart';
import 'package:gharmanager_advance/pages/guest/guest_profile_page.dart';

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
      GuestHomePage(
        onOpenBookings: () => changeTab(1),
        onOpenSaved: () => changeTab(2),
      ),
      const GuestBookingsPage(),
      const GuestSavedPage(),
      const GuestProfilePage(),
    ];

    return Scaffold(
      body: SafeArea(child: pages[selectedIndex]),
      bottomNavigationBar: FloatingNavBar(
        selectedIndex: selectedIndex,
        onTap: changeTab,
      ),
    );
  }
}
