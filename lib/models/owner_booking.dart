// One booking that a hotel owner sees
class OwnerBooking {
  final String id; // for example "BK-1032"
  final String guestName;
  final String phone;
  final String email;
  final String apartmentNo;
  final String dates; // for example "26 Dec – 30 Dec"
  final String amount; // total price, for example "17,200"
  final bool isToday; // true = the guest arrives today
  String status; // "Confirmed", "Checked-in" or "Checked-out"
  String payment; // "Paid", "Partly paid" or "Unpaid"

  OwnerBooking({
    required this.id,
    required this.guestName,
    required this.phone,
    required this.email,
    required this.apartmentNo,
    required this.dates,
    required this.amount,
    required this.isToday,
    required this.status,
    required this.payment,
  });
}
