// One apartment or room that a hotel owner manages
class Apartment {
  String number; // for example "A01"
  String type; // for example "2BHK"
  int floor;
  String price; // price per night, for example "6,500"
  int maxGuests;
  String status; // "Available", "Occupied" or "Maintenance"

  Apartment({
    required this.number,
    required this.type,
    required this.floor,
    required this.price,
    required this.maxGuests,
    required this.status,
  });
}
