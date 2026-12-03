abstract final class Validators {
  static final _email = RegExp(r'^[\w.+-]+@([\w-]+\.)+[\w-]{2,}$');

  static bool isEmail(String v) => _email.hasMatch(v.trim());

  static bool isPhone(String v) => RegExp(r'^\d{6,14}$').hasMatch(v.replaceAll(' ', ''));

  static bool isName(String v) => v.trim().length >= 2;

  static bool isPassword(String v) => v.length >= 8;

  /// Masks an e-mail like `john***@gmail.com` (as shown on "Signed up").
  static String maskEmail(String email) {
    final at = email.indexOf('@');
    if (at <= 0) return email;
    final name = email.substring(0, at);
    final keep = name.length <= 4 ? 1 : 4;
    return '${name.substring(0, keep)}***${email.substring(at)}';
  }

  /// Masks a phone number like `+123678***`.
  static String maskPhone(String phone) {
    if (phone.length <= 4) return phone;
    final keep = (phone.length * .7).floor();
    return '${phone.substring(0, keep)}***';
  }
}
