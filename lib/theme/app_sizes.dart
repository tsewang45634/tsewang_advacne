import 'package:material_ui/material_ui.dart';

// All spacing, corner and shadow values in one place.
class AppSizes {
  // Spacing
  static const double pagePadding = 20;

  // Space at the top of a page for the glass header,
  // and at the bottom for the floating bottom bar.
  // The page content scrolls behind both of them.
  static const double headerSpace = 80;
  static const double navSpace = 104;
  static const double sectionGap = 24;
  static const double cardGap = 16;

  // Round corners
  static const double cardRadius = 20;
  static const double imageRadius = 16;
  static const double buttonRadius = 14;
  static const double inputRadius = 14;

  // Heights
  static const double buttonHeight = 52;
  static const double inputHeight = 52;

  // Icons
  static const double iconSize = 20;
  static const double navIconSize = 24;

  // Soft shadow under cards (black, 6% visible)
  static const List<BoxShadow> cardShadow = [
    BoxShadow(color: Color(0x0F000000), blurRadius: 16, offset: Offset(0, 4)),
  ];
}
