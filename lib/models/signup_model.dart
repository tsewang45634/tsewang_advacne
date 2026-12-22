

import 'package:gharmanager_advance/data/app_data.dart';
import 'package:gharmanager_advance/models/user.dart';

class SignupModel {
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

  // Check that both passwords are the same
  String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }
    if (value != password) {
      return 'Passwords do not match';
    }
    return null;
  }

  // Make a new account.
  // Returns the new user, or null if the email is already used.
  User? signup({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String role,
  }) {
    for (User user in users) {
      if (user.email == email.trim()) {
        return null;
      }
    }

    User newUser = User(
      name: name,
      email: email.trim(),
      phone: phone,
      password: password,
      role: role,
      paymentMethod: "esewa",
    );
    users.add(newUser);
    return newUser;
  }
}
