import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/pages/onboarding_one.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  // Go to the first onboarding page
  void goToOnboarding(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const OnboardingOne()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.navy,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.pagePadding),
          child: Column(
            children: [
              const Spacer(),

              // App logo: white tile with a blue home icon
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: const Icon(
                  Icons.home_rounded,
                  size: 52,
                  color: AppColors.primary,
                ),
              ),

              const SizedBox(height: 24),

              // App name
              const Text(
                "Ghar Manager",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 8),

              // Tagline
              const Text(
                "Book and manage hotels in Nepal",
                style: TextStyle(fontSize: 16, color: Colors.white70),
              ),

              const Spacer(),

              // Get started button: white with blue text
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    goToOnboarding(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.card,
                    foregroundColor: AppColors.primary,
                  ),
                  child: const Text(
                    "Get Started",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
