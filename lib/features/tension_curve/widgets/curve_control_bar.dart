import 'package:flutter/material.dart';

import '../../../app/theme/logbook_theme.dart';
import '../../../l10n/app_localizations.dart';

class TensionCurveControlBar extends StatelessWidget {
  const TensionCurveControlBar({
    super.key,
    required this.selectedHour,
    required this.hourLabel,
    required this.isViewingToday,
    required this.currentCycleHour,
    required this.currentTension,
    required this.isLocked,
    required this.onStepHour,
    required this.onSelectNow,
    required this.onDeletePoint,
    required this.onSetPoint,
  });

  final int selectedHour;
  final String hourLabel;
  final bool isViewingToday;
  final int currentCycleHour;
  final int? currentTension;
  final bool isLocked;
  final ValueChanged<int> onStepHour;
  final VoidCallback onSelectNow;
  final VoidCallback onDeletePoint;
  final ValueChanged<int> onSetPoint;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: LogbookColors.panel,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
        border: Border.all(color: LogbookColors.panelLight),
      ),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                visualDensity: VisualDensity.compact,
                onPressed: selectedHour > 0 ? () => onStepHour(-1) : null,
                icon: const Icon(Icons.chevron_left_rounded),
              ),
              Text(
                hourLabel,
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textMedium,
                ),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                onPressed: selectedHour < 23 ? () => onStepHour(1) : null,
                icon: const Icon(Icons.chevron_right_rounded),
              ),
              if (isViewingToday && selectedHour != currentCycleHour)
                TextButton(
                  style: TextButton.styleFrom(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    backgroundColor: LogbookColors.aqua.withValues(alpha: .15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(LogbookRadii.small),
                    ),
                  ),
                  onPressed: onSelectNow,
                  child: Text(
                    AppLocalizations.of(context).nowButton,
                    style: TextStyle(
                      color: LogbookColors.aqua,
                      fontSize: LogbookFontSizes.textTiny,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              const Spacer(),
              if (currentTension != null)
                Text(
                  '$currentTension/10',
                  style: TextStyle(
                    color: currentTension! >= 7
                        ? LogbookColors.coral
                        : LogbookColors.aqua,
                    fontWeight: FontWeight.w700,
                    fontSize: LogbookFontSizes.textMedium,
                  ),
                ),
              if (currentTension != null)
                wrapLockedOpacity(
                  enabled: isLocked,
                  child: IconButton(
                    visualDensity: VisualDensity.compact,
                    onPressed: isLocked ? null : onDeletePoint,
                    icon: Icon(
                      Icons.delete_outline_rounded,
                      size: 18,
                      color: LogbookColors.muted,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          wrapLockedOpacity(
            enabled: isLocked,
            child: Row(
              children: List.generate(10, (index) {
                final level = index + 1;
                final isSelected = currentTension == level;
                final accent =
                    level >= 7 ? LogbookColors.coral : LogbookColors.aqua;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(LogbookRadii.small),
                      onTap: isLocked
                          ? null
                          : () {
                              if (isSelected) {
                                onDeletePoint();
                              } else {
                                onSetPoint(level);
                              }
                            },
                      child: Container(
                        height: 32,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? accent.withValues(alpha: .22)
                              : (isLocked
                                  ? Colors.transparent
                                  : LogbookColors.ink),
                          borderRadius:
                              BorderRadius.circular(LogbookRadii.small),
                          border: Border.all(
                            color: isSelected
                                ? accent
                                : (isLocked
                                    ? Colors.transparent
                                    : LogbookColors.panelLight),
                          ),
                        ),
                        child: Text(
                          '$level',
                          style: TextStyle(
                            color: isSelected ? accent : LogbookColors.mint,
                            fontWeight:
                                isSelected ? FontWeight.w700 : FontWeight.w500,
                            fontSize: LogbookFontSizes.textSmall,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

class TensionCurveLegend extends StatelessWidget {
  const TensionCurveLegend({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: LogbookColors.mint,
            shape: BoxShape.circle,
            border: Border.all(color: LogbookColors.ink, width: 2),
          ),
        ),
        const SizedBox(width: LogbookGaps.small),
        Text(
          l10n.loggedTension,
          style: TextStyle(
            color: LogbookColors.muted,
            fontSize: LogbookFontSizes.textSmall,
          ),
        ),
        const SizedBox(width: LogbookGaps.large),
        Container(
          width: 14,
          height: 2.5,
          color: LogbookColors.panelLight,
        ),
        const SizedBox(width: 6),
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: LogbookColors.mint,
            shape: BoxShape.circle,
            border: Border.all(color: LogbookColors.coral, width: 2),
          ),
        ),
        const SizedBox(width: LogbookGaps.small),
        Text(
          l10n.groundingThreshold,
          style: TextStyle(
            color: LogbookColors.muted,
            fontSize: LogbookFontSizes.textSmall,
          ),
        ),
      ],
    );
  }
}
