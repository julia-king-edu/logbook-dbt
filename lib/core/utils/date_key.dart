/// Converts a calendar [date] into an integer `YYYYMMDD` database key.
int dayKeyFromDate(DateTime date) =>
    date.year * 10000 + date.month * 100 + date.day;

/// Parses an integer `YYYYMMDD` [dayKey] back into a local [DateTime].
DateTime dateFromDayKey(int dayKey) =>
    DateTime(dayKey ~/ 10000, (dayKey % 10000) ~/ 100, dayKey % 100);

/// Returns the logical cycle date for [moment] given [dayStartHour] (0..23).
///
/// For example, with `dayStartHour == 4`, `2026-12-06 01:00` belongs to
/// `2026-12-05`.
DateTime cycleDateFor(DateTime moment, {int dayStartHour = 0}) {
  final adjusted = moment.subtract(Duration(hours: dayStartHour));
  return DateTime(adjusted.year, adjusted.month, adjusted.day);
}

/// Returns the current logical cycle date for [dayStartHour].
DateTime currentCycleDate(int dayStartHour) =>
    cycleDateFor(DateTime.now(), dayStartHour: dayStartHour);
