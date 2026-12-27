part of '../logbook_home.dart';

extension _LogbookSetupReviewPanel on _LogbookHomeState {
  Future<void> _showReviewBlockSettingsDialog(
    String blockId,
    AppLocalizations l10n,
  ) async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) {
          final (title, _) = _reviewBlockInfo(blockId, l10n);
          Widget body;
          if (blockId == ReviewBlockConfig.weeklyGoals) {
            body = Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    l10n.reviewCollapseIncompleteGoals,
                    style: const TextStyle(
                      fontSize: LogbookFontSizes.textMedium,
                    ),
                  ),
                  value: config.reviewCollapseIncompleteWeeklyGoals,
                  activeThumbColor: LogbookColors.aqua,
                  onChanged: (val) async {
                    setDialogState(() {});
                    _updateState(
                      () => config.reviewCollapseIncompleteWeeklyGoals = val,
                    );
                    await _saveConfig();
                  },
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    l10n.reviewShowDailyGoals,
                    style: const TextStyle(
                      fontSize: LogbookFontSizes.textMedium,
                    ),
                  ),
                  value: config.reviewShowDailyGoalsInWeeklyGoals,
                  activeThumbColor: LogbookColors.aqua,
                  onChanged: (val) async {
                    setDialogState(() {});
                    _updateState(
                      () => config.reviewShowDailyGoalsInWeeklyGoals = val,
                    );
                    await _saveConfig();
                  },
                ),
              ],
            );
          } else if (blockId == ReviewBlockConfig.weeklyEvents) {
            body = Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    l10n.reviewCollapseIncompleteEvents,
                    style: const TextStyle(
                      fontSize: LogbookFontSizes.textMedium,
                    ),
                  ),
                  value: config.reviewCollapseIncompleteWeeklyEvents,
                  activeThumbColor: LogbookColors.aqua,
                  onChanged: (val) async {
                    setDialogState(() {});
                    _updateState(
                      () => config.reviewCollapseIncompleteWeeklyEvents = val,
                    );
                    await _saveConfig();
                  },
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    l10n.reviewShowDailyEntries,
                    style: const TextStyle(
                      fontSize: LogbookFontSizes.textMedium,
                    ),
                  ),
                  value: config.reviewShowDailyEntriesInWeeklyEvents,
                  activeThumbColor: LogbookColors.aqua,
                  onChanged: (val) async {
                    setDialogState(() {});
                    _updateState(
                      () => config.reviewShowDailyEntriesInWeeklyEvents = val,
                    );
                    await _saveConfig();
                  },
                ),
              ],
            );
          } else {
            final behaviors = config.targetBehaviors;
            final current = behaviors.contains(config.reviewDaysSinceBehavior)
                ? config.reviewDaysSinceBehavior
                : (behaviors.firstOrNull ?? '');
            body = Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.reviewSelectBehaviorLabel,
                  style: TextStyle(
                    color: LogbookColors.muted,
                    fontSize: LogbookFontSizes.textSmall,
                  ),
                ),
                const SizedBox(height: LogbookGaps.tiny),
                for (final behavior in behaviors)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    leading: Icon(
                      current == behavior
                          ? Icons.radio_button_checked_rounded
                          : Icons.radio_button_unchecked_rounded,
                      color: current == behavior
                          ? LogbookColors.aqua
                          : LogbookColors.muted,
                      size: 20,
                    ),
                    title: Text(
                      behavior,
                      style: const TextStyle(
                        fontSize: LogbookFontSizes.textMedium,
                      ),
                    ),
                    onTap: () async {
                      setDialogState(() {});
                      _updateState(
                        () => config.reviewDaysSinceBehavior = behavior,
                      );
                      await _saveConfig();
                    },
                  ),
              ],
            );
          }

          return AlertDialog(
            backgroundColor: LogbookColors.panel,
            title: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: LogbookFontSizes.textLarge,
              ),
            ),
            content: body,
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: Text(l10n.done),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _reviewLayoutSettingsCard(AppLocalizations l10n) {
    final active = config.reviewLayout.where((e) => !e.archived).toList();
    final archived = config.reviewLayout.where((e) => e.archived).toList();

    Future<void> reorderActive(int oldIndex, int newIndex) async {
      if (oldIndex < 0 || oldIndex >= active.length) return;
      if (newIndex < 0 || newIndex >= active.length || oldIndex == newIndex) {
        return;
      }
      final moved = active.removeAt(oldIndex);
      active.insert(newIndex, moved);
      var idx = 0;
      _updateState(() {
        for (var i = 0; i < config.reviewLayout.length; i++) {
          if (!config.reviewLayout[i].archived) {
            config.reviewLayout[i] = active[idx++];
          }
        }
      });
      await _saveConfig();
    }

    Future<void> moveBy(ReviewBlockConfig block, int delta) async {
      final cur = active.indexOf(block);
      final target = cur + delta;
      if (cur < 0 || target < 0 || target >= active.length) return;
      await reorderActive(cur, target);
    }

    return Container(
      padding: LogbookInsets.card,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
        border: Border.all(color: LogbookColors.panelLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.view_list_rounded, color: LogbookColors.aqua, size: 18),
              const SizedBox(width: LogbookGaps.small),
              Expanded(
                child: Text(
                  l10n.customizeReviewLayoutTitle,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: LogbookFontSizes.textLarge,
                  ),
                ),
              ),
              TextButton.icon(
                onPressed: () async {
                  _updateState(() {
                    config.reviewLayout
                      ..clear()
                      ..addAll(ReviewBlockConfig.defaultLayout());
                  });
                  await _saveConfig();
                  if (mounted) {
                    showAppSnackBar(context, l10n.reset);
                  }
                },
                icon: const Icon(Icons.refresh_rounded, size: 16),
                label: Text(
                  l10n.reset,
                  style: const TextStyle(fontSize: LogbookFontSizes.textSmall),
                ),
                style: TextButton.styleFrom(
                  foregroundColor: LogbookColors.coral,
                  visualDensity: VisualDensity.compact,
                ),
              ),
            ],
          ),
          const SizedBox(height: LogbookGaps.small),
          if (active.isEmpty)
            Container(
              padding: LogbookInsets.cardTight,
              decoration: BoxDecoration(
                color: LogbookColors.panel.withValues(alpha: .5),
                borderRadius: BorderRadius.circular(LogbookRadii.medium),
              ),
              child: Text(
                l10n.noItems,
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: LogbookFontSizes.textSmall,
                ),
              ),
            )
          else
            ReorderableListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              buildDefaultDragHandles: false,
              itemCount: active.length,
              onReorderItem: reorderActive,
              itemBuilder: (context, i) {
                final block = active[i];
                final (title, icon) = _reviewBlockInfo(block.id, l10n);
                final globalIdx = config.reviewLayout.indexOf(block);
                final hasSettings = _reviewBlockHasSettings(block.id);
                return Padding(
                  key: ValueKey('review_layout_${block.id}'),
                  padding: const EdgeInsets.only(bottom: LogbookGaps.tiny),
                  child: Container(
                    padding: LogbookInsets.cardTight,
                    decoration: BoxDecoration(
                      color: LogbookColors.panel,
                      borderRadius: BorderRadius.circular(LogbookRadii.medium),
                      border: Border.all(color: LogbookColors.panelLight),
                    ),
                    child: Row(
                      children: [
                        ReorderableDelayedDragStartListener(
                          index: i,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 2,
                              vertical: 2,
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                InkWell(
                                  onTap: i > 0 ? () => moveBy(block, -1) : null,
                                  child: Icon(
                                    Icons.arrow_drop_up_rounded,
                                    size: 20,
                                    color: i > 0
                                        ? LogbookColors.aqua
                                        : LogbookColors.muted.withValues(
                                            alpha: .3,
                                          ),
                                  ),
                                ),
                                InkWell(
                                  onTap: i < active.length - 1
                                      ? () => moveBy(block, 1)
                                      : null,
                                  child: Icon(
                                    Icons.arrow_drop_down_rounded,
                                    size: 20,
                                    color: i < active.length - 1
                                        ? LogbookColors.aqua
                                        : LogbookColors.muted.withValues(
                                            alpha: .3,
                                          ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: LogbookGaps.small),
                        Icon(icon, color: LogbookColors.aqua, size: 18),
                        const SizedBox(width: LogbookGaps.small),
                        Expanded(
                          child: Text(
                            title,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: LogbookFontSizes.textMedium,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.edit_outlined,
                            color: hasSettings
                                ? LogbookColors.aqua
                                : LogbookColors.muted.withValues(alpha: .35),
                            size: 20,
                          ),
                          tooltip: hasSettings ? l10n.edit : null,
                          onPressed: hasSettings
                              ? () =>
                                    _showReviewBlockSettingsDialog(block.id, l10n)
                              : null,
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.archive_outlined,
                            color: LogbookColors.muted,
                            size: 20,
                          ),
                          tooltip: l10n.archive,
                          onPressed: () async {
                            _updateState(() {
                              config.reviewLayout[globalIdx] = block.copyWith(
                                archived: true,
                              );
                            });
                            await _saveConfig();
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          if (archived.isNotEmpty) ...[
            const SizedBox(height: LogbookGaps.small),
            InkWell(
              onTap: () => _updateState(
                () => _showArchivedReviewLayout = !_showArchivedReviewLayout,
              ),
              borderRadius: BorderRadius.circular(LogbookRadii.small),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Text(
                      '${l10n.archivedHeader} (${archived.length})',
                      style: TextStyle(
                        color: LogbookColors.muted,
                        fontSize: LogbookFontSizes.textSmall,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      _showArchivedReviewLayout
                          ? Icons.expand_less_rounded
                          : Icons.expand_more_rounded,
                      color: LogbookColors.muted,
                      size: 18,
                    ),
                  ],
                ),
              ),
            ),
            if (_showArchivedReviewLayout) ...[
              const SizedBox(height: LogbookGaps.tiny),
              for (final block in archived)
                Builder(
                  builder: (context) {
                    final (title, _) = _reviewBlockInfo(block.id, l10n);
                    final globalIdx = config.reviewLayout.indexOf(block);
                    final hasSettings = _reviewBlockHasSettings(block.id);
                    return Container(
                      margin: const EdgeInsets.only(bottom: LogbookGaps.tiny),
                      padding: LogbookInsets.cardTight,
                      decoration: BoxDecoration(
                        color: LogbookColors.panel.withValues(alpha: .5),
                        borderRadius: BorderRadius.circular(
                          LogbookRadii.medium,
                        ),
                        border: Border.all(color: LogbookColors.panelLight),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: LogbookFontSizes.textMedium,
                                color: LogbookColors.muted,
                              ),
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              Icons.edit_outlined,
                              color: hasSettings
                                  ? LogbookColors.aqua
                                  : LogbookColors.muted.withValues(alpha: .35),
                              size: 20,
                            ),
                            tooltip: hasSettings ? l10n.edit : null,
                            onPressed: hasSettings
                                ? () => _showReviewBlockSettingsDialog(
                                    block.id,
                                    l10n,
                                  )
                                : null,
                          ),
                          IconButton(
                            icon: Icon(
                              Icons.unarchive_outlined,
                              color: LogbookColors.aqua,
                              size: 20,
                            ),
                            tooltip: l10n.unarchive,
                            onPressed: () async {
                              _updateState(() {
                                config.reviewLayout[globalIdx] = block.copyWith(
                                  archived: false,
                                );
                              });
                              await _saveConfig();
                            },
                          ),
                        ],
                      ),
                    );
                  },
                ),
            ],
          ],
        ],
      ),
    );
  }

}
