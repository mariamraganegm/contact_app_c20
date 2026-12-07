abstract class AppValidator {

  static final RegExp _emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  static String? emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email';
    }
    if (!_emailRegex.hasMatch(value)) {
      return 'Invalid Email Address';
    }
    return null;
  }
  static String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 character';
    }
    return null;
  }
  static String? phoneValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your phone number';
    }
    if (value.length != 11) {
      return 'Phone number must be 11 characters';
    }
    return null;
  }
  static String? nameValidator(String? value) {
    if (value == null || value
        .trim()
        .isEmpty) {
      return 'Please enter your name';
    }
    return null;
  }
}