class AppValidators {
  AppValidators._();

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) return "Enter your email";
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return "Your email is incorrect format.";
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.trim().isEmpty) return "Enter your password";
    if (value.length < 6) {
      return "Password must be at least 6 characters";
    }
    return null;
  }
  static String? validateName(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Name is required';
  }

  if (value.trim().length < 3) {
    return 'Name must be at least 3 characters';
  }

  if (value.trim().length > 50) {
    return 'Name must not exceed 50 characters';
  }

  final nameRegex = RegExp(r"^[a-zA-ZʻʼА-Яа-яЁёA-Za-z\s'-]+$");
  if (!nameRegex.hasMatch(value.trim())) {
    return 'Name must contain letters only';
  }

  return null;
}
}
