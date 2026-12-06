import 'package:flutter/material.dart';

import '../../../app/theme/logbook_theme.dart';
import '../../../core/models/slider_polarity.dart';
import '../../../l10n/app_localizations.dart';

Color protocolSliderColor(int value, int max, SliderPolarity polarity) {
  if (max <= 0) return LogbookColors.aqua;
  final progress = value / max;
  if (polarity == SliderPolarity.neutral) return LogbookColors.aqua;
  final semanticProgress = polarity == SliderPolarity.positive
      ? 1 - progress
      : progress;
  if (semanticProgress <= .65) {
    return Color.lerp(
      LogbookColors.positiveGreen,
      LogbookColors.amber,
      semanticProgress / .65,
    )!;
  }
  return Color.lerp(
    LogbookColors.amber,
    LogbookColors.coral,
    (semanticProgress - .65) / .35,
  )!;
}

class ProtocolSectionCard extends StatelessWidget {
  const ProtocolSectionCard({
    super.key,
    required this.title,
    required this.icon,
    required this.child,
    required this.isLocked,
    this.badge,
  });

  final String title;
  final IconData icon;
  final Widget child;
  final bool isLocked;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: LogbookColors.deepTeal,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(LogbookRadii.card),
        side: BorderSide(color: LogbookColors.panelLight),
      ),
      child: ExpansionTile(
        shape: const Border(),
        collapsedShape: const Border(),
        initiallyExpanded: true,
        tilePadding: LogbookInsets.sectionHeader,
        childrenPadding: LogbookInsets.sectionBody,
        leading: Icon(icon, color: LogbookColors.aqua),
        title: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textLarge,
                ),
              ),
            ),
            if (badge != null)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: LogbookColors.panel,
                  borderRadius: BorderRadius.circular(LogbookRadii.small),
                  border: Border.all(color: LogbookColors.panelLight),
                ),
                child: Text(
                  badge!,
                  style: TextStyle(
                    color: LogbookColors.muted,
                    fontSize: LogbookFontSizes.textTiny,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
          ],
        ),
        children: [
          AbsorbPointer(
            absorbing: isLocked,
            child: child,
          ),
        ],
      ),
    );
  }
}

class ProtocolLockedReadOnlyValue extends StatelessWidget {
  const ProtocolLockedReadOnlyValue({
    super.key,
    required this.dayKey,
    required this.raw,
    this.textAlign = TextAlign.start,
  });

  final int dayKey;
  final String raw;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    final trimmed = raw.trim();
    final emptyText = AppLocalizations.of(context).notRecorded;
    final isNumberAlign = textAlign != TextAlign.start;
    final field = TextFormField(
      key: ValueKey('locked_${dayKey}_${textAlign.name}_$trimmed'),
      initialValue: trimmed.isNotEmpty ? trimmed : emptyText,
      readOnly: true,
      enabled: false,
      minLines: 1,
      maxLines: isNumberAlign ? 1 : 3,
      textAlign: textAlign,
      style: TextStyle(
        fontSize: LogbookFontSizes.textMedium,
        height: 1.35,
        color: trimmed.isNotEmpty
            ? Theme.of(context).colorScheme.onSurface
            : LogbookColors.muted,
      ),
      decoration: InputDecoration(
        isDense: true,
        contentPadding: isNumberAlign
            ? const EdgeInsets.symmetric(horizontal: 8, vertical: 8)
            : const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        filled: true,
        fillColor: Colors.transparent,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(LogbookRadii.medium),
          borderSide: BorderSide(color: LogbookColors.panelLight),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(LogbookRadii.medium),
          borderSide: BorderSide(color: LogbookColors.panelLight),
        ),
      ),
    );
    final boxed = LockedStripedBackground(
      borderRadius: LogbookRadii.medium,
      child: field,
    );
    return wrapLockedTextOpacity(
      enabled: true,
      child: isNumberAlign ? SizedBox(width: 116, child: boxed) : boxed,
    );
  }
}

