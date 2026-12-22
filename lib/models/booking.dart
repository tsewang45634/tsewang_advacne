

// One booking made by a guest
import 'package:gharmanager_advance/models/hotel.dart';

class Booking {
  final Hotel hotel;
  final String checkIn;
  final String checkOut;
  String status; // "Confirmed", "Pending", "Completed" or "Cancelled"

  Booking({
    required this.hotel,
    required this.checkIn,
    required this.checkOut,
    required this.status,
  });
}
