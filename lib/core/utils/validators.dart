class Validators {
  // Validate email format
  static String? validateEmail(String? email) {
    if (email == null || email.isEmpty) {
      return "Email cannot be empty";
    }
    if (!email.contains("@") || !email.contains(".")) {
      return "Enter a valid email";
    }
    return null; // null means validation passed
  }

  // Validate password
  static String? validatePassword(String? password) {
    if (password == null || password.isEmpty) {
      return "Password cannot be empty";
    }
    if (password.length < 6) {
      return "Password must be at least 6 characters";
    }
    return null; // null means validation passed
  }
}
