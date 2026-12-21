class Validators {
  static String? requiredField(String? value, {String label = 'This field'}) {
    if (value == null || value.trim().isEmpty) {
      return '$label is required';
    }
    return null;
  }

  static String? minLength(
    String? value,
    int min, {
    String label = 'This field',
  }) {
    if (value == null || value.trim().isEmpty) {
      return '$label is required';
    }
    if (value.trim().length < min) {
      return '$label must be at least $min characters';
    }
    return null;
  }

  static String? emailOrUsername(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter a username or email';
    }
    if (value.trim().length < 3) {
      return 'Must be at least 3 characters';
    }
    if (value.contains(' ')) {
      return 'Spaces are not allowed in username/email';
    }
    return null;
  }

  static String? pinValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter a 4-digit PIN';
    }
    if (!RegExp(r'^\d{4}$').hasMatch(value.trim())) {
      return 'PIN must be exactly 4 digits';
    }
    return null;
  }
}
