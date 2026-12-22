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
    return Column(
      children: [
        const AppHeader(),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSizes.pagePadding,
              8,
              AppSizes.pagePadding,
              AppSizes.pagePadding,
            ),
            children: [
              const PageTitle(
                title: "Calendar",
                subtitle: "See which rooms are booked each day",
              ),
              Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(AppSizes.cardRadius),
                  border: Border.all(color: AppColors.border),
                  boxShadow: AppSizes.cardShadow,
                ),
                child: Column(
                  children: [
                    Container(
                      width: 72,
                      height: 72,
                      decoration: const BoxDecoration(
                        color: AppColors.lightBlue,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.calendar_month_rounded,
                        size: 34,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text("Coming soon", style: AppTextStyles.section),
                    const SizedBox(height: 6),
                    const Text(
                      "The booking calendar will be added in a later step.",
                      textAlign: TextAlign.center,
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
