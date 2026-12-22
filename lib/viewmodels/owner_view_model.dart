import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/models/apartment.dart';
import 'package:gharmanager_advance/models/money.dart';
import 'package:gharmanager_advance/models/owner_booking.dart';
import 'package:gharmanager_advance/models/staff.dart';

// MVVM: the ViewModel for all hotel owner screens.
// It holds the logic and the screen state. The screens only show
// its values and call its functions. After a change it calls
// notifyListeners(), so the screens draw themselves again.
class OwnerViewModel extends ChangeNotifier {
  // ---------- Overview ----------

  // Count the apartments with this status
  int countRooms(String status) {
    int count = 0;
    for (Apartment apartment in apartments) {
      if (apartment.status == status) {
        count++;
      }
    }
    return count;
  }

  // Percent of all apartments, for example 2 of 5 -> "40%"
  String percent(int count) {
    if (apartments.isEmpty) return "0%";
    int value = (count * 100 / apartments.length).round();
    return "$value%";
  }

  // Money from unpaid bookings, like "Rs 7,000"
  String get moneyToCollect {
    int total = 0;
    for (OwnerBooking booking in ownerBookings) {
      if (booking.payment == "Unpaid") {
        // "17,200" -> 17200
        total += int.parse(booking.amount.replaceAll(",", ""));
      }
    }
    return rupees(total);
  }

  // Bookings that are only partly paid
  int get partlyPaidCount {
    int count = 0;
    for (OwnerBooking booking in ownerBookings) {
      if (booking.payment == "Partly paid") {
        count++;
      }
    }
    return count;
  }

  // Bookings where the guest arrives today
  List<OwnerBooking> get todayBookings {
    List<OwnerBooking> result = [];
    for (OwnerBooking booking in ownerBookings) {
      if (booking.isToday) {
        result.add(booking);
      }
    }
    return result;
  }

  // Check the guest in: booking becomes "Checked-in", room becomes "Occupied"
  void checkIn(OwnerBooking booking) {
    booking.status = "Checked-in";
    for (Apartment apartment in apartments) {
      if (apartment.number == booking.apartmentNo) {
        apartment.status = "Occupied";
      }
    }
    notifyListeners();
  }

  // ---------- Rooms ----------

  List<Apartment> get rooms => apartments;

  // Add a new apartment (old == null) or change an existing one
  void saveApartment(
    Apartment? old,
    String number,
    String type,
    int floor,
    String price,
    int maxGuests,
    String status,
  ) {
    if (old == null) {
      apartments.add(
        Apartment(
          number: number,
          type: type,
          floor: floor,
          price: price,
          maxGuests: maxGuests,
          status: status,
        ),
      );
    } else {
      old.number = number;
      old.type = type;
      old.floor = floor;
      old.price = price;
      old.maxGuests = maxGuests;
      old.status = status;
    }
    notifyListeners();
  }

  // ---------- Bookings ----------

  List<String> bookingFilters = [
    "All",
    "Confirmed",
    "Checked-in",
    "Checked-out",
  ];
  String selectedFilter = "All";
  String searchText = "";

  void selectFilter(String filter) {
    selectedFilter = filter;
    notifyListeners();
  }

  void search(String text) {
    searchText = text;
    notifyListeners();
  }

  // Bookings that match the filter AND the search text
  List<OwnerBooking> get filteredBookings {
    List<OwnerBooking> result = [];
    String text = searchText.toLowerCase();

    for (OwnerBooking booking in ownerBookings) {
      bool filterOk =
          selectedFilter == "All" || booking.status == selectedFilter;

      bool searchOk =
          booking.guestName.toLowerCase().contains(text) ||
          booking.id.toLowerCase().contains(text) ||
          booking.apartmentNo.toLowerCase().contains(text);

      if (filterOk && searchOk) {
        result.add(booking);
      }
    }
    return result;
  }

  // Button text for a booking: Confirmed -> "Check in",
  // Checked-in -> "Check out", Checked-out -> no button
  String? buttonFor(OwnerBooking booking) {
    if (booking.status == "Confirmed") return "Check in";
    if (booking.status == "Checked-in") return "Check out";
    return null;
  }

  // Move the booking to the next status
  void nextStatus(OwnerBooking booking) {
    if (booking.status == "Confirmed") {
      checkIn(booking);
      return;
    }
    if (booking.status == "Checked-in") {
      booking.status = "Checked-out";
    }
    notifyListeners();
  }

  // ---------- Staff ----------

  List<Staff> get staff => staffList;

  void addStaff(Staff newStaff) {
    staffList.add(newStaff);
    notifyListeners();
  }
}