class ProtocolBinaryChoiceRow extends StatelessWidget {
  const ProtocolBinaryChoiceRow({
    super.key,
    required this.title,
    required this.value,
    required this.interpretation,
    required this.isLocked,
    required this.onChanged,
    this.enabled = true,
    this.titleStyle,
  });

  final String title;
  final bool? value;
  final String interpretation;
  final bool isLocked;
  final ValueChanged<bool?> onChanged;
  final bool enabled;
  final TextStyle? titleStyle;

  @override
  Widget build(BuildContext context) {
    final (checkColor, crossColor) = switch (interpretation) {
      'negative' => (LogbookColors.coral, LogbookColors.positiveGreen),
      'neutral' => (LogbookColors.aqua, LogbookColors.aqua),
      _ => (LogbookColors.positiveGreen, LogbookColors.coral),
    };

    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: LogbookPaddings.padTiny,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style: titleStyle ??
                  const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: LogbookFontSizes.textMedium,
                  ),
            ),
          ),
          wrapLockedOpacity(
            enabled: isLocked,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _BinaryButton(
                  isSelected: value == false,
                  activeColor: crossColor,
                  icon: Icons.close_rounded,
                  enabled: enabled,
                  onTap: enabled
                      ? () => onChanged(value == false ? null : false)
                      : null,
                ),
                const SizedBox(width: LogbookGaps.small),
                _BinaryButton(
                  isSelected: value == true,
                  activeColor: checkColor,
                  icon: Icons.check_rounded,
                  enabled: enabled,
                  onTap: enabled
                      ? () => onChanged(value == true ? null : true)
                      : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BinaryButton extends StatelessWidget {
  const _BinaryButton({
    required this.isSelected,
    required this.activeColor,
    required this.icon,
    required this.onTap,
    required this.enabled,
  });

  final bool isSelected;
  final Color activeColor;
  final IconData icon;
  final VoidCallback? onTap;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final effectiveColor =
        enabled ? activeColor : LogbookColors.muted.withValues(alpha: 0.45);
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
          width: 44,
          height: 36,
          alignment: Alignment.center,
          child: Icon(
            icon,
            size: 20,
            color: effectiveColor,
          ),
        ),
      ),
    );
  }
}

