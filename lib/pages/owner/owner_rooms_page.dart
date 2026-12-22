import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/models/apartment.dart';
import 'package:gharmanager_advance/pages/owner/apartment_form_page.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';
import 'package:gharmanager_advance/widgets/app_header.dart';
import 'package:gharmanager_advance/widgets/page_title.dart';
import 'package:gharmanager_advance/widgets/status_label.dart';

// Hotel owner Rooms: list of apartments, add a new one or edit one
class OwnerRoomsPage extends StatefulWidget {
  const OwnerRoomsPage({super.key});

  @override
  State<OwnerRoomsPage> createState() => _OwnerRoomsPageState();
}

class _OwnerRoomsPageState extends State<OwnerRoomsPage> {
  // Open the form. apartment = null means "add a new apartment".
  void openForm(Apartment? apartment) async {
    bool? saved = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ApartmentFormPage(apartment: apartment),
      ),
    );
    if (saved == true) {
      setState(() {}); // show the new or changed apartment
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const AppHeader(),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSizes.pagePadding,
              8,
              AppSizes.pagePadding,
              AppSizes.pagePadding,
            ),
            children: [
              PageTitle(
                title: "Rooms",
                subtitle: "${apartments.length} apartments in $ownerHotelName",
              ),

              // Add button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => openForm(null),
                  icon: const Icon(Icons.add_rounded),
                  label: const Text("Add apartment"),
                ),
              ),
              const SizedBox(height: 20),

              // One card per apartment
              for (Apartment apartment in apartments) roomCard(apartment),
            ],
          ),
        ),
      ],
    );
  }

  // White card for one apartment. Tap it to edit.
  Widget roomCard(Apartment apartment) {
    return GestureDetector(
      onTap: () => openForm(apartment),
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSizes.cardGap),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(AppSizes.cardRadius),
          border: Border.all(color: AppColors.border),
          boxShadow: AppSizes.cardShadow,
        ),
        child: Row(
          children: [
            // Room number in a blue box
            Container(
              width: 56,
              height: 56,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.lightBlue,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                apartment.number,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ),
            const SizedBox(width: 12),

            // Type, floor, guests and price
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${apartment.type} · Floor ${apartment.floor}",
                    style: AppTextStyles.cardTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    "Up to ${apartment.maxGuests} guests",
                    style: AppTextStyles.caption,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Rs ${apartment.price} /night",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            StatusLabel(status: apartment.status),
          ],
        ),
      ),
    );
  }
}
