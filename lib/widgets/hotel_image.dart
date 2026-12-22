import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';

// A placeholder for a hotel photo.
// The demo data has no photos, so it shows a soft blue block with a
// hotel icon. Later a real photo can be shown here instead.
class HotelImage extends StatelessWidget {
  final double width;
  final double height;
  final double radius;
  final double iconSize;

  const HotelImage({
    super.key,
    this.width = double.infinity,
    required this.height,
    this.radius = 16,
    this.iconSize = 40,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [context.colors.imageTop, context.colors.imageBottom],
        ),
      ),
      child: Icon(
        Icons.apartment_rounded,
        size: iconSize,
        color: context.colors.primary.withValues(alpha: 0.55),
      ),
    );
  }
}
