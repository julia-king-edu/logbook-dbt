part of '../logbook_home.dart';

extension _LogbookSetupLogLayoutPanel on _LogbookHomeState {
  Widget _layoutCard(AppLocalizations l10n) => Container(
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
            Icon(
              Icons.dashboard_customize_outlined,
              color: LogbookColors.aqua,
            ),
            const SizedBox(width: LogbookGaps.small),
            Expanded(
              child: Text(
                l10n.layoutCustomizationTitle,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textLarge,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: LogbookGaps.small),
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: () => showLayoutCustomizer(l10n),
                icon: const Icon(Icons.tune_rounded, size: 16),
                label: Text(
                  l10n.customizeLayoutButton,
                  style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: LogbookColors.panelLight,
                  foregroundColor: LogbookColors.mint,
                ),
              ),
            ),
            const SizedBox(width: LogbookGaps.small),
            TextButton.icon(
              onPressed: () => resetLayoutToDefaults(l10n),
              icon: const Icon(Icons.refresh_rounded, size: 16),
              label: Text(
                l10n.reset,
                style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
              ),
              style: TextButton.styleFrom(
                foregroundColor: LogbookColors.coral,
              ),
            ),
          ],
        ),
        const SizedBox(height: LogbookGaps.medium),
        Text(
          l10n.logSectionOrderTitle,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: LogbookFontSizes.textMedium,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          l10n.logSectionOrderSubtitle,
          style: TextStyle(
            color: LogbookColors.muted,
            fontSize: LogbookFontSizes.textSmall,
          ),
        ),
        const SizedBox(height: LogbookGaps.small),
        for (var i = 0; i < config.logSectionOrder.length; i++) ...[
          _buildLogSectionOrderRow(i, config.logSectionOrder[i], l10n),
          if (i < config.logSectionOrder.length - 1)
            const SizedBox(height: 6),
        ],
      ],
    ),
  );

  Widget _buildLogSectionOrderRow(
    int index,
    String sectionKey,
    AppLocalizations l10n,
  ) {
    final (title, icon) = _sectionInfo(sectionKey, l10n);
    final isFirst = index == 0;
    final isLast = index == config.logSectionOrder.length - 1;
    return Container(
      key: ValueKey('log_section_order_$sectionKey'),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: LogbookColors.panel,
        borderRadius: BorderRadius.circular(LogbookRadii.medium),
        border: Border.all(color: LogbookColors.panelLight),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: LogbookColors.aqua),
          const SizedBox(width: LogbookGaps.small),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: LogbookFontSizes.textSmall,
                fontWeight: FontWeight.w600,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          IconButton(
            key: ValueKey('log_section_up_$sectionKey'),
            visualDensity: VisualDensity.compact,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            icon: Icon(
              Icons.arrow_upward_rounded,
              size: 18,
              color: isFirst
                  ? LogbookColors.muted.withValues(alpha: .3)
                  : LogbookColors.mint,
            ),
            onPressed: isFirst
                ? null
                : () async {
                    _updateState(() {
                      final list = config.logSectionOrder;
                      final moved = list.removeAt(index);
                      list.insert(index - 1, moved);
                    });
                    await _saveConfig();
                  },
          ),
          IconButton(
            key: ValueKey('log_section_down_$sectionKey'),
            visualDensity: VisualDensity.compact,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            icon: Icon(
              Icons.arrow_downward_rounded,
              size: 18,
              color: isLast
                  ? LogbookColors.muted.withValues(alpha: .3)
                  : LogbookColors.mint,
            ),
            onPressed: isLast
                ? null
                : () async {
                    _updateState(() {
                      final list = config.logSectionOrder;
                      final moved = list.removeAt(index);
                      list.insert(index + 1, moved);
                    });
                    await _saveConfig();
                  },
          ),
        ],
      ),
    );
  }

  Future<void> showLayoutCustomizer(AppLocalizations l10n) async {
    final sectionKeys = config.logSectionOrder;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: LogbookColors.ink,
      showDragHandle: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => DraggableScrollableSheet(
          initialChildSize: .85,
          minChildSize: .5,
          maxChildSize: .95,
          expand: false,
          builder: (context, scrollController) => SafeArea(
            top: false,
            child: Padding(
              padding: LogbookInsets.screenModal,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        l10n.layoutCustomizationTitle,
                        style: const TextStyle(
                          fontSize: LogbookFontSizes.textHuge,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: LogbookGaps.medium),
                Expanded(
                  child: ListView(
                    controller: scrollController,
                    children: [
                      for (final secKey in sectionKeys) ...[
                        _buildSectionHeaderAndItems(
                          secKey: secKey,
                          l10n: l10n,
                          setSheetState: setSheetState,
                        ),
                        const SizedBox(height: LogbookGaps.large),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          ),
        ),
      ),
    );
  }

  (String, IconData) _sectionInfo(String secKey, AppLocalizations l10n) {
    switch (secKey) {
      case 'whatHappened':
        return (l10n.whatHappenedHeader, Icons.event_note_outlined);
      case 'symptoms':
        return (l10n.symptomsHeader, Icons.monitor_heart_outlined);
      case 'newWays':
        return (l10n.newWaysHeader, Icons.auto_awesome_outlined);
      case 'problemBehavior':
        return (l10n.problemBehaviorHeader, Icons.shield_outlined);
      case 'dailyProtocol':
      default:
        return (l10n.dailyProtocolSectionHeader, Icons.checklist_rounded);
    }
  }

  Widget _buildSectionHeaderAndItems({
    required String secKey,
    required AppLocalizations l10n,
    required StateSetter setSheetState,
  }) {
    final (secTitle, secIcon) = _sectionInfo(secKey, l10n);
    final activeItems = config.layoutItems
        .where((e) => e.section == secKey && !e.archived)
        .toList();
    final archivedItems = config.layoutItems
        .where((e) => e.section == secKey && e.archived)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                children: [
                  Icon(secIcon, color: LogbookColors.aqua, size: 20),
                  const SizedBox(width: LogbookGaps.small),
                  Expanded(
                    child: Text(
                      secTitle,
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: LogbookFontSizes.textLarge,
                        color: LogbookColors.aqua,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            FilledButton.tonalIcon(
              onPressed: () =>
                  _addCustomItemToSection(secKey, l10n, setSheetState),
              icon: const Icon(Icons.add, size: 16),
              label: Text(
                l10n.addField,
                style: const TextStyle(fontSize: LogbookFontSizes.textSmall),
              ),
              style: FilledButton.styleFrom(
                backgroundColor: LogbookColors.panelLight,
                foregroundColor: LogbookColors.aqua,
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                visualDensity: VisualDensity.compact,
              ),
            ),
          ],
        ),
        const SizedBox(height: LogbookGaps.small),
        if (activeItems.isEmpty)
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
            itemCount: activeItems.length,
            onReorderItem: (oldIndex, newIndex) => _reorderItemInSection(
              secKey,
              oldIndex,
              newIndex,
              setSheetState,
            ),
            itemBuilder: (context, i) => Padding(
              key: ValueKey('layout_${activeItems[i].id}'),
              padding: const EdgeInsets.only(bottom: LogbookGaps.tiny),
              child: _buildCustomizerItemRow(
                item: activeItems[i],
                indexInSection: i,
                totalInSection: activeItems.length,
                secKey: secKey,
                l10n: l10n,
                setSheetState: setSheetState,
              ),
            ),
          ),
        if (archivedItems.isNotEmpty) ...[
          const SizedBox(height: LogbookGaps.small),
          InkWell(
            onTap: () {
              setSheetState(() {
                if (!_expandedArchivedLayoutSections.add(secKey)) {
                  _expandedArchivedLayoutSections.remove(secKey);
                }
              });
            },
            borderRadius: BorderRadius.circular(LogbookRadii.small),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Text(
                    '${l10n.archivedHeader} (${archivedItems.length})',
                    style: TextStyle(
                      color: LogbookColors.muted,
                      fontSize: LogbookFontSizes.textSmall,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    _expandedArchivedLayoutSections.contains(secKey)
                        ? Icons.expand_less_rounded
                        : Icons.expand_more_rounded,
                    color: LogbookColors.muted,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
          if (_expandedArchivedLayoutSections.contains(secKey)) ...[
            const SizedBox(height: LogbookGaps.tiny),
            for (final arch in archivedItems) ...[
              _buildArchivedCustomizerItemRow(
                item: arch,
                l10n: l10n,
                setSheetState: setSheetState,
              ),
              const SizedBox(height: LogbookGaps.tiny),
            ],
          ],
        ],
      ],
    );
  }

  Widget _buildCustomizerItemRow({
    required LogItemConfig item,
    required int indexInSection,
    required int totalInSection,
    required String secKey,
    required AppLocalizations l10n,
    required StateSetter setSheetState,
  }) {
    final isCustom =
        !LogItemConfig.defaultLayout().any((def) => def.id == item.id);
    final globalIndex = config.layoutItems.indexOf(item);

    return Container(
      padding: LogbookInsets.cardTight,
      decoration: BoxDecoration(
        color: LogbookColors.panel,
        borderRadius: BorderRadius.circular(LogbookRadii.medium),
        border: Border.all(color: LogbookColors.panelLight),
      ),
      child: Row(
        children: [
          ReorderableDelayedDragStartListener(
            index: indexInSection,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  InkWell(
                    onTap: indexInSection > 0
                        ? () =>
                              _moveItemInSection(secKey, item, -1, setSheetState)
                        : null,
                    child: Icon(
                      Icons.arrow_drop_up_rounded,
                      size: 20,
                      color: indexInSection > 0
                          ? LogbookColors.aqua
                          : LogbookColors.muted.withValues(alpha: .3),
                    ),
                  ),
                  InkWell(
                    onTap: indexInSection < totalInSection - 1
                        ? () =>
                              _moveItemInSection(secKey, item, 1, setSheetState)
                        : null,
                    child: Icon(
                      Icons.arrow_drop_down_rounded,
                      size: 20,
                      color: indexInSection < totalInSection - 1
                          ? LogbookColors.aqua
                          : LogbookColors.muted.withValues(alpha: .3),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: LogbookGaps.small),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _itemTitle(item, l10n),
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: LogbookFontSizes.textMedium,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  _itemSubtitle(item, l10n),
                  style: TextStyle(
                    color: LogbookColors.muted,
                    fontSize: LogbookFontSizes.textTiny,
                  ),
                ),
              ],
            ),
          ),
          if (isCustom)
            IconButton(
              icon: Icon(
                Icons.edit_outlined,
                color: LogbookColors.aqua,
                size: 20,
              ),
              tooltip: l10n.edit,
              onPressed: () async {
                final updated = await showDialog<LogItemConfig>(
                  context: context,
                  builder: (context) => AddCustomItemWizardDialog(
                    section: item.section,
                    existingItems: config.layoutItems,
                    l10n: l10n,
                    initialItem: item,
                  ),
                );
                if (updated != null) {
                  setSheetState(() {
                    config.layoutItems[globalIndex] = updated;
                  });
                  await _saveConfig();
                  if (mounted) _updateState(() {});
                }
              },
            ),
          IconButton(
            icon: Icon(
              Icons.archive_outlined,
              color: LogbookColors.muted,
              size: 20,
            ),
            tooltip: l10n.archive,
            onPressed: () async {
              setSheetState(() {
                config.layoutItems[globalIndex] =
                    item.copyWith(archived: true);
              });
              await _saveConfig();
              if (mounted) _updateState(() {});
            },
          ),
        ],
      ),
    );
  }

  Widget _buildArchivedCustomizerItemRow({
    required LogItemConfig item,
    required AppLocalizations l10n,
    required StateSetter setSheetState,
  }) {
    final isCustom =
        !LogItemConfig.defaultLayout().any((def) => def.id == item.id);
    final globalIndex = config.layoutItems.indexOf(item);
    return Container(
      padding: LogbookInsets.cardTight,
      decoration: BoxDecoration(
        color: LogbookColors.panel.withValues(alpha: .5),
        borderRadius: BorderRadius.circular(LogbookRadii.medium),
        border: Border.all(color: LogbookColors.panelLight),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _itemTitle(item, l10n),
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: LogbookFontSizes.textMedium,
                    color: LogbookColors.muted,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  _itemSubtitle(item, l10n),
                  style: TextStyle(
                    color: LogbookColors.muted,
                    fontSize: LogbookFontSizes.textTiny,
                  ),
                ),
              ],
            ),
          ),
          if (isCustom)
            IconButton(
              icon: Icon(
                Icons.edit_outlined,
                color: LogbookColors.aqua,
                size: 20,
              ),
              tooltip: l10n.edit,
              onPressed: () async {
                final updated = await showDialog<LogItemConfig>(
                  context: context,
                  builder: (context) => AddCustomItemWizardDialog(
                    section: item.section,
                    existingItems: config.layoutItems,
                    l10n: l10n,
                    initialItem: item,
                  ),
                );
                if (updated != null) {
                  setSheetState(() {
                    config.layoutItems[globalIndex] = updated;
                  });
                  await _saveConfig();
                  if (mounted) _updateState(() {});
                }
              },
            ),
          IconButton(
            icon: Icon(
              Icons.unarchive_outlined,
              color: LogbookColors.aqua,
              size: 20,
            ),
            tooltip: l10n.unarchive,
            onPressed: () async {
              setSheetState(() {
                config.layoutItems[globalIndex] =
                    item.copyWith(archived: false, enabled: true);
              });
              await _saveConfig();
              if (mounted) _updateState(() {});
            },
          ),
          if (isCustom)
            IconButton(
              icon: Icon(
                Icons.delete_outline_rounded,
                color: LogbookColors.coral,
                size: 20,
              ),
              tooltip: l10n.deleteAction,
              onPressed: () async {
                final confirmed = await showDialog<bool>(
                  context: context,
                  builder: (dialogContext) => AlertDialog(
                    backgroundColor: LogbookColors.panel,
                    title: Text(l10n.deleteCustomItemTitle),
                    content: Text(
                      l10n.deleteCustomItemConfirm(_itemTitle(item, l10n)),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(dialogContext, false),
                        child: Text(l10n.cancel),
                      ),
                      FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: LogbookColors.coral,
                        ),
                        onPressed: () => Navigator.pop(dialogContext, true),
                        child: Text(l10n.deleteAction),
                      ),
                    ],
                  ),
                );
                if (confirmed == true) {
                  setSheetState(() {
                    config.layoutItems.removeAt(globalIndex);
                  });
                  await _saveConfig();
                  if (mounted) _updateState(() {});
                }
              },
            ),
        ],
      ),
    );
  }

  String _itemSubtitle(LogItemConfig item, AppLocalizations l10n) {
    switch (item.type) {
      case LogItemType.scale:
        return '${l10n.typeScale} (${item.min}–${item.max})';
      case LogItemType.toggle:
        return l10n.typeToggle;
      case LogItemType.number:
        return item.unit.isNotEmpty
            ? '${l10n.typeNumber} (${item.unit})'
            : l10n.typeNumber;
      case LogItemType.text:
        return l10n.typeText;
      case LogItemType.entityGroup:
        return 'Group';
    }
  }

  Future<void> _reorderItemInSection(
    String secKey,
    int oldIndex,
    int newIndex,
    StateSetter setSheetState,
  ) async {
    final itemsInSection = config.layoutItems
        .where((e) => e.section == secKey && !e.archived)
        .toList();
    if (oldIndex < 0 || oldIndex >= itemsInSection.length) return;
    if (newIndex < 0 || newIndex >= itemsInSection.length || oldIndex == newIndex) {
      return;
    }

    final movedItem = itemsInSection.removeAt(oldIndex);
    itemsInSection.insert(newIndex, movedItem);

    var replaceIdx = 0;
    setSheetState(() {
      for (var i = 0; i < config.layoutItems.length; i++) {
        final cur = config.layoutItems[i];
        if (cur.section == secKey && !cur.archived) {
          config.layoutItems[i] = itemsInSection[replaceIdx++];
        }
      }
    });
    await _saveConfig();
    if (mounted) _updateState(() {});
  }

  Future<void> _moveItemInSection(
    String secKey,
    LogItemConfig item,
    int delta,
    StateSetter setSheetState,
  ) async {
    final itemsInSection = config.layoutItems
        .where((e) => e.section == secKey && !e.archived)
        .toList();
    final curSecIdx = itemsInSection.indexOf(item);
    final targetSecIdx = curSecIdx + delta;
    if (targetSecIdx < 0 || targetSecIdx >= itemsInSection.length) return;

    final otherItem = itemsInSection[targetSecIdx];
    final globalIdxA = config.layoutItems.indexOf(item);
    final globalIdxB = config.layoutItems.indexOf(otherItem);

    setSheetState(() {
      config.layoutItems[globalIdxA] = otherItem;
      config.layoutItems[globalIdxB] = item;
    });
    await _saveConfig();
    if (mounted) _updateState(() {});
  }

  Future<void> _addCustomItemToSection(
    String section,
    AppLocalizations l10n,
    StateSetter setSheetState,
  ) async {
    final newItem = await showDialog<LogItemConfig>(
      context: context,
      builder: (context) => AddCustomItemWizardDialog(
        section: section,
        existingItems: config.layoutItems,
        l10n: l10n,
      ),
    );

    if (newItem == null) return;

    // Insert at bottom of this section
    int lastSecIdx = -1;
    for (var i = 0; i < config.layoutItems.length; i++) {
      if (config.layoutItems[i].section == section) {
        lastSecIdx = i;
      }
    }

    setSheetState(() {
      if (lastSecIdx >= 0) {
        config.layoutItems.insert(lastSecIdx + 1, newItem);
      } else {
        config.layoutItems.add(newItem);
      }
    });

    await _saveConfig();
    if (mounted) _updateState(() {});
  }

  Future<void> resetLayoutToDefaults(AppLocalizations l10n) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: LogbookColors.panel,
        title: Text(l10n.reset),
        content: Text(l10n.resetLayoutConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(
              backgroundColor: LogbookColors.coral,
              foregroundColor: LogbookColors.ink,
            ),
            child: Text(l10n.reset),
          ),
        ],
      ),
    );

    if (confirm == true) {
      _updateState(() {
        config.layoutItems
          ..clear()
          ..addAll(LogItemConfig.defaultLayout());
        config.logSectionOrder
          ..clear()
          ..addAll(LogbookConfig.defaultLogSectionOrder);
      });
      await _saveConfig();
    }
  }

  String _itemTitle(LogItemConfig item, AppLocalizations l10n) =>
      item.localizedTitle(l10n);

}
