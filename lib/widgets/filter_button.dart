import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_motion.dart';

// One round filter button, like "All" or "Pending".
// The selected one is blue, the others are white.
class FilterButton extends StatelessWidget {
  final String text;
  final bool selected;
  final VoidCallback onTap;

  const FilterButton({
    super.key,
    required this.text,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: onTap,
        child: PressScale(
          // The colour changes smoothly when it is picked
          child: AnimatedContainer(
            duration: AppMotion.small,
            curve: Curves.easeInOut,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            decoration: BoxDecoration(
              color: selected ? context.colors.primary : context.colors.card,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: selected
                    ? context.colors.primary
                    : context.colors.border,
              ),
            ),
            child: Text(
              text,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: selected
                    ? context.colors.onPrimary
                    : context.colors.textPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
