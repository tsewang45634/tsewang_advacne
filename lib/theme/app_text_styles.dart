import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';

// All text styles in one place, so every screen uses the same sizes.
//
// The colours change with Light/Dark Mode, so a screen gets the styles with:
//
//     AppTextStyles text = AppTextStyles.of(context);
//     ... style: text.caption ...
//
// (or the short form: context.text.caption)
class AppTextStyles {
  final AppColors colors;

  const AppTextStyles(this.colors);

  static AppTextStyles of(BuildContext context) {
    return AppTextStyles(AppColors.of(context));
  }

  // Big page title, like "Your trips"
  TextStyle get heading => TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.bold,
    height: 1.2,
    letterSpacing: -0.3,
    color: colors.textPrimary,
  );

  // Section title, like "Saved hotels"
  TextStyle get section => TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: colors.textPrimary,
  );

  // Hotel name on a card
  TextStyle get cardTitle => TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: colors.textPrimary,
  );

  // Normal text
  TextStyle get body =>
      TextStyle(fontSize: 14, height: 1.4, color: colors.textPrimary);

  // Small grey text: details, labels, dates
  TextStyle get caption =>
      TextStyle(fontSize: 12, height: 1.35, color: colors.textSecondary);

  // Price, like "Rs 3,500"
  TextStyle get price => TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: colors.primary,
  );

  // Text on buttons
  static const TextStyle button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );
}

// Short form: context.text.caption
extension AppTextStylesContext on BuildContext {
  AppTextStyles get text => AppTextStyles.of(this);
}
