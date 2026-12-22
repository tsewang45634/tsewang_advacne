import 'package:material_ui/material_ui.dart';

// All the colours of the app in one place.
// If I want to change a colour, I only change it here.
class AppColors {
  // ---------- Main palette ----------
  static const Color primary = Color(0xFF4169E1); // buttons, links, prices
  static const Color navy = Color(0xFF172B4D); // next-stay card, splash
  static const Color lightBlue = Color(0xFFEAF0FA); // icon boxes, selected chip
  static const Color background = Color(0xFFF5F6F8); // screen background
  static const Color card = Color(0xFFFFFFFF); // cards, inputs, nav bar
  static const Color textPrimary = Color(0xFF172033); // titles, main text
  static const Color textSecondary = Color(0xFF7A8494); // descriptions, labels
  static const Color border = Color(0xFFE6EAF0); // borders, dividers
  static const Color heart = Color(0xFFE74C5B); // favourite heart, errors
  static const Color imageTop = Color(0xFFEAF0FA); // hotel image placeholder
  static const Color imageBottom = Color(0xFFCFDCF5); // hotel image placeholder

  // ---------- Status badges (soft background + strong text) ----------
  static const Color confirmedBg = Color(0xFFE6F6EC);
  static const Color confirmedText = Color(0xFF1E8E4E);

  static const Color pendingBg = Color(0xFFFFF4E0);
  static const Color pendingText = Color(0xFFB7791F);

  static const Color completedBg = Color(0xFFEAF0FA);
  static const Color completedText = Color(0xFF4169E1);

  static const Color cancelledBg = Color(0xFFF1F2F4);
  static const Color cancelledText = Color(0xFF7A8494);

  static const Color activeBg = Color(0xFFE6F6EC);
  static const Color activeText = Color(0xFF1E8E4E);

  static const Color suspendedBg = Color(0xFFFDECEE);
  static const Color suspendedText = Color(0xFFC93C4B);

  // ---------- Old names ----------
  // The screens still use these names. They now point to the new palette.
  // They will be removed when each screen is redesigned (Stages 3 and 4).
  static const Color darkBlue = navy;
  static const Color logoBlue = primary;
  static const Color buttonBlue = primary;
  static const Color iconBox = lightBlue;
  static const Color cardColor = card;
  static const Color cardBorder = border;
  static const Color searchColor = card;

  // Old solid status colours (white text on top). Replaced in Stage 3.
  static const Color completed = Color(0xFF8E8AD6);
  static const Color confirmed = Color(0xFF9FCBA5);
  static const Color pending = Color(0xFFB9646F);
  static const Color cancelled = Color(0xFFBDBDBD);
}
