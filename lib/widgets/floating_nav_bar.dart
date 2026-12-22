import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';

// The floating bottom bar. Guest: Home, Bookings, Saved, Profile.
// Hotel owner: Overview, Rooms, Calendar, Bookings.
// The selected tab is a blue pill with icon and label.
class FloatingNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  // The icons and labels of the 4 tabs.
  // If they are not given, the guest tabs are used.
  final List<IconData> icons;
  final List<String> labels;

  const FloatingNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
    this.icons = const [
      Icons.home_rounded,
      Icons.calendar_month_rounded,
      Icons.favorite_rounded,
      Icons.person_rounded,
    ],
    this.labels = const ["Home", "Bookings", "Saved", "Profile"],
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.border),
          boxShadow: AppSizes.cardShadow,
        ),
        child: Row(
          children: [
            for (int i = 0; i < icons.length; i++)
              navItem(i, icons[i], labels[i]),
          ],
        ),
      ),
    );
  }

  // One tab
  Widget navItem(int index, IconData icon, String label) {
    bool selected = index == selectedIndex;

    // The selected tab is wider, so its label fits
    return Expanded(
      flex: selected ? 2 : 1,
      child: GestureDetector(
        onTap: () => onTap(index),
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 48,
          decoration: BoxDecoration(
            color: selected ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: AppSizes.navIconSize,
                color: selected ? Colors.white : AppColors.textSecondary,
              ),
              if (selected) ...[
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
