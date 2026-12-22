import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/widgets/glass_card.dart';
import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/models/staff.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';
import 'package:gharmanager_advance/viewmodels/owner_view_model.dart';

// Hotel owner Staff: list of staff and a form to add one
class StaffPage extends StatefulWidget {
  final OwnerViewModel viewModel;

  const StaffPage({super.key, required this.viewModel});

  @override
  State<StaffPage> createState() => _StaffPageState();
}

class _StaffPageState extends State<StaffPage> {
  // Open the "Add staff" pop-up form
  void openAddStaff() async {
    Staff? newStaff = await showGlassDialog<Staff>(
      context: context,
      builder: (context) => const AddStaffDialog(),
    );
    if (newStaff != null) {
      widget.viewModel.addStaff(newStaff);
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("${newStaff.name} added")));
    }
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
    return Scaffold(
      appBar: AppBar(title: const Text("Staff")),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSizes.pagePadding),
          children: [
            Text(
              "${widget.viewModel.staff.length} people work at $ownerHotelName",
              style: context.text.caption,
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: openAddStaff,
                icon: const Icon(Icons.person_add_alt_1_rounded),
                label: const Text("Add staff"),
              ),
            ),
            const SizedBox(height: 20),
            for (Staff staff in widget.viewModel.staff) staffCard(staff),
          ],
        ),
      ),
    );
  }

  // White card for one staff member
  Widget staffCard(Staff staff) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSizes.cardGap),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        border: Border.all(color: context.colors.border),
        boxShadow: AppSizes.cardShadow,
      ),
      child: Row(
        children: [
          // First letter of the name in a circle
          CircleAvatar(
            radius: 22,
            backgroundColor: context.colors.lightBlue,
            child: Text(
              staff.name[0],
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: context.colors.primary,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  staff.name,
                  style: context.text.cardTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(staff.phone, style: context.text.caption),
                Text(
                  staff.email,
                  style: context.text.caption,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // Role in a light-blue pill
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: context.colors.lightBlue,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              staff.role,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: context.colors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// The pop-up form to add a staff member.
// It gives back the new Staff with Navigator.pop, or nothing if cancelled.
class AddStaffDialog extends StatefulWidget {
  const AddStaffDialog({super.key});

  @override
  State<AddStaffDialog> createState() => _AddStaffDialogState();
}

class _AddStaffDialogState extends State<AddStaffDialog> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();

  List<String> roles = ["Manager", "Reception", "Cleaning", "Helper"];
  String role = "Reception";

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    super.dispose();
  }

  String? validateInput(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }
    if (!value.contains('@')) {
      return 'Enter a valid email';
    }
    return null;
  }

  void add() {
    if (!formKey.currentState!.validate()) return;
    Staff staff = Staff(
      name: nameController.text.trim(),
      phone: phoneController.text.trim(),
      email: emailController.text.trim(),
      role: role,
    );
    Navigator.pop(context, staff);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.pagePadding),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Add staff", style: context.text.section),
              const SizedBox(height: 16),
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Full name",
                  prefixIcon: Icon(Icons.person_outline_rounded),
                ),
                validator: validateInput,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: "Phone",
                  prefixIcon: Icon(Icons.phone_outlined),
                ),
                validator: validateInput,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: "Email",
                  prefixIcon: Icon(Icons.email_outlined),
                ),
                validator: validateEmail,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: role,
                decoration: const InputDecoration(
                  labelText: "Role",
                  prefixIcon: Icon(Icons.badge_outlined),
                ),
                items: [
                  for (String item in roles)
                    DropdownMenuItem(value: item, child: Text(item)),
                ],
                onChanged: (value) {
                  setState(() {
                    role = value!;
                  });
                },
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Cancel"),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: add,
                      child: const Text("Add"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
