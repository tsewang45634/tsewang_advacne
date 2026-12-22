import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';
import 'package:gharmanager_advance/widgets/theme_mode_selector.dart';

// The top bar on every screen: logo, app name, user,
// the sun/moon (theme) button and the bell icon
class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    String role = currentUser?.role ?? "";
    String name = currentUser?.name ?? "";

    // Liquid Glass: the page scrolls behind the header and is blurred
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          decoration: BoxDecoration(
            color: context.colors.background.withValues(alpha: 0.72),
            border: Border(
              bottom: BorderSide(color: context.colors.glassBorder),
            ),
          ),
          padding: const EdgeInsets.fromLTRB(
            AppSizes.pagePadding,
            12,
            AppSizes.pagePadding,
            12,
          ),
          child: Row(
            children: [
              // Logo
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: context.colors.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.home_rounded,
                  color: context.colors.onPrimary,
                ),
              ),

              const SizedBox(width: 12),

              // App name and user
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Ghar Manager",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: context.colors.textPrimary,
                      ),
                    ),
                    Text(
                      "$role · $name",
                      style: context.text.caption,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              // Sun/moon button: opens Light / Dark / System
              roundButton(
                context,
                Theme.of(context).brightness == Brightness.dark
                    ? Icons.dark_mode_rounded
                    : Icons.light_mode_rounded,
                () => showThemeSheet(context),
              ),

              const SizedBox(width: 8),

              // Bell icon in a round button
              roundButton(context, Icons.notifications_none_rounded, null),
            ],
          ),
        ),
      ),
    );
  }

  // A round button with one icon
  Widget roundButton(BuildContext context, IconData icon, VoidCallback? onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: context.colors.card,
          shape: BoxShape.circle,
          border: Border.all(color: context.colors.border),
          boxShadow: AppSizes.cardShadow,
        ),
        child: Icon(icon, color: context.colors.textPrimary, size: 22),
      ),
    );
  }
}

// A page with the glass header on top.
// The page content (child) fills the whole screen and scrolls
// behind the header. The content needs AppSizes.headerSpace at the top.
class PageWithHeader extends StatelessWidget {
  final Widget child;

  const PageWithHeader({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(child: child),
        // Not const, so the header shows a new name after Profile is saved
        // ignore: prefer_const_constructors
        Positioned(top: 0, left: 0, right: 0, child: AppHeader()),
      ],
    );
  }
}
