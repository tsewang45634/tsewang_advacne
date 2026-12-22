import 'package:gharmanager_advance/pages/onboarding_one.dart';
import 'package:material_ui/material_ui.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  // Go to the first onboarding page
  void goToOnboarding(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const OnboardingOne(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF456990),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // App logo
            const Card(
              color: Color(0xFF527AAB),
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Icon(
                  Icons.home_outlined,
                  size: 60,
                  color: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // App name
            const Text(
              "Ghar Manager",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 10),

            // Tagline
            const Text(
              "Book and manage hotels in Nepal",
              style: TextStyle(
                fontSize: 16,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 60),

            // Get started button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  goToOnboarding(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3A56E5),
                  foregroundColor: Colors.white,
                ),
                child: const Text("Get Started"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
