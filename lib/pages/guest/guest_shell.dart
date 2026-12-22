import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/viewmodels/guest_view_model.dart';
import 'package:gharmanager_advance/widgets/floating_nav_bar.dart';
import 'package:gharmanager_advance/pages/guest/guest_home_page.dart';
import 'package:gharmanager_advance/pages/guest/guest_bookings_page.dart';
import 'package:gharmanager_advance/pages/guest/guest_saved_page.dart';
import 'package:gharmanager_advance/pages/guest/guest_profile_page.dart';
import 'package:gharmanager_advance/theme/app_motion.dart';

// The main screen for a guest.
// It has 4 tabs at the bottom: Home, Bookings, Saved, Profile.
class GuestShell extends StatefulWidget {
  const GuestShell({super.key});

  @override
  State<GuestShell> createState() => _GuestShellState();
}

class _GuestShellState extends State<GuestShell> {
  int selectedIndex = 0;

  // One ViewModel for all guest screens
  final viewModel = GuestViewModel();

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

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
        viewModel: viewModel,
        onOpenBookings: () => changeTab(1),
        onOpenSaved: () => changeTab(2),
      ),
      GuestBookingsPage(viewModel: viewModel),
      GuestSavedPage(viewModel: viewModel),
      GuestProfilePage(viewModel: viewModel),
    ];

    return Scaffold(
      // The page goes behind the floating glass bar, so it can be blurred
      extendBody: true,
      body: SafeArea(
        bottom: false,
        // The new tab fades in when you switch tabs
        child: AnimatedSwitcher(
          duration: AppMotion.reduced(context) ? Duration.zero : AppMotion.tab,
          switchInCurve: AppMotion.curve,
          switchOutCurve: Curves.easeIn,
          child: KeyedSubtree(
            key: ValueKey(selectedIndex),
            child: pages[selectedIndex],
          ),
        ),
      ),
      bottomNavigationBar: FloatingNavBar(
        selectedIndex: selectedIndex,
        onTap: changeTab,
      ),
    );
  }
}
