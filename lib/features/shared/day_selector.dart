import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/utils/date_key.dart';
import '../../l10n/app_localizations.dart';
import '../../l10n/app_localizations_extras.dart';

DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

/// Opens a themed calendar picker clamped to `2020..today` (using [dayStartHour]).
Future<DateTime?> showLogbookDatePicker(
  BuildContext context,
  DateTime currentDate, {
  int dayStartHour = 0,
}) {
  final today = currentCycleDate(dayStartHour);
  final initial = _dateOnly(currentDate).isAfter(today)
      ? today
      : _dateOnly(currentDate);
  return showDatePicker(
    context: context,
    initialDate: initial,
    firstDate: DateTime(2020),
    lastDate: today,
    builder: (context, child) => Theme(
      data: Theme.of(context).copyWith(
        colorScheme: ColorScheme.fromSeed(
          seedColor: LogbookColors.aqua,
          brightness: LogbookColors.brightness,
          surface: LogbookColors.deepTeal,
        ),
      ),
      child: child!,
    ),
  );
}

/// Shared top bar container that separates the date/week selector box from the
/// app-settings toggle box on the right.
class _DateBarWithSettingsBox extends StatelessWidget {
  const _DateBarWithSettingsBox({
    required this.selectorChild,
    this.onOpenSettings,
    this.settingsExpanded = false,
    this.trailingBoxChild,
    this.isLocked,
    this.canToggleLock = false,
    this.onToggleLock,
  });

  final Widget selectorChild;
  final VoidCallback? onOpenSettings;
  final bool settingsExpanded;
  final Widget? trailingBoxChild;
  final bool? isLocked;
  final bool canToggleLock;
  final VoidCallback? onToggleLock;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final showLockBox = isLocked != null;
    final locked = isLocked ?? false;
    final settingsButton = onOpenSettings != null
        ? IconButton(
            tooltip: l10n.navSetup,
            onPressed: onOpenSettings,
            icon: Icon(
              Icons.tune_rounded,
              color: settingsExpanded
                  ? LogbookColors.aqua
                  : LogbookColors.muted,
              size: 20,
            ),
          )
        : null;

    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: LogbookPaddings.padSmall,
              vertical: LogbookPaddings.padTiny,
            ),
            decoration: BoxDecoration(
              color: LogbookColors.deepTeal,
              borderRadius: BorderRadius.circular(LogbookRadii.card),
              border: Border.all(color: LogbookColors.panelLight),
            ),
            child: selectorChild,
          ),
        ),
        if (showLockBox) ...[
          const SizedBox(width: LogbookGaps.small),
          Container(
            padding: const EdgeInsets.all(LogbookPaddings.padTiny),
            decoration: BoxDecoration(
              color: locked ? LogbookColors.panel : LogbookColors.deepTeal,
              borderRadius: BorderRadius.circular(LogbookRadii.card),
              border: Border.all(
                color: locked ? LogbookColors.amber : LogbookColors.panelLight,
              ),
            ),
            child: IconButton(
              tooltip: !canToggleLock
                  ? l10n.lockPageOpenTooltip
                  : (locked
                      ? l10n.lockPageLockedTooltip
                      : l10n.lockPageUnlockedTooltip),
              onPressed:
                  (canToggleLock && !settingsExpanded) ? onToggleLock : null,
              icon: Icon(
                locked ? Icons.lock_rounded : Icons.lock_open_rounded,
                color: !canToggleLock
                    ? LogbookColors.muted
                    : (locked ? LogbookColors.amber : LogbookColors.mint),
                size: 20,
              ),
            ),
          ),
        ] else if (trailingBoxChild != null) ...[
          const SizedBox(width: LogbookGaps.small),
          Container(
            padding: const EdgeInsets.all(LogbookPaddings.padTiny),
            decoration: BoxDecoration(
              color: LogbookColors.deepTeal,
              borderRadius: BorderRadius.circular(LogbookRadii.card),
              border: Border.all(color: LogbookColors.panelLight),
            ),
            child: trailingBoxChild,
          ),
        ],
        if (settingsButton != null) ...[
          const SizedBox(width: LogbookGaps.small),
          Container(
            padding: const EdgeInsets.all(LogbookPaddings.padTiny),
            decoration: BoxDecoration(
              color: settingsExpanded
                  ? LogbookColors.panel
                  : LogbookColors.deepTeal,
              borderRadius: BorderRadius.circular(LogbookRadii.card),
              border: Border.all(
                color: settingsExpanded
                    ? LogbookColors.aqua
                    : LogbookColors.panelLight,
              ),
            ),
            child: settingsButton,
          ),
        ],
      ],
    );
  }
}

