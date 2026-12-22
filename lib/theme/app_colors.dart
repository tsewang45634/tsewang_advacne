import 'package:material_ui/material_ui.dart';

// All the colours of the app in one place.
//
// There are two sets: AppColors.light and AppColors.dark.
// A screen gets the right set for the current theme with:
//
//     AppColors colors = AppColors.of(context);
//     ... color: colors.primary ...
//
// (or the short form: context.colors.primary)
//
// It is a ThemeExtension, so it lives inside the app's ThemeData.
// When the user switches Light/Dark, Flutter redraws every screen
// and fades the colours smoothly (that is what lerp() is for).
class AppColors extends ThemeExtension<AppColors> {
  final Color primary; // buttons, links, prices
  final Color navy; // strong cards: next stay, splash, reports
  final Color onNavy; // light buttons and tiles on top of navy
  final Color onNavyText; // text on those light buttons
  final Color secondary; // second blue for small details
  final Color lightBlue; // soft blue: icon boxes, chips
  final Color background; // screen background
  final Color card; // cards, inputs, nav bar
  final Color surface; // second surface: inner boxes
  final Color textPrimary; // titles, main text
  final Color textSecondary; // descriptions, labels
  final Color border; // borders, dividers
  final Color gold; // premium details (used only a little)

  // ---------- Liquid Glass ----------
  final Color glassFill; // glass: see-through fill
  final Color glassHighlight; // glass: light shine at the top-left
  final Color glassBorder; // glass: thin light border
  final Color glassShadow; // glass: soft shadow under glass

  final Color heart; // favourite heart, errors
  final Color imageTop; // hotel picture placeholder
  final Color imageBottom; // hotel picture placeholder

  // ---------- Status badges (soft background + strong text) ----------
  final Color confirmedBg;
  final Color confirmedText;
  final Color pendingBg;
  final Color pendingText;
  final Color completedBg;
  final Color completedText;
  final Color cancelledBg;
  final Color cancelledText;
  final Color activeBg;
  final Color activeText;
  final Color suspendedBg;
  final Color suspendedText;

  // Fixed colours that are the same in Light and Dark
  Color get onPrimary => Colors.white; // text and icons on blue or navy
  Color get onNavyMuted => onNavy.withValues(alpha: 0.72); // soft text on navy
  Color get scrim => Colors.black.withValues(alpha: 0.25); // behind pop-ups

  const AppColors({
    required this.primary,
    required this.navy,
    required this.onNavy,
    required this.onNavyText,
    required this.secondary,
    required this.lightBlue,
    required this.background,
    required this.card,
    required this.surface,
    required this.textPrimary,
    required this.textSecondary,
    required this.border,
    required this.gold,
    required this.glassFill,
    required this.glassHighlight,
    required this.glassBorder,
    required this.glassShadow,
    required this.heart,
    required this.imageTop,
    required this.imageBottom,
    required this.confirmedBg,
    required this.confirmedText,
    required this.pendingBg,
    required this.pendingText,
    required this.completedBg,
    required this.completedText,
    required this.cancelledBg,
    required this.cancelledText,
    required this.activeBg,
    required this.activeText,
    required this.suspendedBg,
    required this.suspendedText,
  });

  // ---------- Light Mode (default) ----------
  static const AppColors light = AppColors(
    primary: Color(0xFF4169E1),
    navy: Color(0xFF172B4D),
    onNavy: Color(0xFFFFFFFF),
    onNavyText: Color(0xFF172B4D),
    secondary: Color(0xFF6B8DE3),
    lightBlue: Color(0xFFEAF0FA),
    background: Color(0xFFF7F8FC),
    card: Color(0xFFFFFFFF),
    surface: Color(0xFFF1F3F8),
    textPrimary: Color(0xFF172033),
    textSecondary: Color(0xFF7A8494),
    border: Color(0xFFE6EAF0),
    gold: Color(0xFFD6B779),
    glassFill: Color(0xB3FFFFFF),
    glassHighlight: Color(0xE6FFFFFF),
    glassBorder: Color(0xCCFFFFFF),
    glassShadow: Color(0x144169E1),
    heart: Color(0xFFE74C5B),
    imageTop: Color(0xFFEAF0FA),
    imageBottom: Color(0xFFCFDCF5),
    confirmedBg: Color(0xFFE6F6EC),
    confirmedText: Color(0xFF1E8E4E),
    pendingBg: Color(0xFFFFF4E0),
    pendingText: Color(0xFFB7791F),
    completedBg: Color(0xFFEAF0FA),
    completedText: Color(0xFF4169E1),
    cancelledBg: Color(0xFFF1F2F4),
    cancelledText: Color(0xFF7A8494),
    activeBg: Color(0xFFE6F6EC),
    activeText: Color(0xFF1E8E4E),
    suspendedBg: Color(0xFFFDECEE),
    suspendedText: Color(0xFFC93C4B),
  );

