/// Formalardagi maydonlarni tekshirish qoidalari (bir joyda jamlangan).
class AppValidators {
  AppValidators._();

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) return 'Enter your email';
    if (!RegExp(r'^[\w\-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value.trim())) {
      return 'Your email is incorrect format.';
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.trim().isEmpty) return 'Enter your password';
    if (value.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  /// Ikkinchi parol birinchisiga tengligini tekshiruvchi validator qaytaradi.
  static String? Function(String?) confirmPassword(String Function() original) {
    return (value) {
      if (value == null || value.isEmpty) return 'Confirm your password';
      if (value != original()) return 'Password is not match';
      return null;
    };
  }

  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) return 'Name is required';
    if (value.trim().length < 3) return 'Name must be at least 3 characters';
    if (value.trim().length > 50) {
      return 'Name must not exceed 50 characters';
    }
    final nameRegex = RegExp(r"^[a-zA-ZʻʼА-Яа-яЁё\s'-]+$");
    if (!nameRegex.hasMatch(value.trim())) {
      return 'Name must contain letters only';
    }
    return null;
  }

  static String? required(String? value) =>
      (value == null || value.trim().isEmpty) ? 'This field is required' : null;

  /// 1234 1234 1234 1234
  static String? cardNumber(String? value) {
    final digits = (value ?? '').replaceAll(RegExp(r'\D'), '');
    if (digits.length != 16) return 'Card number must be 16 digits';
    return null;
  }

  /// MM/YY va muddati o'tmagan bo'lishi kerak.
  static String? expiry(String? value) {
    final m = RegExp(r'^(\d{2})/(\d{2})$').firstMatch(value ?? '');
    if (m == null) return 'Use MM/YY';
    final month = int.parse(m.group(1)!);
    final year = 2000 + int.parse(m.group(2)!);
    if (month < 1 || month > 12) return 'Invalid month';
    final now = DateTime.now();
    if (DateTime(year, month + 1).isBefore(DateTime(now.year, now.month))) {
      return 'Card is expired';
    }
    return null;
  }

  static String? cvv(String? value) =>
      RegExp(r'^\d{3}$').hasMatch(value ?? '') ? null : '3 digits';
}
