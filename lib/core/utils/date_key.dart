/// Converts a calendar [date] into an integer `YYYYMMDD` database key.
int dayKeyFromDate(DateTime date) =>
    date.year * 10000 + date.month * 100 + date.day;

/// Parses an integer `YYYYMMDD` [dayKey] back into a local [DateTime].
DateTime dateFromDayKey(int dayKey) =>
    DateTime(dayKey ~/ 10000, (dayKey % 10000) ~/ 100, dayKey % 100);
