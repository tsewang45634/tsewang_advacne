import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';

// A "Liquid Glass" box: see-through, a light shine at the top-left,
// a thin light border and a soft shadow.
//
// blur = true  -> the things behind the box are blurred (real glass).
//                 This costs more work for the phone, so it is used
//                 only in a few places.
// blur = false -> same look without the blur (fast, good for lists).
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final bool blur;
  final bool circle;

  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.radius = AppSizes.cardRadius,
    this.blur = false,
    this.circle = false,
  });

  @override
  Widget build(BuildContext context) {
    AppColors colors = context.colors;
    BorderRadius corners = BorderRadius.circular(radius);

    Widget glass = Container(
      padding: padding,
      decoration: BoxDecoration(
        // The shine: lighter at the top-left, more see-through below
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [colors.glassHighlight, colors.glassFill],
        ),
        shape: circle ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: circle ? null : corners,
        border: Border.all(color: colors.glassBorder),
      ),
      child: child,
    );

    if (blur) {
      glass = BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: glass,
      );
    }

    // Cut the blur to the shape of the box, and add the soft shadow
    return Container(
      decoration: BoxDecoration(
        shape: circle ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: circle ? null : corners,
        boxShadow: [
          BoxShadow(
            color: colors.glassShadow,
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: circle
          ? ClipOval(child: glass)
          : ClipRRect(borderRadius: corners, child: glass),
    );
  }
}

// Open a pop-up with a blurred, slightly dark background behind it.
// It works like Flutter's showDialog.
Future<T?> showGlassDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
}) {
  return showDialog<T>(
    context: context,
    barrierColor: context.colors.scrim,
    builder: (context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: builder(context),
      );
    },
  );
}
