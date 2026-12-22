// One hotel or apartment
class Hotel {
  final String name;
  final String city;
  final int floor;
  final String price; // price per night, for example "3,500"
  final int maxGuests;

  const Hotel({
    required this.name,
    required this.city,
    required this.floor,
    required this.price,
    required this.maxGuests,
  });

  // The small grey line under the hotel name
  String get details {
    return "Floor $floor · Rs $price/night · up to $maxGuests";
  }
}
