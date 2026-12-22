import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/pages/admin/admin_overview_page.dart';
import 'package:gharmanager_advance/pages/admin/admin_hotels_page.dart';
import 'package:gharmanager_advance/pages/admin/admin_approvals_page.dart';
import 'package:gharmanager_advance/pages/admin/admin_reports_page.dart';
import 'package:gharmanager_advance/viewmodels/admin_view_model.dart';
import 'package:gharmanager_advance/widgets/floating_nav_bar.dart';
import 'package:gharmanager_advance/theme/app_motion.dart';

// The main screen for the admin.
// It has 4 tabs at the bottom: Overview, Hotels, Approvals, Reports.
class AdminShell extends StatefulWidget {
  const AdminShell({super.key});

  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  int selectedIndex = 0;

  // One ViewModel for all admin screens
  final viewModel = AdminViewModel();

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
      AdminOverviewPage(
        viewModel: viewModel,
        onOpenApprovals: () => changeTab(2),
      ),
      AdminHotelsPage(viewModel: viewModel),
      AdminApprovalsPage(viewModel: viewModel),
      AdminReportsPage(viewModel: viewModel),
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
        icons: const [
          Icons.dashboard_rounded,
          Icons.apartment_rounded,
          Icons.task_alt_rounded,
          Icons.bar_chart_rounded,
        ],
        labels: const ["Overview", "Hotels", "Approvals", "Reports"],
      ),
    );
  }
}
