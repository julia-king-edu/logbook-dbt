import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../l10n/app_localizations.dart';

/// Date navigation bar for selecting past or current days (no future dates).
class DaySelector extends StatelessWidget {
  const DaySelector({
    super.key,
    required this.date,
    required this.onChanged,
    this.onOpenSettings,
    this.settingsExpanded = false,
  });

  final DateTime date;
  final ValueChanged<DateTime> onChanged;
  final VoidCallback? onOpenSettings;
  final bool settingsExpanded;

  DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  bool get _isTodayOrFuture {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return !_dateOnly(date).isBefore(today);
  }

  Future<void> _pick(BuildContext context) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final initial = _dateOnly(date).isAfter(today) ? today : _dateOnly(date);
    final picked = await showDatePicker(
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
    if (picked != null) {
      onChanged(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final canAdvance = _dateOnly(date).isBefore(today);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: LogbookPaddings.padSmall,
        vertical: LogbookPaddings.padTiny,
      ),
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
        border: Border.all(color: LogbookColors.panelLight),
      ),
      child: Row(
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
                    l10n.formatShortDate(date),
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
            Padding(
              padding: const EdgeInsets.only(right: 4),
              child: TextButton(
                style: TextButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  backgroundColor: LogbookColors.aqua.withValues(alpha: .15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(LogbookRadii.small),
                  ),
                ),
                onPressed: () => onChanged(today),
                child: Text(
                  l10n.jumpToToday,
                  style: TextStyle(
                    color: LogbookColors.aqua,
                    fontSize: LogbookFontSizes.textSmall,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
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
          if (onOpenSettings != null)
            IconButton(
              tooltip: l10n.navSetup,
              onPressed: onOpenSettings,
              icon: Icon(
                Icons.tune_rounded,
                color: settingsExpanded
                    ? LogbookColors.aqua
                    : LogbookColors.muted,
                size: 20,
              ),
            ),
        ],
      ),
    );
  }
}
