import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/pages/onboarding_three.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';
import 'package:gharmanager_advance/theme/app_motion.dart';

class OnboardingTwo extends StatelessWidget {
  const OnboardingTwo({super.key});

  // Go to the next page
  void goToNext(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const OnboardingThree()),
    );
  }

  // One page dot. The current page is a long blue pill.
  Widget dot(BuildContext context, bool active) {
    // The dot of this page grows from a small dot into a long blue pill
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 8, end: active ? 24 : 8),
      duration: AppMotion.reduced(context) ? Duration.zero : AppMotion.card,
      curve: AppMotion.curve,
      builder: (context, width, child) {
        return Container(
          width: width,
          height: 8,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: active ? context.colors.primary : context.colors.border,
            borderRadius: BorderRadius.circular(4),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.pagePadding),
          child: Column(
            children: [
              // White picture panel
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    // Soft fade from white to light blue, so the panel is not flat
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [context.colors.card, context.colors.lightBlue],
                    ),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: context.colors.border),
                    boxShadow: AppSizes.cardShadow,
                  ),
                  child: Center(
                    child: FadeSlideIn(
                      delay: const Duration(milliseconds: 100),
                      child: Container(
                        width: 160,
                        height: 160,
                        decoration: BoxDecoration(
                          color: context.colors.lightBlue,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.calendar_month_rounded,
                          size: 72,
                          color: context.colors.primary,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // Title
              FadeSlideIn(
                delay: const Duration(milliseconds: 180),
                child: Text(
                  "Manage Bookings",
                  style: context.text.heading,
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 12),

              // Description
              FadeSlideIn(
                delay: const Duration(milliseconds: 260),
                child: Text(
                  "Check if your stay is pending, confirmed or completed, and cancel a booking when needed.",
                  textAlign: TextAlign.center,
                  style: context.text.body.copyWith(
                    color: context.colors.textSecondary,
                    height: 1.5,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Page dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  dot(context, false),
                  dot(context, true),
                  dot(context, false),
                ],
              ),

              const SizedBox(height: 32),

              // Next button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    goToNext(context);
                  },
                  child: const Text("Next"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
