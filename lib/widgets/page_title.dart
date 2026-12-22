import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';

// Big title with a small line under it, like "My Bookings"
class PageTitle extends StatelessWidget {
  final String title;
  final String subtitle;

  const PageTitle({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.heading),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: AppTextStyles.body.copyWith(
              color: AppTextStyles.caption.color,
            ),
          ),
        ],
      ),
    );
  }
}
