class TensionPoint {
  const TensionPoint({
    required this.hour,
    required this.tension,
    required this.loggedAt,
    this.occurredAt,
  });

  final int hour;
  final int tension;
  final DateTime loggedAt;
  final DateTime? occurredAt;

  /// Exact position in minutes since the start of the day cycle (`0..1439`).
  int cycleMinute(int dayStartHour) {
    final ts = occurredAt;
    if (ts != null) {
      final h = (ts.hour - dayStartHour + 24) % 24;
      return h * 60 + ts.minute;
    }
    return hour * 60;
  }

  /// Fractional hour position since the start of the day cycle (`0.0..23.99`).
  double cycleHourPosition(int dayStartHour) => cycleMinute(dayStartHour) / 60.0;
}
