import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:gharmanager_advance/widgets/page_title.dart';

// Hotel owner Calendar. The real calendar comes in a later step.
class OwnerCalendarPage extends StatelessWidget {
  const OwnerCalendarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageWithHeader(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSizes.pagePadding,
          AppSizes.headerSpace,
          AppSizes.pagePadding,
          AppSizes.navSpace,
        ),
        children: [
          const PageTitle(
            title: "Calendar",
            subtitle: "See which rooms are booked each day",
          ),
          Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: context.colors.card,
              borderRadius: BorderRadius.circular(AppSizes.cardRadius),
              border: Border.all(color: context.colors.border),
              boxShadow: AppSizes.cardShadow,
            ),
            child: Column(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: context.colors.lightBlue,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.calendar_month_rounded,
                    size: 34,
                    color: context.colors.primary,
                  ),
                ),
                const SizedBox(height: 16),
                Text("Coming soon", style: context.text.section),
                const SizedBox(height: 6),
                Text(
                  "The booking calendar will be added in a later step.",
                  textAlign: TextAlign.center,
                  style: context.text.caption,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
