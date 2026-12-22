// One hotel listed on the platform, as the admin sees it
class AdminHotel {
  final String name;
  final String city;
  final String owner; // name of the hotel owner
  final int rooms; // number of rooms or apartments
  final String price; // lowest price per night, for example "3,500"
  final bool documentsComplete; // true = all documents are uploaded
  String status; // "Active", "Pending", "Suspended" or "Rejected"

  AdminHotel({
    required this.name,
    required this.city,
    required this.owner,
    required this.rooms,
    required this.price,
    required this.documentsComplete,
    required this.status,
  });
}
