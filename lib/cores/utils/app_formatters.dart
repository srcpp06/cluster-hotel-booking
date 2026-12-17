/// Sana va pul qiymatlarini UI uchun formatlash (intl paketisiz, sodda).
class AppFormatters {
  AppFormatters._();

  static const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  static const _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  static const monthsFull = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  /// Sat, 10 Oct 2025
  static String date(DateTime d) =>
      '${_weekdays[d.weekday - 1]}, ${d.day} ${_months[d.month - 1]} ${d.year}';

  /// 10 Oct 2025
  static String shortDate(DateTime d) =>
      '${d.day} ${_months[d.month - 1]} ${d.year}';

  static String money(num value) => '\$${value.toStringAsFixed(0)}';

  static String nights(int n) => n == 1 ? '1 Night' : '$n Nights';

  /// john***@gmail.com
  static String maskEmail(String email) {
    final parts = email.split('@');
    if (parts.length != 2 || parts.first.length < 2) return email;
    final name = parts.first;
    return '${name.substring(0, name.length > 4 ? 4 : 1)}***@${parts.last}';
  }

  static DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);
}
