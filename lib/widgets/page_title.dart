import 'package:material_ui/material_ui.dart';

// Big title with a small line under it, like "My Bookings"
class PageTitle extends StatelessWidget {
  final String title;
  final String subtitle;

  const PageTitle({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        Text(subtitle, style: const TextStyle(fontSize: 13)),
        const SizedBox(height: 16),
      ],
    );
  }
}
