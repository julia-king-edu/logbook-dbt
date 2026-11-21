import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/models/daily_log.dart';

/// Shared 2- or 3-state selector row (`✗`, optional `~`, `✓`).
class GoalStatusSelector extends StatelessWidget {
  const GoalStatusSelector({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
    this.enabled = true,
    this.allowPartial = true,
    this.interpretation = 'positive',
    this.titleStyle,
  });

  final String title;
  final GoalStatus? value;
  final ValueChanged<GoalStatus?> onChanged;
  final bool enabled;
  final bool allowPartial;
  final String interpretation; // 'positive', 'negative', 'neutral'
  final TextStyle? titleStyle;

  @override
  Widget build(BuildContext context) {
    final (Color checkColor, Color crossColor) = switch (interpretation) {
      'negative' => (LogbookColors.coral, LogbookColors.positiveGreen),
      'neutral' => (LogbookColors.aqua, LogbookColors.aqua),
      _ => (LogbookColors.positiveGreen, LogbookColors.coral),
    };
    final partialColor =
        interpretation == 'neutral' ? LogbookColors.aqua : LogbookColors.amber;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: LogbookPaddings.padTiny),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style:
                  titleStyle ??
                  const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: LogbookFontSizes.textMedium,
                  ),
            ),
          ),
          const SizedBox(width: LogbookGaps.small),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _GoalStatusButton(
                isSelected: value == GoalStatus.notAchieved,
                activeColor: crossColor,
                enabled: enabled,
                onTap: enabled
                    ? () => onChanged(
                        value == GoalStatus.notAchieved
                            ? null
                            : GoalStatus.notAchieved,
                      )
                    : null,
                builder: (color) =>
                    Icon(Icons.close_rounded, size: 20, color: color),
              ),
              if (allowPartial) ...[
                const SizedBox(width: 6),
                _GoalStatusButton(
                  isSelected: value == GoalStatus.partial,
                  activeColor: partialColor,
                  enabled: enabled,
                  onTap: enabled
                      ? () => onChanged(
                          value == GoalStatus.partial
                              ? null
                              : GoalStatus.partial,
                        )
                      : null,
                  builder: (color) => Text(
                    '~',
                    style: TextStyle(
                      fontSize: LogbookFontSizes.textHuge,
                      fontWeight: FontWeight.w700,
                      height: 1.0,
                      color: color,
                    ),
                  ),
                ),
              ],
              const SizedBox(width: 6),
              _GoalStatusButton(
                isSelected: value == GoalStatus.achieved,
                activeColor: checkColor,
                enabled: enabled,
                onTap: enabled
                    ? () => onChanged(
                        value == GoalStatus.achieved
                            ? null
                            : GoalStatus.achieved,
                      )
                    : null,
                builder: (color) =>
                    Icon(Icons.check_rounded, size: 20, color: color),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GoalStatusButton extends StatelessWidget {
  const _GoalStatusButton({
    required this.isSelected,
    required this.activeColor,
    required this.enabled,
    required this.onTap,
    required this.builder,
  });

  final bool isSelected;
  final Color activeColor;
  final bool enabled;
  final VoidCallback? onTap;
  final Widget Function(Color color) builder;

  @override
  Widget build(BuildContext context) {
    final effectiveColor = enabled
        ? activeColor
        : LogbookColors.muted.withValues(alpha: 0.45);
    return Material(
      color: (enabled && isSelected)
          ? activeColor.withValues(alpha: 0.22)
          : LogbookColors.panel,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(LogbookRadii.small),
        side: BorderSide(
          color: (enabled && isSelected)
              ? activeColor
              : LogbookColors.panelLight,
          width: (enabled && isSelected) ? 2 : 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(LogbookRadii.small),
        child: Container(
          width: 40,
          height: 36,
          alignment: Alignment.center,
          child: builder(effectiveColor),
        ),
      ),
    );
  }
}

/// Read-only 34x34 status badge for the Goals tab.
class GoalStatusBadge extends StatelessWidget {
  const GoalStatusBadge({super.key, required this.status});

  final GoalStatus? status;

  @override
  Widget build(BuildContext context) {
    final Color? color = switch (status) {
      GoalStatus.achieved => LogbookColors.positiveGreen,
      GoalStatus.partial => LogbookColors.amber,
      GoalStatus.notAchieved => LogbookColors.coral,
      null => null,
    };

    return Container(
      width: 34,
      height: 34,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color != null
            ? color.withValues(alpha: .16)
            : LogbookColors.panel,
        borderRadius: BorderRadius.circular(LogbookRadii.small),
        border: Border.all(color: color ?? LogbookColors.panelLight),
      ),
      child: switch (status) {
        GoalStatus.achieved => Icon(
          Icons.check_rounded,
          color: color,
          size: 20,
        ),
        GoalStatus.partial => Text(
          '~',
          style: TextStyle(
            color: color,
            fontSize: LogbookFontSizes.textHuge,
            fontWeight: FontWeight.w700,
            height: 1.0,
          ),
        ),
        GoalStatus.notAchieved => Icon(
          Icons.close_rounded,
          color: color,
          size: 20,
        ),
        null => null,
      },
    );
  }
}
