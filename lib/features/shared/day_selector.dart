import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../l10n/app_localizations.dart';

class DaySelector extends StatelessWidget {
  const DaySelector({super.key, required this.date, required this.onChanged});

  final DateTime date;
  final ValueChanged<DateTime> onChanged;

  Future<void> _pick(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: date,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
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
            onPressed: () => onChanged(date.subtract(const Duration(days: 1))),
            icon: Icon(
              Icons.chevron_left_rounded,
              color: LogbookColors.mint,
            ),
          ),
          Expanded(
            child: InkWell(
              onTap: () => _pick(context),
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
          IconButton(
            tooltip: l10n.nextDayTooltip,
            onPressed: () => onChanged(date.add(const Duration(days: 1))),
            icon: Icon(
              Icons.chevron_right_rounded,
              color: LogbookColors.mint,
            ),
          ),
        ],
      ),
    );
  }
}
