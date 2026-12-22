// One staff member of the hotel
class Staff {
  final String name;
  final String phone;
  final String email;
  final String role; // "Manager", "Reception", "Cleaning" or "Helper"

  const Staff({
    required this.name,
    required this.phone,
    required this.email,
    required this.role,
  });
}
