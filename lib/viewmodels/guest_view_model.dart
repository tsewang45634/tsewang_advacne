import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/models/booking.dart';
import 'package:gharmanager_advance/models/hotel.dart';

// MVVM: the ViewModel for all guest screens.
//
// Model     = the data classes (Booking, Hotel, User) and app_data.dart
// View      = the screens (GuestHomePage, GuestBookingsPage, ...)
// ViewModel = this class. It holds the logic and the screen state
//             (selected filter, search text). The screens only show
//             what the ViewModel gives them and call its functions.
//
// ChangeNotifier is built into Flutter. When something changes, the
// ViewModel calls notifyListeners() and the screens draw themselves again.
class GuestViewModel extends ChangeNotifier {
  // ---------- Home ----------

  // The next confirmed stay, or null if there is none
  Booking? get nextStay {
    for (Booking booking in bookings) {
      if (booking.status == "Confirmed") {
        return booking;
      }
    }
    return null;
  }

  // Bookings that are still coming (Confirmed or Pending)
  int get upcomingCount {
    int count = 0;
    for (Booking booking in bookings) {
      if (booking.status == "Confirmed" || booking.status == "Pending") {
        count++;
      }
    }
    return count;
  }

  // Bookings that are finished
  int get completedCount {
    int count = 0;
    for (Booking booking in bookings) {
      if (booking.status == "Completed") {
        count++;
      }
    }
    return count;
  }

  // First name of the guest, for "Hi, Tsewang"
  String get firstName {
    return currentUser?.name.split(" ").first ?? "";
  }

  List<Hotel> get saved => savedHotels;

  // Cancel a stay
  void cancelBooking(Booking booking) {
    booking.status = "Cancelled";
    notifyListeners();
  }

  // ---------- Bookings ----------

  List<String> bookingFilters = ["All", "Upcoming", "Completed", "Pending"];
  String selectedFilter = "All";

  void selectFilter(String filter) {
    selectedFilter = filter;
    notifyListeners();
  }

  // Only the bookings that match the selected filter
  List<Booking> get filteredBookings {
    List<Booking> result = [];
    for (Booking booking in bookings) {
      if (selectedFilter == "All") {
        result.add(booking);
      } else if (selectedFilter == "Upcoming" &&
          booking.status == "Confirmed") {
        result.add(booking);
      } else if (booking.status == selectedFilter) {
        result.add(booking);
      }
    }
    return result;
  }

  // Short dates for the card, like "Fri 20 Dec – Fri 30 Dec".
  // It keeps only the part before the comma ("Fri 20 Dec, 2pm" -> "Fri 20 Dec").
  String shortDates(Booking booking) {
    String start = booking.checkIn.split(",").first;
    String end = booking.checkOut.split(",").first;
    return "$start – $end";
  }

  // ---------- Saved ----------

  String searchText = "";

  void search(String text) {
    searchText = text;
    notifyListeners();
  }

  // Saved hotels whose name has the search text
  List<Hotel> get searchResults {
    List<Hotel> result = [];
    for (Hotel hotel in savedHotels) {
      if (hotel.name.toLowerCase().contains(searchText.toLowerCase())) {
        result.add(hotel);
      }
    }
    return result;
  }

  // ---------- Profile ----------

  // First letters of the name, like "TB" for "Tsewang Bista"
  String get initials {
    String name = currentUser?.name ?? "";
    String result = "";
    for (String part in name.split(" ")) {
      if (part.isNotEmpty && result.length < 2) {
        result += part[0].toUpperCase();
      }
    }
    return result;
  }

  // Save the new profile details
  void saveProfile(String name, String phone, String email, String payment) {
    currentUser!.name = name;
    currentUser!.phone = phone;
    currentUser!.email = email;
    currentUser!.paymentMethod = payment;
    notifyListeners();
  }
}
