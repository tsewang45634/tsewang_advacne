import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/models/signup_model.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:gharmanager_advance/widgets/page_title.dart';
import 'package:material_ui/material_ui.dart';


// Guest Profile: change name, phone, email and payment method
class GuestProfilePage extends StatefulWidget {
  const GuestProfilePage({super.key});

  @override
  State<GuestProfilePage> createState() => _GuestProfilePageState();
}

class _GuestProfilePageState extends State<GuestProfilePage> {
  final formKey = GlobalKey<FormState>();
  final signupModel = SignupModel(); // I reuse the same checks as signup

  // Fill the boxes with the user's current details
  final nameController = TextEditingController(text: currentUser?.name);
  final phoneController = TextEditingController(text: currentUser?.phone);
  final emailController = TextEditingController(text: currentUser?.email);
  final paymentController =
      TextEditingController(text: currentUser?.paymentMethod);

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    paymentController.dispose();
    super.dispose();
  }

  // Save the new details
  void saveChanges() {
    if (!formKey.currentState!.validate()) return;

    setState(() {
      currentUser!.name = nameController.text;
      currentUser!.phone = phoneController.text;
      currentUser!.email = emailController.text;
      currentUser!.paymentMethod = paymentController.text;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Profile saved")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Not const, so the header shows the new name after saving
        // ignore: prefer_const_constructors
        AppHeader(),
        const Divider(height: 1),
        Expanded(
          child: Form(
            key: formKey,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const PageTitle(
                  title: "Profile",
                  subtitle: "Keep your details up to date",
                ),
                profileField("Full name", nameController, signupModel.validateInput),
                profileField("Phone", phoneController, signupModel.validateInput),
                profileField("Email", emailController, signupModel.validateEmail),
                profileField(
                  "Payment method",
                  paymentController,
                  signupModel.validateInput,
                ),
                const SizedBox(height: 30),
                SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    onPressed: saveChanges,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.buttonBlue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      "Save Changes",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // One label with one text box under it
  Widget profileField(
    String label,
    TextEditingController controller,
    String? Function(String?) validator,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          TextFormField(
            controller: controller,
            validator: validator,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
