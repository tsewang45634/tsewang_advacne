import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';

// The floating Liquid Glass bottom bar.
// Guest: Home, Bookings, Saved, Profile.
// Hotel owner: Overview, Rooms, Calendar, Bookings.
// Admin: Overview, Hotels, Approvals, Reports.
//
// The page scrolls behind the bar and is blurred (BackdropFilter).
// The selected tab is a blue pill with its label. The pill grows,
// the icon grows a little and the label fades in when a tab is picked.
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
    AppColors colors = context.colors;
    BorderRadius capsule = BorderRadius.circular(28);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: Container(
          // Soft shadow under the floating bar
          decoration: BoxDecoration(
            borderRadius: capsule,
            boxShadow: [
              BoxShadow(
                color: colors.glassShadow,
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: capsule,
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: capsule,
                  // Glass: shine at the top, see-through below
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [colors.glassHighlight, colors.glassFill],
                  ),
                  border: Border.all(color: colors.glassBorder),
                ),
                child: Row(
                  children: [
                    for (int i = 0; i < icons.length; i++)
                      navItem(context, i, icons[i], labels[i]),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // One tab
  Widget navItem(BuildContext context, int index, IconData icon, String label) {
    AppColors colors = context.colors;
    bool selected = index == selectedIndex;
    bool dark = Theme.of(context).brightness == Brightness.dark;
    const Duration time = Duration(milliseconds: 250);

    // The selected tab is wider, so its label fits
    return Expanded(
      flex: selected ? 2 : 1,
      child: Semantics(
        button: true,
        selected: selected,
        label: label,
        child: GestureDetector(
          onTap: () => onTap(index),
          behavior: HitTestBehavior.opaque,
          child: AnimatedContainer(
            duration: time,
            curve: Curves.easeOutCubic,
            height: 48,
            decoration: BoxDecoration(
              color: selected ? colors.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
              // In Dark Mode the selected pill gets a thin gold line
              border: Border.all(
                color: selected && dark
                    ? colors.gold.withValues(alpha: 0.5)
                    : Colors.transparent,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedScale(
                  scale: selected ? 1.08 : 1.0,
                  duration: time,
                  curve: Curves.easeOutCubic,
                  child: Icon(
                    icon,
                    size: AppSizes.navIconSize,
                    color: selected
                        ? context.colors.onPrimary
                        : colors.textSecondary,
                  ),
                ),
                if (selected) ...[
                  const SizedBox(width: 6),
                  Flexible(
                    child: TweenAnimationBuilder<double>(
                      // The label fades in
                      tween: Tween(begin: 0, end: 1),
                      duration: time,
                      curve: Curves.easeOut,
                      builder: (context, value, child) {
                        return Opacity(opacity: value, child: child);
                      },
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: context.colors.onPrimary,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
