// One person who uses the app
class User {
  String name;
  String email;
  String phone;
  String password;
  String role; // "Guest", "Hotel Owner" or "Admin"
  String paymentMethod;

  User({
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    required this.role,
    required this.paymentMethod,
  });
}
