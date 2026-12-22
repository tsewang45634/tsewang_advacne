import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/models/apartment.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';
import 'package:gharmanager_advance/viewmodels/owner_view_model.dart';

// Form to add a new apartment or edit one.
// apartment == null  -> add a new apartment
// apartment != null  -> edit that apartment
class ApartmentFormPage extends StatefulWidget {
  final OwnerViewModel viewModel;
  final Apartment? apartment;

  const ApartmentFormPage({super.key, required this.viewModel, this.apartment});

  @override
  State<ApartmentFormPage> createState() => _ApartmentFormPageState();
}

class _ApartmentFormPageState extends State<ApartmentFormPage> {
  final formKey = GlobalKey<FormState>();

  final numberController = TextEditingController();
  final typeController = TextEditingController();
  final floorController = TextEditingController();
  final priceController = TextEditingController();
  final guestsController = TextEditingController();

  List<String> statuses = ["Available", "Occupied", "Maintenance"];
  String status = "Available";

  @override
  void initState() {
    super.initState();
    // When editing, put the old values in the boxes
    Apartment? apartment = widget.apartment;
    if (apartment != null) {
      numberController.text = apartment.number;
      typeController.text = apartment.type;
      floorController.text = apartment.floor.toString();
      priceController.text = apartment.price;
      guestsController.text = apartment.maxGuests.toString();
      status = apartment.status;
    }
  }

  @override
  void dispose() {
    numberController.dispose();
    typeController.dispose();
    floorController.dispose();
    priceController.dispose();
    guestsController.dispose();
    super.dispose();
  }

  // The box must not be empty
  String? validateInput(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  // The box must hold a whole number, like 4
  String? validateNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }
    if (int.tryParse(value.trim()) == null) {
      return 'Enter a number';
    }
    return null;
  }

  // Save the apartment and go back
  void save() {
    if (!formKey.currentState!.validate()) return;

    // The ViewModel adds a new apartment or changes the old one
    widget.viewModel.saveApartment(
      widget.apartment,
      numberController.text.trim(),
      typeController.text.trim(),
      int.parse(floorController.text.trim()),
      priceController.text.trim(),
      int.parse(guestsController.text.trim()),
      status,
    );

    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text("Apartment saved")));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    bool isNew = widget.apartment == null;

    return Scaffold(
      appBar: AppBar(title: Text(isNew ? "Add apartment" : "Edit apartment")),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSizes.pagePadding),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Apartment details", style: AppTextStyles.section),
                const SizedBox(height: 16),

                TextFormField(
                  controller: numberController,
                  decoration: const InputDecoration(
                    labelText: "Apartment no",
                    hintText: "A06",
                    prefixIcon: Icon(Icons.tag_rounded),
                  ),
                  validator: validateInput,
                ),
                const SizedBox(height: 14),

                TextFormField(
                  controller: typeController,
                  decoration: const InputDecoration(
                    labelText: "Type",
                    hintText: "2BHK",
                    prefixIcon: Icon(Icons.meeting_room_outlined),
                  ),
                  validator: validateInput,
                ),
                const SizedBox(height: 14),

                // Floor and max guests side by side
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: floorController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: "Floor"),
                        validator: validateNumber,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: guestsController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: "Max guests",
                        ),
                        validator: validateNumber,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                TextFormField(
                  controller: priceController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Price per night (Rs)",
                    hintText: "6,500",
                    prefixIcon: Icon(Icons.payments_outlined),
                  ),
                  validator: validateInput,
                ),
                const SizedBox(height: 14),

                DropdownButtonFormField<String>(
                  initialValue: status,
                  decoration: const InputDecoration(
                    labelText: "Status",
                    prefixIcon: Icon(Icons.info_outline_rounded),
                  ),
                  items: [
                    for (String item in statuses)
                      DropdownMenuItem(value: item, child: Text(item)),
                  ],
                  onChanged: (value) {
                    setState(() {
                      status = value!;
                    });
                  },
                ),
                const SizedBox(height: 28),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: save,
                    child: const Text("Save apartment"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
