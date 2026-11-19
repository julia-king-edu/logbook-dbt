import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../l10n/app_localizations.dart';
import 'app_snackbar.dart';

/// Reusable inline notification-schedule card shown below the date/week bar
/// on reminder-enabled tabs (`Goal`, `Curve`, `Log`).
class TabNotificationCard extends StatelessWidget {
  const TabNotificationCard({
    super.key,
    required this.expanded,
    required this.subtitle,
    required this.times,
    required this.defaultTime,
    required this.onSaveAndSchedule,
  });

  final bool expanded;
  final String subtitle;
  final List<String> times;
  final TimeOfDay defaultTime;
  final Future<bool> Function(List<String> updatedTimes) onSaveAndSchedule;

  Future<void> _apply(
    BuildContext context,
    AppLocalizations l10n,
    List<String> updated,
  ) async {
    try {
      final scheduled = await onSaveAndSchedule(updated);
      if (!context.mounted) return;
      showAppSnackBar(
        context,
        scheduled
            ? l10n.remindersActiveSummary(updated.length)
            : l10n.notificationsUnavailableLinux,
      );
    } catch (e, st) {
      debugPrint('Failed to schedule notifications: $e\n$st');
      if (context.mounted) {
        showAppSnackBar(context, l10n.notificationsUnavailable);
      }
    }
  }

  Future<void> _addTime(BuildContext context, AppLocalizations l10n) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: defaultTime,
    );
    if (picked == null || !context.mounted) return;
    final timeStr =
        '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
    final updated = List<String>.from(times);
    if (!updated.contains(timeStr)) {
      updated.add(timeStr);
      updated.sort();
      await _apply(context, l10n, updated);
    }
  }

  Future<void> _editTime(
    BuildContext context,
    AppLocalizations l10n,
    int index,
  ) async {
    final parts = times[index].split(':');
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(
        hour: int.tryParse(parts[0]) ?? defaultTime.hour,
        minute: parts.length > 1
            ? (int.tryParse(parts[1]) ?? 0)
            : defaultTime.minute,
      ),
    );
    if (picked == null || !context.mounted) return;
    final timeStr =
        '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
    final updated = List<String>.from(times);
    updated[index] = timeStr;
    updated.sort();
    await _apply(context, l10n, updated);
  }

  Future<void> _removeTime(
    BuildContext context,
    AppLocalizations l10n,
    int index,
  ) async {
    final updated = List<String>.from(times)..removeAt(index);
    await _apply(context, l10n, updated);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AnimatedSize(
      duration: LogbookDurations.expandSize,
      curve: Curves.easeInOutCubic,
      alignment: Alignment.topCenter,
      child: expanded
          ? Padding(
              padding: const EdgeInsets.only(top: LogbookGaps.small),
              child: AnimatedOpacity(
                duration: LogbookDurations.expandFade,
                opacity: expanded ? 1.0 : 0.0,
                child: Container(
                  padding: LogbookInsets.card,
                  decoration: BoxDecoration(
                    color: LogbookColors.deepTeal,
                    borderRadius: BorderRadius.circular(LogbookRadii.card),
                    border: Border.all(
                      color: LogbookColors.amber.withValues(alpha: 0.65),
                      width: 1.3,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.notifications_active_outlined,
                            color: LogbookColors.aqua,
                          ),
                          const SizedBox(width: LogbookGaps.small),
                          Expanded(
                            child: Text(
                              l10n.notificationsSectionTitle,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: LogbookFontSizes.textLarge,
                              ),
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              Icons.add_circle_outline_rounded,
                              color: LogbookColors.aqua,
                              size: 24,
                            ),
                            tooltip: l10n.addNotification,
                            onPressed: () => _addTime(context, l10n),
                          ),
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
                      const SizedBox(height: LogbookGaps.medium),
                      if (times.isEmpty)
                        Container(
                          width: double.infinity,
                          padding: LogbookInsets.cardTight,
                          decoration: BoxDecoration(
                            color: LogbookColors.panel,
                            borderRadius:
                                BorderRadius.circular(LogbookRadii.medium),
                          ),
                          child: Text(
                            l10n.noNotificationsConfigured,
                            style: TextStyle(
                              color: LogbookColors.muted,
                              fontSize: LogbookFontSizes.textSmall,
                            ),
                          ),
                        )
                      else
                        for (int i = 0; i < times.length; i++)
                          Container(
                            margin: EdgeInsets.only(
                              bottom: i < times.length - 1 ? 8 : 0,
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: LogbookColors.panel,
                              borderRadius: BorderRadius.circular(
                                LogbookRadii.medium,
                              ),
                              border:
                                  Border.all(color: LogbookColors.panelLight),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.access_time_rounded,
                                  color: LogbookColors.aqua,
                                  size: 20,
                                ),
                                const SizedBox(width: LogbookGaps.small),
                                Expanded(
                                  child: InkWell(
                                    onTap: () => _editTime(context, l10n, i),
                                    child: Text(
                                      times[i],
                                      style: TextStyle(
                                        color: LogbookColors.mint,
                                        fontSize: LogbookFontSizes.textMedium,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                IconButton(
                                  icon: Icon(
                                    Icons.delete_outline_rounded,
                                    color: LogbookColors.coral,
                                    size: 20,
                                  ),
                                  tooltip: l10n.deleteNotificationTooltip,
                                  onPressed: () => _removeTime(context, l10n, i),
                                ),
                              ],
                            ),
                          ),
                    ],
                  ),
                ),
              ),
            )
          : const SizedBox(width: double.infinity, height: 0),
    );
  }
}
