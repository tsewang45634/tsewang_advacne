// One booking in the admin's booking report
class ReportBooking {
  final String id; // for example "BK-1032"
  final String guestName;
  final String hotelName;
  final String dates; // for example "22 Dec – 26 Dec"
  final int amount; // total price in rupees, for example 17200
  final String status; // "Confirmed", "Pending" or "Cancelled"

  const ReportBooking({
    required this.id,
    required this.guestName,
    required this.hotelName,
    required this.dates,
    required this.amount,
    required this.status,
  });
}
