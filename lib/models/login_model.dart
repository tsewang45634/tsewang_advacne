
import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/models/user.dart';

class LoginModel {
  // Validate input fields
  String? validateInput(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  // Validate email field
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }
    if (!value.contains('@')) {
      return 'Enter a valid email';
    }
    return null;
  }

  // Find the user with this email and password.
  // Returns null if the email or password is wrong.
  User? login(String email, String password) {
    for (User user in users) {
      if (user.email == email.trim() && user.password == password) {
        return user;
      }
    }
    return null;
  }
}
