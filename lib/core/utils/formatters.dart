import 'package:intl/intl.dart';

abstract final class Fmt {
  /// "Sat, 10 Oct 2025".
  static String date(DateTime d) => DateFormat('EEE, d MMM y').format(d);

  /// "10 Oct 2025".
  static String shortDate(DateTime d) => DateFormat('d MMM y').format(d);

  /// "October 2025".
  static String month(DateTime d) => DateFormat('MMMM y').format(d);

  /// "1 Night" / "3 Nights".
  static String nights(int n) => n == 1 ? '1 Night' : '$n Nights';

  /// "1 Room" / "2 Rooms".
  static String rooms(int n) => n == 1 ? '1 Room' : '$n Rooms';

  static String price(int v) => '\$${NumberFormat.decimalPattern('en_US').format(v)}';
}
