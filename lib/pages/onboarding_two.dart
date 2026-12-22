import 'package:gharmanager_advance/pages/onboarding_three.dart';
import 'package:material_ui/material_ui.dart';


class OnboardingTwo extends StatelessWidget {
  const OnboardingTwo({super.key});

  // Go to the next page
  void goToNext(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const OnboardingThree(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Picture icon
            const Card(
              color: Color(0xFFC5D7F0),
              child: Padding(
                padding: EdgeInsets.all(40),
                child: Icon(
                  Icons.calendar_month_outlined,
                  size: 100,
                  color: Color(0xFF456990),
                ),
              ),
            ),

            const SizedBox(height: 40),

            // Title
            const Text(
              "Manage Bookings",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF456990),
              ),
            ),

            const SizedBox(height: 15),

            // Description
            const Text(
              "Check if your stay is pending, confirmed or completed, and cancel a booking when needed.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 30),

            // Page number
            const Text(
              "2 / 3",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            // Next button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  goToNext(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3A56E5),
                  foregroundColor: Colors.white,
                ),
                child: const Text("Next"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
