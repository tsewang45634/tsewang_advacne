import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/widgets/glass_card.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';
import 'package:gharmanager_advance/theme/app_motion.dart';

// A white box with a small coloured dot, a label, a big value and a note.
// Used on the owner dashboard, for example "Available 2 · 40%".
class StatBox extends StatelessWidget {
  final String label;
  final String value;
  final String note;
  final Color dotColor;

  const StatBox({
    super.key,
    required this.label,
    required this.value,
    required this.note,
    required this.dotColor,
  });

  @override
  Widget build(BuildContext context) {
    // The card fades in and slides up a little when it appears
    return FadeSlideIn(child: cardBody(context));
  }

  Widget cardBody(BuildContext context) {
    // Glass look without blur (dashboard information card)
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: context.text.caption,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: dotColor,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          // FittedBox makes a long value smaller instead of cutting it
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: context.colors.textPrimary,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            note,
            style: context.text.caption,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
