import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/models/signup_model.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:gharmanager_advance/widgets/page_title.dart';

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

    setState(() {
      currentUser!.name = nameController.text;
      currentUser!.phone = phoneController.text;
      currentUser!.email = emailController.text;
      currentUser!.paymentMethod = paymentController.text;
    });

    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text("Profile saved")));
  }

  // First letters of the name, like "TB" for "Tsewang Bista"
  String getInitials() {
    String name = currentUser?.name ?? "";
    String initials = "";
    for (String part in name.split(" ")) {
      if (part.isNotEmpty && initials.length < 2) {
        initials += part[0].toUpperCase();
      }
    }
    return initials;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Not const, so the header shows the new name after saving
        // ignore: prefer_const_constructors
        AppHeader(),
        Expanded(
          child: Form(
            key: formKey,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSizes.pagePadding,
                8,
                AppSizes.pagePadding,
                AppSizes.pagePadding,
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
              ],
            ),
          ),
        ),
      ],
    );
  }

  // White card with initials, name, email and role
  Widget profileCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        border: Border.all(color: AppColors.border),
        boxShadow: AppSizes.cardShadow,
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: AppColors.lightBlue,
            child: Text(
              getInitials(),
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(currentUser?.name ?? "", style: AppTextStyles.cardTitle),
                const SizedBox(height: 2),
                Text(
                  currentUser?.email ?? "",
                  style: AppTextStyles.caption,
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
                    color: AppColors.lightBlue,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    currentUser?.role ?? "",
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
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
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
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
