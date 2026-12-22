import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';
import 'package:gharmanager_advance/theme/theme_controller.dart';

// Three buttons side by side: Light, Dark, System.
// The selected one is blue. Tapping one changes the theme of the whole app.
class ThemeModeSelector extends StatelessWidget {
  const ThemeModeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    // Draw again when the theme choice changes
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeController,
      builder: (context, mode, child) {
        return Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: context.colors.surface,
            borderRadius: BorderRadius.circular(AppSizes.buttonRadius),
            border: Border.all(color: context.colors.border),
          ),
          child: Row(
            children: [
              option(
                context,
                mode,
                ThemeMode.light,
                Icons.light_mode_rounded,
                "Light",
              ),
              option(
                context,
                mode,
                ThemeMode.dark,
                Icons.dark_mode_rounded,
                "Dark",
              ),
              option(
                context,
                mode,
                ThemeMode.system,
                Icons.phone_iphone_rounded,
                "System",
              ),
            ],
          ),
        );
      },
    );
  }

  // One of the three buttons
  Widget option(
    BuildContext context,
    ThemeMode current,
    ThemeMode mode,
    IconData icon,
    String label,
  ) {
    bool selected = current == mode;

    return Expanded(
      child: GestureDetector(
        onTap: () => themeController.setMode(mode),
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          height: 44,
          decoration: BoxDecoration(
            color: selected ? context.colors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 18,
                color: selected
                    ? context.colors.onPrimary
                    : context.colors.textSecondary,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: selected
                        ? context.colors.onPrimary
                        : context.colors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// The small sheet that opens from the sun/moon button in the header
void showThemeSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSizes.pagePadding,
            0,
            AppSizes.pagePadding,
            AppSizes.pagePadding,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Appearance", style: context.text.section),
              const SizedBox(height: 4),
              Text(
                "System follows your phone's setting",
                style: context.text.caption,
              ),
              const SizedBox(height: 16),
              const ThemeModeSelector(),
            ],
          ),
        ),
      );
    },
  );
}