  // ---------- Dark Mode ----------
  static const AppColors dark = AppColors(
    primary: Color(0xFF6B8DE3),
    navy: Color(0xFF22345A),
    onNavy: Color(0xFFF5F7FA),
    onNavyText: Color(0xFF172B4D),
    secondary: Color(0xFF8FA9EC),
    lightBlue: Color(0xFF243247),
    background: Color(0xFF101827),
    card: Color(0xFF1B2638),
    surface: Color(0xFF243247),
    textPrimary: Color(0xFFF5F7FA),
    textSecondary: Color(0xFFAAB5C5),
    border: Color(0xFF344258),
    gold: Color(0xFFD6B779),
    glassFill: Color(0x991B2638),
    glassHighlight: Color(0x26FFFFFF),
    glassBorder: Color(0x1FFFFFFF),
    glassShadow: Color(0x40000000),
    heart: Color(0xFFF2707D),
    imageTop: Color(0xFF2A3A55),
    imageBottom: Color(0xFF1E2B42),
    confirmedBg: Color(0xFF163A2A),
    confirmedText: Color(0xFF4ADE80),
    pendingBg: Color(0xFF3D3018),
    pendingText: Color(0xFFF5C26B),
    completedBg: Color(0xFF1F2E4D),
    completedText: Color(0xFF8FA9EC),
    cancelledBg: Color(0xFF2A3446),
    cancelledText: Color(0xFFAAB5C5),
    activeBg: Color(0xFF163A2A),
    activeText: Color(0xFF4ADE80),
    suspendedBg: Color(0xFF43202A),
    suspendedText: Color(0xFFF2707D),
  );

  // Get the colours of the current theme
  static AppColors of(BuildContext context) {
    return Theme.of(context).extension<AppColors>() ?? light;
  }

  // Flutter needs these two functions for a ThemeExtension.
  @override
  AppColors copyWith() => this;

  // Mix two colour sets. t = 0 -> this set, t = 1 -> the other set.
  // Flutter uses it to fade smoothly from Light to Dark.
  @override
  AppColors lerp(AppColors? other, double t) {
    if (other == null) return this;
    return AppColors(
      primary: Color.lerp(primary, other.primary, t)!,
      navy: Color.lerp(navy, other.navy, t)!,
      onNavy: Color.lerp(onNavy, other.onNavy, t)!,
      onNavyText: Color.lerp(onNavyText, other.onNavyText, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      lightBlue: Color.lerp(lightBlue, other.lightBlue, t)!,
      background: Color.lerp(background, other.background, t)!,
      card: Color.lerp(card, other.card, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      border: Color.lerp(border, other.border, t)!,
      gold: Color.lerp(gold, other.gold, t)!,
      glassFill: Color.lerp(glassFill, other.glassFill, t)!,
      glassHighlight: Color.lerp(glassHighlight, other.glassHighlight, t)!,
      glassBorder: Color.lerp(glassBorder, other.glassBorder, t)!,
      glassShadow: Color.lerp(glassShadow, other.glassShadow, t)!,
      heart: Color.lerp(heart, other.heart, t)!,
      imageTop: Color.lerp(imageTop, other.imageTop, t)!,
      imageBottom: Color.lerp(imageBottom, other.imageBottom, t)!,
      confirmedBg: Color.lerp(confirmedBg, other.confirmedBg, t)!,
      confirmedText: Color.lerp(confirmedText, other.confirmedText, t)!,
      pendingBg: Color.lerp(pendingBg, other.pendingBg, t)!,
      pendingText: Color.lerp(pendingText, other.pendingText, t)!,
      completedBg: Color.lerp(completedBg, other.completedBg, t)!,
      completedText: Color.lerp(completedText, other.completedText, t)!,
      cancelledBg: Color.lerp(cancelledBg, other.cancelledBg, t)!,
      cancelledText: Color.lerp(cancelledText, other.cancelledText, t)!,
      activeBg: Color.lerp(activeBg, other.activeBg, t)!,
      activeText: Color.lerp(activeText, other.activeText, t)!,
      suspendedBg: Color.lerp(suspendedBg, other.suspendedBg, t)!,
      suspendedText: Color.lerp(suspendedText, other.suspendedText, t)!,
    );
  }
}

// Short form: context.colors.primary
extension AppColorsContext on BuildContext {
  AppColors get colors => AppColors.of(this);
}
