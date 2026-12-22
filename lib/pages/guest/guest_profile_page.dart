import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/viewmodels/guest_view_model.dart';
import 'package:gharmanager_advance/models/signup_model.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:gharmanager_advance/widgets/page_title.dart';
import 'package:gharmanager_advance/widgets/theme_mode_selector.dart';

// Guest Profile: change name, phone, email and payment method
class GuestProfilePage extends StatefulWidget {
  final GuestViewModel viewModel;

  const GuestProfilePage({super.key, required this.viewModel});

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
  final paymentController = TextEditingController(
    text: currentUser?.paymentMethod,
  );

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

    widget.viewModel.saveProfile(
      nameController.text,
      phoneController.text,
      emailController.text,
      paymentController.text,
    );

    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text("Profile saved")));
  }

  @override
  Widget build(BuildContext context) {
    // ListenableBuilder draws the screen again when the ViewModel changes
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, child) => buildPage(),
    );
  }

  Widget buildPage() {
    return PageWithHeader(
      child: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSizes.pagePadding,
            AppSizes.headerSpace,
            AppSizes.pagePadding,
            AppSizes.navSpace,
          ),
          children: [
            const PageTitle(
              title: "Profile",
              subtitle: "Keep your details up to date",
            ),

            profileCard(),

            const SizedBox(height: AppSizes.sectionGap),

            profileField(
              "Full name",
              Icons.person_outline_rounded,
              nameController,
              signupModel.validateInput,
            ),
            profileField(
              "Phone",
              Icons.phone_outlined,
              phoneController,
              signupModel.validateInput,
            ),
            profileField(
              "Email",
              Icons.mail_outline_rounded,
              emailController,
              signupModel.validateEmail,
            ),
            profileField(
              "Payment method",
              Icons.account_balance_wallet_outlined,
              paymentController,
              signupModel.validateInput,
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: saveChanges,
                child: const Text("Save Changes"),
              ),
            ),

            const SizedBox(height: AppSizes.sectionGap),

            // Appearance: Light, Dark or System
            Text("Appearance", style: context.text.section),
            const SizedBox(height: 12),
            const ThemeModeSelector(),
          ],
        ),
      ),
    );
  }

  // White card with initials, name, email and role
  Widget profileCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        border: Border.all(color: context.colors.border),
        boxShadow: AppSizes.cardShadow,
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: context.colors.lightBlue,
            child: Text(
              widget.viewModel.initials,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: context.colors.primary,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(currentUser?.name ?? "", style: context.text.cardTitle),
                const SizedBox(height: 2),
                Text(
                  currentUser?.email ?? "",
                  style: context.text.caption,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: context.colors.lightBlue,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    currentUser?.role ?? "",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: context.colors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // One label with one text box under it
  Widget profileField(
    String label,
    IconData icon,
    TextEditingController controller,
    String? Function(String?) validator,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: context.colors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: controller,
            validator: validator,
            decoration: InputDecoration(prefixIcon: Icon(icon)),
          ),
        ],
      ),
    );
  }
}
