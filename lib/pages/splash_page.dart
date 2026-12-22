import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/pages/onboarding_one.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_motion.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

// SingleTickerProviderStateMixin gives the AnimationController its "clock"
class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  // Plays the splash animation once (0.9 seconds)
  late AnimationController controller;

  // Logo: fades in and grows from 85% to 100%
  late Animation<double> logoFade;
  late Animation<double> logoScale;

  // Name and tagline: fade in a little after the logo
  late Animation<double> textFade;

  // Get Started button: fades in last
  late Animation<double> buttonFade;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(vsync: this, duration: AppMotion.splash);

    logoFade = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
    );
    logoScale = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(
        parent: controller,
        curve: const Interval(0.0, 0.7, curve: AppMotion.curve),
      ),
    );
    textFade = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.3, 0.85, curve: Curves.easeOut),
    );
    buttonFade = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.6, 1.0, curve: Curves.easeOut),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Less motion asked for: show everything straight away
    if (AppMotion.reduced(context)) {
      controller.value = 1;
    } else if (!controller.isAnimating && controller.value == 0) {
      controller.forward();
    }
  }

  @override
  void dispose() {
    // Always free the controller when the page closes
    controller.dispose();
    super.dispose();
  }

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
      backgroundColor: context.colors.navy,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.pagePadding),
          child: Column(
            children: [
              const Spacer(),

              // App logo: white tile with a blue home icon
              FadeTransition(
                opacity: logoFade,
                child: ScaleTransition(
                  scale: logoScale,
                  child: Container(
                    width: 96,
                    height: 96,
                    decoration: BoxDecoration(
                      color: context.colors.onNavy,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: Icon(
                      Icons.home_rounded,
                      size: 52,
                      color: context.colors.primary,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // App name and tagline
              FadeTransition(
                opacity: textFade,
                child: Column(
                  children: [
                    // App name
                    Text(
                      "Ghar Manager",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: context.colors.onPrimary,
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Tagline
                    Text(
                      "Book and manage hotels in Nepal",
                      style: TextStyle(
                        fontSize: 16,
                        color: context.colors.onNavyMuted,
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // Get started button: white with blue text
              FadeTransition(
                opacity: buttonFade,
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      goToOnboarding(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: context.colors.onNavy,
                      foregroundColor: context.colors.onNavyText,
                    ),
                    child: const Text(
                      "Get Started",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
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
