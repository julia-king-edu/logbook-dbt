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

/// Returns the last weekday (`1` = Monday .. `7` = Sunday) for a week starting
/// on [weekStartDay].
int weekEndWeekdayFor(int weekStartDay) => ((weekStartDay + 5) % 7) + 1;

/// Returns the calendar date of the first day of the week containing [date],
/// given [weekStartDay] (`1` = Monday .. `7` = Sunday).
DateTime weekStartFor(DateTime date, {int weekStartDay = DateTime.monday}) {
  final d = DateTime(date.year, date.month, date.day);
  final offset = (d.weekday - weekStartDay + 7) % 7;
  return d.subtract(Duration(days: offset));
}

/// Returns the `YYYYMMDD` key of the first day of the week containing [dayKey].
int weekStartKeyForDayKey(
  int dayKey, {
  int weekStartDay = DateTime.monday,
}) => dayKeyFromDate(
  weekStartFor(dateFromDayKey(dayKey), weekStartDay: weekStartDay),
);

/// Returns the `YYYYMMDD` key of the last (7th) day of the week starting at
/// [weekStartKey].
int weekEndKeyForStartKey(int weekStartKey) => dayKeyFromDate(
  dateFromDayKey(weekStartKey).add(const Duration(days: 6)),
);

/// Returns the backward (negative) and forward (positive) day shifts when
/// moving the week start from [oldWeekStartDay] to [newWeekStartDay].
({int backwardDays, int forwardDays}) weekShiftOffsets(
  int oldWeekStartDay,
  int newWeekStartDay,
) {
  final forward = (newWeekStartDay - oldWeekStartDay + 7) % 7;
  return (backwardDays: forward - 7, forwardDays: forward);
}
