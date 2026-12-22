import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/models/admin_hotel.dart';
import 'package:gharmanager_advance/models/report_booking.dart';

// MVVM: the ViewModel for all admin screens.
// It holds the logic and the screen state. The screens only show
// its values and call its functions. After a change it calls
// notifyListeners(), so the screens draw themselves again.
class AdminViewModel extends ChangeNotifier {
  // ---------- Overview ----------

  List<AdminHotel> get hotels => adminHotels;

  // Count hotels with this status
  int countHotels(String status) {
    int count = 0;
    for (AdminHotel hotel in adminHotels) {
      if (hotel.status == status) {
        count++;
      }
    }
    return count;
  }

  // Hotels that wait for a decision
  List<AdminHotel> get pendingHotels {
    List<AdminHotel> result = [];
    for (AdminHotel hotel in adminHotels) {
      if (hotel.status == "Pending") {
        result.add(hotel);
      }
    }
    return result;
  }

  // Money of all confirmed bookings
  int get revenue {
    int total = 0;
    for (ReportBooking booking in reportBookings) {
      if (booking.status == "Confirmed") {
        total += booking.amount;
      }
    }
    return total;
  }

  int get bookingCount => reportBookings.length;

  // Today's date, like "22 Dec 2026"
  String get today {
    List<String> months = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec",
    ];
    DateTime now = DateTime.now();
    return "${now.day} ${months[now.month - 1]} ${now.year}";
  }

  // ---------- Hotels ----------

  List<String> hotelFilters = ["All", "Active", "Pending", "Suspended"];
  String hotelFilter = "All";
  String searchText = "";

  void selectHotelFilter(String filter) {
    hotelFilter = filter;
    notifyListeners();
  }

  void search(String text) {
    searchText = text;
    notifyListeners();
  }

  // Hotels that match the filter AND the search text
  List<AdminHotel> get filteredHotels {
    List<AdminHotel> result = [];
    String text = searchText.toLowerCase();

    for (AdminHotel hotel in adminHotels) {
      bool filterOk = hotelFilter == "All" || hotel.status == hotelFilter;
      bool searchOk =
          hotel.name.toLowerCase().contains(text) ||
          hotel.city.toLowerCase().contains(text) ||
          hotel.owner.toLowerCase().contains(text);

      if (filterOk && searchOk) {
        result.add(hotel);
      }
    }
    return result;
  }

  // Suspend an active hotel, or make a suspended hotel active again
  void toggleSuspend(AdminHotel hotel) {
    if (hotel.status == "Active") {
      hotel.status = "Suspended";
    } else {
      hotel.status = "Active";
    }
    notifyListeners();
  }

  // ---------- Approvals ----------

  // Approve: the hotel becomes Active
  void approve(AdminHotel hotel) {
    hotel.status = "Active";
    notifyListeners();
  }

  // Reject: the hotel becomes Rejected
  void reject(AdminHotel hotel) {
    hotel.status = "Rejected";
    notifyListeners();
  }

  // ---------- Reports ----------

  List<String> reportFilters = ["All", "Confirmed", "Pending", "Cancelled"];
  String reportFilter = "All";

  void selectReportFilter(String filter) {
    reportFilter = filter;
    notifyListeners();
  }

  // Bookings that match the selected filter
  List<ReportBooking> get filteredReport {
    List<ReportBooking> result = [];
    for (ReportBooking booking in reportBookings) {
      if (reportFilter == "All" || booking.status == reportFilter) {
        result.add(booking);
      }
    }
    return result;
  }

  // Add up the money of a list of bookings
  int total(List<ReportBooking> list) {
    int sum = 0;
    for (ReportBooking booking in list) {
      sum += booking.amount;
    }
    return sum;
  }
}