class ProtocolSliderItem extends StatelessWidget {
  const ProtocolSliderItem({
    super.key,
    required this.title,
    required this.subtitle,
    required this.value,
    this.min = 0,
    required this.max,
    required this.polarity,
    required this.isLocked,
    this.customColor,
    this.activeLabel,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final int? value;
  final int min;
  final int max;
  final SliderPolarity polarity;
  final bool isLocked;
  final Color? customColor;
  final String? activeLabel;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    final effectiveColor = value != null
        ? (customColor ?? protocolSliderColor(value!, max, polarity))
        : LogbookColors.aqua;
    final hasActiveLabel = activeLabel != null && activeLabel!.trim().isNotEmpty;
    return Padding(
      padding: const EdgeInsets.only(bottom: LogbookPaddings.padMedium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: LogbookFontSizes.textMedium,
                ),
              ),
              const SizedBox(width: LogbookGaps.small),
              if (value != null) ...[
                Expanded(
                  child: hasActiveLabel
                      ? Text(
                          '${activeLabel!.trim()} · ',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.end,
                          style: TextStyle(
                            color: effectiveColor,
                            fontWeight: FontWeight.w600,
                            fontSize: LogbookFontSizes.textMedium,
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
                Text(
                  '$value / $max',
                  style: TextStyle(
                    color: effectiveColor,
                    fontWeight: FontWeight.w700,
                    fontSize: LogbookFontSizes.textMedium,
                  ),
                ),
                const SizedBox(width: 4),
                InkWell(
                  onTap: () => onChanged(null),
                  borderRadius: BorderRadius.circular(LogbookRadii.pill),
                  child: Padding(
                    padding: const EdgeInsets.all(2),
                    child: Icon(
                      Icons.close,
                      size: 16,
                      color: LogbookColors.muted,
                    ),
                  ),
                ),
              ] else ...[
                const Spacer(),
                Text(
                  '—',
                  style: TextStyle(
                    color: LogbookColors.muted,
                    fontWeight: FontWeight.w700,
                    fontSize: LogbookFontSizes.textMedium,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: TextStyle(
              color: LogbookColors.muted,
              fontSize: LogbookFontSizes.textSmall,
            ),
          ),
          LayoutBuilder(
            builder: (context, constraints) {
              return Listener(
                behavior: HitTestBehavior.translucent,
                onPointerDown: (event) {
                  if (value == null) {
                    final dx = (event.localPosition.dx - 24)
                        .clamp(0.0, constraints.maxWidth - 48);
                    final frac = dx / (constraints.maxWidth - 48);
                    final next = (min + frac * (max - min)).round();
                    onChanged(next);
                  }
                },
                child: wrapLockedOpacity(
                  enabled: isLocked,
                  child: SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      trackHeight: 4,
                      activeTrackColor: value != null
                          ? effectiveColor
                          : LogbookColors.panelLight,
                      inactiveTrackColor: LogbookColors.panelLight,
                      thumbColor: effectiveColor,
                      thumbShape: value == null
                          ? const _EmptyThumbShape()
                          : const RoundSliderThumbShape(enabledThumbRadius: 10),
                    ),
                    child: Slider(
                      value: (value ?? min)
                          .toDouble()
                          .clamp(min.toDouble(), max.toDouble()),
                      min: min.toDouble(),
                      max: max.toDouble(),
                      divisions: max - min,
                      onChanged: (next) => onChanged(next.round()),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class ProtocolInlineSliderItem extends StatelessWidget {
  const ProtocolInlineSliderItem({
    super.key,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.max,
    required this.polarity,
    required this.isLocked,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final int? value;
  final int max;
  final SliderPolarity polarity;
  final bool isLocked;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    final effectiveColor = value != null
        ? protocolSliderColor(value!, max, polarity)
        : LogbookColors.mint;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: LogbookFontSizes.textMedium,
                ),
              ),
            ),
            if (value != null) ...[
              Text(
                '$value / $max',
                style: TextStyle(
                  color: effectiveColor,
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textMedium,
                ),
              ),
              const SizedBox(width: 4),
              InkWell(
                onTap: () => onChanged(null),
                borderRadius: BorderRadius.circular(LogbookRadii.pill),
                child: Padding(
                  padding: const EdgeInsets.all(2),
                  child: Icon(
                    Icons.close,
                    size: 16,
                    color: LogbookColors.muted,
                  ),
                ),
              ),
            ] else ...[
              Text(
                '—',
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textMedium,
                ),
              ),
            ],
          ],
        ),
        Text(
          subtitle,
          style: TextStyle(
            color: LogbookColors.muted,
            fontSize: LogbookFontSizes.textSmall,
          ),
        ),
        LayoutBuilder(
          builder: (context, constraints) {
            return Listener(
              behavior: HitTestBehavior.translucent,
              onPointerDown: (event) {
                if (value == null) {
                  final dx = (event.localPosition.dx - 24)
                      .clamp(0.0, constraints.maxWidth - 48);
                  final frac = dx / (constraints.maxWidth - 48);
                  final next = (frac * max).round();
                  onChanged(next);
                }
              },
              child: wrapLockedOpacity(
                enabled: isLocked,
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 4,
                    activeTrackColor: value != null
                        ? effectiveColor
                        : LogbookColors.panelLight,
                    inactiveTrackColor: LogbookColors.panelLight,
                    thumbColor: effectiveColor,
                    thumbShape: value == null
                        ? const _EmptyThumbShape()
                        : const RoundSliderThumbShape(enabledThumbRadius: 10),
                  ),
                  child: Slider(
                    value: (value ?? 0).toDouble().clamp(0, max.toDouble()),
                    min: 0,
                    max: max.toDouble(),
                    divisions: max,
                    onChanged: (next) => onChanged(next.round()),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _EmptyThumbShape extends SliderComponentShape {
  const _EmptyThumbShape();

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) => Size.zero;

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    TextDirection textDirection = TextDirection.ltr,
    double value = 0.0,
    double textScaleFactor = 1.0,
    Size sizeWithOverflow = Size.zero,
  }) {}
}
