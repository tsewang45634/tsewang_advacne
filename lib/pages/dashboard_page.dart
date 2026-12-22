import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:gharmanager_advance/widgets/page_title.dart';

// Placeholder for Hotel Owner and Admin.
// Their real screens come in the next steps.
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppHeader(),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSizes.pagePadding,
                8,
                AppSizes.pagePadding,
                AppSizes.pagePadding,
              ),
              child: Column(
                children: [
                  PageTitle(
                    title: "Dashboard",
                    subtitle: "${currentUser?.role} area",
                  ),

                  // "Coming soon" card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(32),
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
                            Icons.dashboard_outlined,
                            size: 36,
                            color: context.colors.primary,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text("Coming soon", style: context.text.section),
                        const SizedBox(height: 6),
                        Text(
                          "The ${currentUser?.role} screens will be added in the next step.",
                          textAlign: TextAlign.center,
                          style: context.text.body.copyWith(
                            color: context.colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
