class Validators {
  Validators._();

  static bool isValidEmail(String email) {
    final emailRegExp = RegExp(r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+');
    return emailRegExp.hasMatch(email) &&
        !email.contains('..') &&
        !email.startsWith('.');
  }

  static bool hasUpperCase(String password) =>
      password.contains(RegExp(r'[A-Z]'));
  static bool hasLowerCase(String password) =>
      password.contains(RegExp(r'[a-z]'));
  static bool hasNumber(String password) =>
      password.contains(RegExp(r'[0-9]'));
  static bool hasSpecialChar(String password) =>
      password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
  static bool hasMinLength(String password) => password.length >= 8;

  /// Returns password strength in the range 0.0 - 1.0.
  static double calculatePasswordStrength(String password) {
    double strength = 0;
    if (hasMinLength(password)) strength += 0.2;
    if (hasUpperCase(password)) strength += 0.2;
    if (hasLowerCase(password)) strength += 0.2;
    if (hasNumber(password)) strength += 0.2;
    if (hasSpecialChar(password)) strength += 0.2;
    return strength;
  }

  static String getPasswordStrengthText(double strength) {
    if (strength < 0.2) return 'Very Weak';
    if (strength < 0.4) return 'Weak';
    if (strength < 0.6) return 'Medium';
    if (strength < 0.8) return 'Strong';
    return 'Very Strong';
  }

  static bool isValidPassword(String password) =>
      hasMinLength(password) &&
      hasUpperCase(password) &&
      hasLowerCase(password) &&
      hasNumber(password);
}
