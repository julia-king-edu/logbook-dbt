import 'app_localizations.dart';
import 'skills/skills_localizations.dart';

/// Non-string / structured localization helpers layered on top of the
/// generated [AppLocalizations] ARB class.
extension AppLocalizationsExtras on AppLocalizations {
  SkillsLocalizations get skills => SkillsLocalizations(this);

  List<String> get matrixWeekdays => localeName == 'de'
      ? const ['Mo', 'Di', 'Mi', 'Do', 'Fr', 'Sa', 'So']
      : const ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'];

  /// Returns short weekday labels rotated to start on [weekStartDay]
  /// (`1` = Monday .. `7` = Sunday).
  List<String> matrixWeekdaysFor({int weekStartDay = DateTime.monday}) {
    final base = matrixWeekdays;
    final start = (weekStartDay - 1) % 7;
    return [for (var i = 0; i < 7; i++) base[(start + i) % 7]];
  }

  String formatWeekday(int weekday) {
    const de = [
      'Montag',
      'Dienstag',
      'Mittwoch',
      'Donnerstag',
      'Freitag',
      'Samstag',
      'Sonntag',
    ];
    const en = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    final list = localeName == 'de' ? de : en;
    return list[(weekday - 1) % 7];
  }

  String formatShortDate(DateTime date, {int? currentYear}) {
    const deWeekdays = ['Mo', 'Di', 'Mi', 'Do', 'Fr', 'Sa', 'So'];
    const enWeekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final weekdays = localeName == 'de' ? deWeekdays : enWeekdays;
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final refYear = currentYear ?? DateTime.now().year;
    if (date.year == refYear) {
      return '${weekdays[date.weekday - 1]}, $day.$month';
    }
    final year = (date.year % 100).toString().padLeft(2, '0');
    return '${weekdays[date.weekday - 1]}, $day.$month.$year';
  }

  String suicidalIdeationLevel(int level) {
    if (localeName == 'de') {
      switch (level) {
        case 0:
          return '0 = keine';
        case 1:
          return '1 = flüchtig/passiv, kaum belastend';
        case 2:
          return '2 = wiederkehrend, belastend, aber steuerbar';
        case 3:
          return '3 = anhaltend, quälend, schwer ablenkbar';
        case 4:
          return '4 = sehr intensiv, überwältigend, grenzwertig steuerbar';
        case 5:
          return '5 = akute Handlungsimpulse, starker Drang zur Umsetzung';
        case 6:
          return '6 = konkreter Plan / unmittelbare Gefährdung';
        default:
          return '$level';
      }
    }
    switch (level) {
      case 0:
        return '0 = none';
      case 1:
        return '1 = fleeting/passive, barely distressing';
      case 2:
        return '2 = recurring, distressing, but manageable';
      case 3:
        return '3 = persistent, painful, hard to distract';
      case 4:
        return '4 = very intense, overwhelming, borderline controllable';
      case 5:
        return '5 = acute impulses to act, strong urge to act';
      case 6:
        return '6 = concrete plan / immediate danger';
      default:
        return '$level';
    }
  }
}