/// Date navigation bar for selecting past or current days (no future dates).
class DaySelector extends StatelessWidget {
  const DaySelector({
    super.key,
    required this.date,
    required this.onChanged,
    this.dayStartHour = 0,
    this.onOpenSettings,
    this.settingsExpanded = false,
    this.isLocked,
    this.canToggleLock = false,
    this.onToggleLock,
  });

  final DateTime date;
  final ValueChanged<DateTime> onChanged;
  final int dayStartHour;
  final VoidCallback? onOpenSettings;
  final bool settingsExpanded;
  final bool? isLocked;
  final bool canToggleLock;
  final VoidCallback? onToggleLock;

  bool get _isTodayOrFuture {
    final today = currentCycleDate(dayStartHour);
    return !_dateOnly(date).isBefore(today);
  }

  Future<void> _pick(BuildContext context) async {
    final picked = await showLogbookDatePicker(
      context,
      date,
      dayStartHour: dayStartHour,
    );
    if (picked != null) {
      onChanged(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final today = currentCycleDate(dayStartHour);
    final canAdvance = _dateOnly(date).isBefore(today);

    return _DateBarWithSettingsBox(
      onOpenSettings: onOpenSettings,
      settingsExpanded: settingsExpanded,
      isLocked: isLocked,
      canToggleLock: canToggleLock,
      onToggleLock: onToggleLock,
      selectorChild: Row(
        children: [
          IconButton(
            tooltip: l10n.previousDayTooltip,
            onPressed: settingsExpanded
                ? null
                : () => onChanged(date.subtract(const Duration(days: 1))),
            icon: Icon(
              Icons.chevron_left_rounded,
              color: settingsExpanded
                  ? LogbookColors.muted.withValues(alpha: .4)
                  : LogbookColors.mint,
            ),
          ),
          Expanded(
            child: InkWell(
              onTap: settingsExpanded ? null : () => _pick(context),
              borderRadius: BorderRadius.circular(LogbookRadii.small),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 15,
                    color: LogbookColors.aqua,
                  ),
                  const SizedBox(width: LogbookGaps.small),
                  Text(
                    l10n.formatShortDate(date, currentYear: today.year),
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: LogbookFontSizes.textMedium,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (!_isTodayOrFuture && !settingsExpanded)
            _JumpToTodayChip(
              label: l10n.jumpToToday,
              onPressed: () => onChanged(today),
            ),
          IconButton(
            tooltip: l10n.nextDayTooltip,
            onPressed: (!settingsExpanded && canAdvance)
                ? () {
                    final next = date.add(const Duration(days: 1));
                    onChanged(_dateOnly(next).isAfter(today) ? today : next);
                  }
                : null,
            icon: Icon(
              Icons.chevron_right_rounded,
              color: (!settingsExpanded && canAdvance)
                  ? LogbookColors.mint
                  : LogbookColors.muted.withValues(alpha: .4),
            ),
          ),
        ],
      ),
    );
  }
}

/// Week navigation bar for selecting past or current weeks, with tap-to-jump
/// calendar picker and a separate settings box.
String formatWeekRangeLabel(DateTime monday, {int? currentYear}) {
  final sunday = monday.add(const Duration(days: 6));
  String pad2(int value) => value.toString().padLeft(2, '0');
  final startDay = pad2(monday.day);
  final startMonth = pad2(monday.month);
  final endDay = pad2(sunday.day);
  final endMonth = pad2(sunday.month);
  final startYear = pad2(monday.year % 100);
  final endYear = pad2(sunday.year % 100);
  final refYear = currentYear ?? DateTime.now().year;

  final startStr = monday.year == sunday.year
      ? '$startDay.$startMonth'
      : '$startDay.$startMonth.$startYear';
  final endStr = sunday.year == refYear
      ? '$endDay.$endMonth'
      : '$endDay.$endMonth.$endYear';
  return '$startStr - $endStr';
}

class WeekSelector extends StatelessWidget {
  const WeekSelector({
    super.key,
    required this.date,
    required this.onChanged,
    this.dayStartHour = 0,
    this.weekStartDay = DateTime.monday,
    this.onOpenSettings,
    this.settingsExpanded = false,
    this.trailingBoxChild,
    this.isLocked,
    this.canToggleLock = false,
    this.onToggleLock,
  });

  final DateTime date;
  final ValueChanged<DateTime> onChanged;
  final int dayStartHour;
  final int weekStartDay;
  final VoidCallback? onOpenSettings;
  final bool settingsExpanded;
  final Widget? trailingBoxChild;
  final bool? isLocked;
  final bool canToggleLock;
  final VoidCallback? onToggleLock;

  DateTime get _selectedMonday =>
      weekStartFor(_dateOnly(date), weekStartDay: weekStartDay);

  Future<void> _pick(BuildContext context) async {
    final picked = await showLogbookDatePicker(
      context,
      date,
      dayStartHour: dayStartHour,
    );
    if (picked != null) {
      onChanged(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final monday = _selectedMonday;
    final today = currentCycleDate(dayStartHour);
    final currentMonday = weekStartFor(today, weekStartDay: weekStartDay);
    final canAdvance = monday.isBefore(currentMonday);
    final label = formatWeekRangeLabel(monday, currentYear: today.year);

    return _DateBarWithSettingsBox(
      onOpenSettings: onOpenSettings,
      settingsExpanded: settingsExpanded,
      trailingBoxChild: trailingBoxChild,
      isLocked: isLocked,
      canToggleLock: canToggleLock,
      onToggleLock: onToggleLock,
      selectorChild: Row(
        children: [
          IconButton(
            onPressed: settingsExpanded
                ? null
                : () => onChanged(monday.subtract(const Duration(days: 7))),
            icon: Icon(
              Icons.chevron_left_rounded,
              color: settingsExpanded
                  ? LogbookColors.muted.withValues(alpha: .4)
                  : LogbookColors.mint,
            ),
          ),
          Expanded(
            child: InkWell(
              onTap: settingsExpanded ? null : () => _pick(context),
              borderRadius: BorderRadius.circular(LogbookRadii.small),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 15,
                    color: LogbookColors.aqua,
                  ),
                  const SizedBox(width: LogbookGaps.small),
                  Flexible(
                    child: Text(
                      label,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: LogbookFontSizes.textMedium,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (canAdvance && !settingsExpanded)
            _JumpToTodayChip(
              label: l10n.jumpToToday,
              onPressed: () => onChanged(today),
            ),
          IconButton(
            onPressed: (!settingsExpanded && canAdvance)
                ? () {
                    final next = monday.add(const Duration(days: 7));
                    onChanged(!next.isBefore(currentMonday) ? today : next);
                  }
                : null,
            icon: Icon(
              Icons.chevron_right_rounded,
              color: (!settingsExpanded && canAdvance)
                  ? LogbookColors.mint
                  : LogbookColors.muted.withValues(alpha: .4),
            ),
          ),
        ],
      ),
    );
  }
}

class _JumpToTodayChip extends StatelessWidget {
  const _JumpToTodayChip({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 4),
      child: TextButton(
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          backgroundColor: LogbookColors.aqua.withValues(alpha: .15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(LogbookRadii.small),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          label,
          style: TextStyle(
            color: LogbookColors.aqua,
            fontSize: LogbookFontSizes.textSmall,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
