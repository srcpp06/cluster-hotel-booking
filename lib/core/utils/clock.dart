/// Source of "now" so date-dependent UI (calendar, default check-in) is testable.
class Clock {
  const Clock();
  DateTime now() => DateTime.now();

  DateTime today() {
    final n = now();
    return DateTime(n.year, n.month, n.day);
  }
}

class FixedClock extends Clock {
  const FixedClock(this.fixed);
  final DateTime fixed;

  @override
  DateTime now() => fixed;
}
