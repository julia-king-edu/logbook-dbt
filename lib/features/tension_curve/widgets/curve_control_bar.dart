import 'package:flutter/material.dart';

import '../../../app/theme/logbook_theme.dart';
import '../../../l10n/app_localizations.dart';
import 'tension_curve_painter.dart';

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
    this.currentCrisisStatus,
    this.canStepLeft,
    this.canStepRight,
    this.showNowButton,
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
  final CrisisPointStatus? currentCrisisStatus;
  final bool? canStepLeft;
  final bool? canStepRight;
  final bool? showNowButton;

  Color _accentFor(int level) {
    if (level < 7) return LogbookColors.aqua;
    if (currentTension == level && currentCrisisStatus != null) {
      return switch (currentCrisisStatus!) {
        CrisisPointStatus.general => LogbookColors.purple,
        CrisisPointStatus.dissociation => LogbookColors.amber,
        CrisisPointStatus.unanalyzed => LogbookColors.coral,
      };
    }
    return LogbookColors.coral;
  }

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
          LayoutBuilder(
            builder: (context, constraints) => FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: ConstrainedBox(
                constraints: BoxConstraints(minWidth: constraints.maxWidth),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 32,
                            minHeight: 32,
                          ),
                          style: IconButton.styleFrom(
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          visualDensity: VisualDensity.compact,
                          onPressed:
                              (canStepLeft ?? (selectedHour > 0))
                                  ? () => onStepHour(-1)
                                  : null,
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
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 32,
                            minHeight: 32,
                          ),
                          style: IconButton.styleFrom(
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          visualDensity: VisualDensity.compact,
                          onPressed:
                              (canStepRight ?? (selectedHour < 23))
                                  ? () => onStepHour(1)
                                  : null,
                          icon: const Icon(Icons.chevron_right_rounded),
                        ),
                        if (showNowButton ??
                            (isViewingToday && selectedHour != currentCycleHour))
                          TextButton(
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              backgroundColor:
                                  LogbookColors.aqua.withValues(alpha: .15),
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(LogbookRadii.small),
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
                      ],
                    ),
                    if (currentTension != null)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '$currentTension/10',
                            style: TextStyle(
                              color: _accentFor(currentTension!),
                              fontWeight: FontWeight.w700,
                              fontSize: LogbookFontSizes.textMedium,
                            ),
                          ),
                          const SizedBox(width: 4),
                          wrapLockedOpacity(
                            enabled: isLocked,
                            child: IconButton(
                              key: const ValueKey('delete_hour_points'),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(
                                minWidth: 28,
                                minHeight: 28,
                              ),
                              style: IconButton.styleFrom(
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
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
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          wrapLockedOpacity(
            enabled: isLocked,
            child: Row(
              children: [
                for (var index = 0; index < 10; index++) ...[
                  if (index == 6)
                    Container(
                      width: 2,
                      height: 24,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        color: LogbookColors.mint.withValues(alpha: .45),
                        borderRadius: BorderRadius.circular(1),
                      ),
                    ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 1.5),
                      child: Builder(
                        builder: (context) {
                          final level = index + 1;
                          final isSelected = currentTension == level;
                          final accent = _accentFor(level);
                          return InkWell(
                            borderRadius:
                                BorderRadius.circular(LogbookRadii.small),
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
                                borderRadius: BorderRadius.circular(
                                  LogbookRadii.small,
                                ),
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
                                  color: isSelected
                                      ? accent
                                      : LogbookColors.mint,
                                  fontWeight: isSelected
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  fontSize: LogbookFontSizes.textSmall,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TensionCurveLegend extends StatelessWidget {
  const TensionCurveLegend({
    super.key,
    this.showDissociation = false,
  });

  final bool showDissociation;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Wrap(
      spacing: LogbookGaps.medium,
      runSpacing: 6,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '(<7):',
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textSmall,
              ),
            ),
            const SizedBox(width: LogbookGaps.tiny),
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: LogbookColors.ink,
                shape: BoxShape.circle,
                border: Border.all(color: LogbookColors.aqua, width: 2),
              ),
            ),
            const SizedBox(width: LogbookGaps.tiny),
            Text(
              l10n.curveLegendTension,
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textSmall,
              ),
            ),
          ],
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '(≥7):',
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: LogbookFontSizes.textSmall,
                ),
              ),
              const SizedBox(width: LogbookGaps.tiny),
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: LogbookColors.ink,
                  shape: BoxShape.circle,
                  border: Border.all(color: LogbookColors.purple, width: 2),
                ),
              ),
              const SizedBox(width: LogbookGaps.tiny),
              Text(
                l10n.curveLegendHighTension,
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: LogbookFontSizes.textSmall,
                ),
              ),
              const SizedBox(width: LogbookGaps.small),
              if (showDissociation) ...[
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: LogbookColors.ink,
                    shape: BoxShape.circle,
                    border: Border.all(color: LogbookColors.amber, width: 2),
                  ),
                ),
                const SizedBox(width: LogbookGaps.tiny),
                Text(
                  l10n.curveLegendDissociation,
                  style: TextStyle(
                    color: LogbookColors.muted,
                    fontSize: LogbookFontSizes.textSmall,
                  ),
                ),
                const SizedBox(width: LogbookGaps.small),
              ],
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: LogbookColors.ink,
                  shape: BoxShape.circle,
                  border: Border.all(color: LogbookColors.coral, width: 2),
                ),
              ),
              const SizedBox(width: LogbookGaps.tiny),
              Text(
                l10n.curveLegendNotAnalyzed,
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: LogbookFontSizes.textSmall,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
