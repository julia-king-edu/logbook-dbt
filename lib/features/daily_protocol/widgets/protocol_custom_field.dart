import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../app/theme/logbook_theme.dart';
import '../../../core/models/daily_log.dart';
import '../../../core/models/log_item_config.dart';
import '../../../core/models/slider_polarity.dart';
import '../../shared/goal_status_widgets.dart';
import 'protocol_controls.dart';

class ProtocolCustomFieldWidget extends StatelessWidget {
  const ProtocolCustomFieldWidget({
    super.key,
    required this.item,
    required this.currentLog,
    required this.isLocked,
    required this.numberControllerFor,
    required this.onCustomValuesChanged,
  });

  final LogItemConfig item;
  final DailyProtocolLog currentLog;
  final bool isLocked;
  final TextEditingController Function(String itemId, String initialText)
      numberControllerFor;
  final void Function(Map<String, dynamic> nextCustomValues, {bool immediate})
      onCustomValuesChanged;

  dynamic _storageValueForGoalStatus(GoalStatus? status) => switch (status) {
    GoalStatus.achieved => true,
    GoalStatus.partial => 'partial',
    GoalStatus.notAchieved => false,
    null => null,
  };

  @override
  Widget build(BuildContext context) {
    final title = item.customTitle ?? item.id;
    final val = currentLog.customValues[item.id];

    switch (item.type) {
      case LogItemType.text:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: LogbookFontSizes.textMedium,
              ),
            ),
            const SizedBox(height: LogbookGaps.tiny),
            if (isLocked)
              ProtocolLockedReadOnlyValue(
                dayKey: currentLog.dayKey,
                raw: val?.toString() ?? '',
              )
            else
              TextFormField(
                initialValue: val?.toString() ?? '',
                minLines: 1,
                maxLines: 3,
                textCapitalization: TextCapitalization.sentences,
                style: const TextStyle(
                  fontSize: LogbookFontSizes.textMedium,
                  height: 1.35,
                ),
                decoration: InputDecoration(
                  hintText: item.hintText.trim().isNotEmpty
                      ? item.hintText.trim()
                      : null,
                  filled: true,
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  fillColor: LogbookColors.editableFieldFill,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(LogbookRadii.medium),
                    borderSide: BorderSide(color: LogbookColors.panelLight),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(LogbookRadii.medium),
                    borderSide: BorderSide(color: LogbookColors.panelLight),
                  ),
                ),
                onChanged: (text) {
                  final map = Map<String, dynamic>.from(currentLog.customValues);
                  map[item.id] = text;
                  onCustomValuesChanged(map);
                },
              ),
          ],
        );
      case LogItemType.scale:
        final currentInt = (val as num?)?.toInt();
        final hasIntermediateLabels = item.valueLabels.keys.any(
          (k) => k != item.min && k != item.max,
        );
        final minLabel = item.valueLabels[item.min];
        final maxLabel = item.valueLabels[item.max];
        final rangeSubtitle =
            '${item.min}${minLabel != null ? ' = $minLabel' : ''} – ${item.max}${maxLabel != null ? ' = $maxLabel' : ''}';
        final polarity = switch (item.interpretation) {
          'positive' => SliderPolarity.positive,
          'neutral' => SliderPolarity.neutral,
          _ => SliderPolarity.negative,
        };
        return ProtocolSliderItem(
          title: title,
          subtitle: rangeSubtitle,
          value: currentInt,
          min: item.min,
          max: item.max,
          polarity: polarity,
          isLocked: isLocked,
          customColor: currentInt != null ? item.colorForValue(currentInt) : null,
          activeLabel: (currentInt != null && hasIntermediateLabels)
              ? item.valueLabels[currentInt]
              : null,
          onChanged: (newVal) {
            final map = Map<String, dynamic>.from(currentLog.customValues);
            if (newVal == null) {
              map.remove(item.id);
            } else {
              map[item.id] = newVal;
            }
            onCustomValuesChanged(map, immediate: true);
          },
        );
      case LogItemType.toggle:
        return GoalStatusSelector(
          title: title,
          enabled: !isLocked,
          value: GoalStatus.fromValue(val),
          allowPartial: item.allowPartial,
          interpretation: item.interpretation,
          onChanged: (status) {
            final map = Map<String, dynamic>.from(currentLog.customValues);
            final stored = _storageValueForGoalStatus(status);
            if (stored == null) {
              map.remove(item.id);
            } else {
              map[item.id] = stored;
            }
            onCustomValuesChanged(map, immediate: true);
          },
        );
      case LogItemType.number:
        final trimmedUnit = item.unit.trim();
        final rangeHint = switch ((item.numberMin, item.numberMax)) {
          (final min?, final max?) => '($min - $max)',
          (final min?, null) => '≥ $min',
          (null, final max?) => '≤ $max',
          (null, null) => null,
        };
        final controller = numberControllerFor(
          item.id,
          val?.toString() ?? '',
        );
        final unitLabel = trimmedUnit.isNotEmpty
            ? Text(
                trimmedUnit,
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: LogbookFontSizes.textMedium,
                  fontWeight: FontWeight.w600,
                ),
              )
            : null;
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
                if (unitLabel != null && item.unitPrefix) ...[
                  unitLabel,
                  const SizedBox(width: LogbookGaps.small),
                ],
                if (isLocked)
                  ProtocolLockedReadOnlyValue(
                    dayKey: currentLog.dayKey,
                    raw: controller.text,
                    textAlign: TextAlign.right,
                  )
                else
                  SizedBox(
                    width: 116,
                    child: TextField(
                      controller: controller,
                      keyboardType: TextInputType.numberWithOptions(
                        signed: item.numberMin == null || item.numberMin! < 0,
                      ),
                      inputFormatters: [
                        if (item.numberMin != null && item.numberMin! >= 0)
                          FilteringTextInputFormatter.digitsOnly
                        else
                          FilteringTextInputFormatter.allow(RegExp(r'[-\d]')),
                      ],
                      decoration: InputDecoration(
                        hintText: rangeHint,
                        isDense: true,
                        filled: true,
                        fillColor: LogbookColors.editableFieldFill,
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(LogbookRadii.medium),
                          borderSide: BorderSide(
                            color: LogbookColors.panelLight,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(LogbookRadii.medium),
                          borderSide: BorderSide(
                            color: LogbookColors.panelLight,
                          ),
                        ),
                      ),
                      onChanged: (text) {
                        final trimmed = text.trim();
                        if (trimmed == '-' &&
                            (item.numberMin == null || item.numberMin! < 0)) {
                          return;
                        }
                        final parsed = int.tryParse(trimmed);
                        final map =
                            Map<String, dynamic>.from(currentLog.customValues);
                        final aboveMax = parsed != null &&
                            item.numberMax != null &&
                            parsed > item.numberMax!;
                        final belowMinImmediate = parsed != null &&
                            item.numberMin != null &&
                            item.numberMin! <= 0 &&
                            parsed < item.numberMin!;
                        if (trimmed.isEmpty ||
                            parsed == null ||
                            aboveMax ||
                            belowMinImmediate) {
                          map.remove(item.id);
                          if (trimmed.isNotEmpty) {
                            controller.clear();
                          }
                        } else if (item.numberMin == null ||
                            parsed >= item.numberMin!) {
                          map[item.id] = parsed;
                        } else {
                          map.remove(item.id);
                        }
                        onCustomValuesChanged(map);
                      },
                      onEditingComplete: () {
                        final parsed = int.tryParse(controller.text.trim());
                        if (controller.text.trim().isNotEmpty &&
                            (parsed == null ||
                                (item.numberMin != null &&
                                    parsed < item.numberMin!) ||
                                (item.numberMax != null &&
                                    parsed > item.numberMax!))) {
                          final map =
                              Map<String, dynamic>.from(currentLog.customValues)
                                ..remove(item.id);
                          controller.clear();
                          onCustomValuesChanged(map);
                        }
                        FocusScope.of(context).unfocus();
                      },
                      onTapOutside: (_) {
                        final trimmed = controller.text.trim();
                        final parsed = int.tryParse(trimmed);
                        if (trimmed.isNotEmpty &&
                            (parsed == null ||
                                (item.numberMin != null &&
                                    parsed < item.numberMin!) ||
                                (item.numberMax != null &&
                                    parsed > item.numberMax!))) {
                          final map =
                              Map<String, dynamic>.from(currentLog.customValues)
                                ..remove(item.id);
                          controller.clear();
                          onCustomValuesChanged(map);
                        }
                      },
                    ),
                  ),
                if (unitLabel != null && !item.unitPrefix) ...[
                  const SizedBox(width: LogbookGaps.small),
                  unitLabel,
                ],
              ],
            ),
            if (!isLocked && item.numberSteps.isNotEmpty) ...[
              const SizedBox(height: LogbookGaps.small),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  for (final delta in item.numberSteps)
                    ActionChip(
                      visualDensity: VisualDensity.compact,
                      backgroundColor: LogbookColors.panel,
                      side: BorderSide(color: LogbookColors.panelLight),
                      label: Text(
                        '${delta > 0 ? '+' : ''}$delta${trimmedUnit.isNotEmpty ? ' $trimmedUnit' : ''}',
                        style: TextStyle(
                          color: delta > 0
                              ? LogbookColors.aqua
                              : LogbookColors.muted,
                          fontSize: LogbookFontSizes.textSmall,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onPressed: () {
                        final base = (currentLog.customValues[item.id] as num?)
                                ?.toInt() ??
                            0;
                        final next = base + delta;
                        final map =
                            Map<String, dynamic>.from(currentLog.customValues);
                        final outOfRange = (item.numberMin != null &&
                                next < item.numberMin!) ||
                            (item.numberMax != null && next > item.numberMax!);
                        if (outOfRange) {
                          map.remove(item.id);
                          controller.clear();
                        } else {
                          map[item.id] = next;
                          controller.text = '$next';
                        }
                        onCustomValuesChanged(map, immediate: true);
                      },
                    ),
                ],
              ),
            ],
          ],
        );
      case LogItemType.entityGroup:
        return const SizedBox.shrink();
    }
  }
}
