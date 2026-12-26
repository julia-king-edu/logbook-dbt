part of '../logbook_home.dart';

extension _LogbookSetupPanel on _LogbookHomeState {
  Widget _cycleCard(AppLocalizations l10n) => Container(
    padding: LogbookInsets.cardTight,
    decoration: BoxDecoration(
      color: LogbookColors.panel,
      borderRadius: BorderRadius.circular(LogbookRadii.card),
      border: Border.all(color: LogbookColors.panelLight),
    ),
    child: Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: LogbookColors.aqua.withValues(alpha: .12),
            borderRadius: BorderRadius.circular(LogbookRadii.medium),
          ),
          child: Icon(
            Icons.bedtime_rounded,
            color: LogbookColors.aqua,
            size: 20,
          ),
        ),
        const SizedBox(width: LogbookGaps.small),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.dayCycleTitle,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textMedium,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${config.cycle.startLabel} - ${config.cycle.endLabel}',
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontSize: LogbookFontSizes.textSmall,
                ),
              ),
            ],
          ),
        ),
        TextButton(
          onPressed: () => showCycleEditor(l10n),
          child: Text(
            l10n.edit,
            style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
          ),
        ),
      ],
    ),
  );

  ({String mode, bool materialYou}) _themeParts() {
    final resolved = LogbookThemeType.fromString(config.themeMode);
    return switch (resolved) {
      LogbookThemeType.systemRegular => (mode: 'system', materialYou: false),
      LogbookThemeType.systemMaterialYou => (mode: 'system', materialYou: true),
      LogbookThemeType.light => (mode: 'light', materialYou: false),
      LogbookThemeType.materialYouLight => (mode: 'light', materialYou: true),
      LogbookThemeType.dark => (mode: 'dark', materialYou: false),
      LogbookThemeType.materialYouDark => (mode: 'dark', materialYou: true),
    };
  }

  String _storageThemeValue(String mode, bool materialYou) {
    return switch ((mode, materialYou)) {
      ('system', false) => 'system_regular',
      ('system', true) => 'system_material_you',
      ('light', false) => 'light',
      ('light', true) => 'material_you_light',
      ('dark', true) => 'material_you_dark',
      _ => 'dark',
    };
  }

  String _themeModeLabel(AppLocalizations l10n, String mode) {
    return switch (mode) {
      'system' => l10n.themeSystemRegular
          .replaceAll(RegExp(r'\s*\([^)]*\)'), '')
          .trim(),
      'light' => l10n.themeLight,
      _ => l10n.themeDark,
    };
  }

  Future<void> _cycleThemeBrightness() async {
    final parts = _themeParts();
    final nextMode = switch (parts.mode) {
      'dark' => 'light',
      'light' => 'system',
      _ => 'dark',
    };
    final nextValue = _storageThemeValue(nextMode, parts.materialYou);
    _updateState(() => config.themeMode = nextValue);
    await _saveConfig();
    widget.onThemeChanged?.call(nextValue);
  }

  Future<void> _toggleMaterialYou() async {
    final parts = _themeParts();
    final nextValue = _storageThemeValue(parts.mode, !parts.materialYou);
    _updateState(() => config.themeMode = nextValue);
    await _saveConfig();
    widget.onThemeChanged?.call(nextValue);
  }

  Future<void> _showLanguageDialog(AppLocalizations l10n) async {
    final current = config.languageCode ?? 'system';
    final selected = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: LogbookColors.deepTeal,
        title: Text(
          l10n.languageSection,
          style: const TextStyle(
            fontSize: LogbookFontSizes.textLarge,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final option in [
              ('system', l10n.languageSystem),
              ('en', l10n.languageEn),
              ('de', l10n.languageDe),
            ])
              ListTile(
                dense: true,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(LogbookRadii.small),
                ),
                title: Text(
                  option.$2,
                  style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                ),
                trailing: current == option.$1
                    ? Icon(Icons.check_rounded, color: LogbookColors.aqua)
                    : null,
                onTap: () => Navigator.of(dialogContext).pop(option.$1),
              ),
          ],
        ),
      ),
    );
    if (selected == null || !mounted) return;
    _updateState(() {
      config.languageCode = selected == 'system' ? null : selected;
    });
    await _saveConfig();
    widget.onLanguageChanged?.call(config.languageCode);
  }

  Widget _buildInlineSettings(
    AppLocalizations l10n,
    String tabKey,
    bool expanded,
    VoidCallback onClose,
  ) {
    _settingsExpandedByTab[tabKey] = expanded;
    _closeSettingsByTab[tabKey] = onClose;
    final parts = _themeParts();
    final brightnessIcon = switch (parts.mode) {
      'light' => Icons.light_mode_rounded,
      'system' => Icons.brightness_auto_rounded,
      _ => Icons.dark_mode_rounded,
    };

    final localWidgets = switch (tabKey) {
      'goal' => <Widget>[_goalsLockSettings(l10n)],
      'curve' => <Widget>[
        _curveLockSettings(l10n),
        const SizedBox(height: LogbookGaps.section),
        _curveSafetySettings(l10n),
        const SizedBox(height: LogbookGaps.section),
        _curveDotNumbersSettings(l10n),
      ],
      'log' => <Widget>[
          _logLockSettings(l10n),
          const SizedBox(height: LogbookGaps.section),
          _layoutCard(l10n),
          const SizedBox(height: LogbookGaps.section),
          _setupGroup(l10n.newWaysHeader, config.skills, false, l10n),
          const SizedBox(height: LogbookGaps.section),
          _setupGroup(
            l10n.problemBehaviorHeader,
            config.targetBehaviors,
            true,
            l10n,
          ),
        ],
      'review' => <Widget>[
          _reviewLayoutSettingsCard(l10n),
        ],
      _ => const <Widget>[],
    };

    final localTitle = switch (tabKey) {
      'goal' => l10n.goalsSettingsTitle,
      'curve' => l10n.curveSettingsTitle,
      'log' => l10n.logSettingsTitle,
      'review' => l10n.reviewSettingsTitle,
      _ => '',
    };
    final localIcon = switch (tabKey) {
      'goal' => Icons.flag_outlined,
      'curve' => Icons.show_chart_rounded,
      'log' => Icons.waves_rounded,
      'review' => Icons.analytics_outlined,
      _ => Icons.tune_rounded,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (localWidgets.isNotEmpty)
          TabSettingsCard(
            expanded: expanded,
            borderColor: LogbookColors.aqua.withValues(alpha: 0.7),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      localIcon,
                      color: LogbookColors.aqua,
                    ),
                    const SizedBox(width: LogbookGaps.small),
                    Expanded(
                      child: Text(
                        localTitle,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: LogbookFontSizes.textLarge,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: LogbookGaps.small),
                ...localWidgets,
              ],
            ),
          ),
        TabSettingsCard(
          expanded: expanded,
          borderColor: LogbookColors.mint.withValues(alpha: 0.55),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.tune_rounded,
                    color: LogbookColors.aqua,
                  ),
                  const SizedBox(width: LogbookGaps.small),
                  Expanded(
                    child: Text(
                      l10n.globalSettingsTitle,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: LogbookFontSizes.textLarge,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: _themeModeLabel(l10n, parts.mode),
                    visualDensity: VisualDensity.compact,
                    onPressed: _cycleThemeBrightness,
                    icon: Icon(
                      brightnessIcon,
                      color: LogbookColors.mint,
                      size: 20,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Material You',
                    visualDensity: VisualDensity.compact,
                    onPressed: _toggleMaterialYou,
                    icon: Icon(
                      parts.materialYou
                          ? Icons.palette_rounded
                          : Icons.palette_outlined,
                      color: parts.materialYou
                          ? LogbookColors.aqua
                          : LogbookColors.muted,
                      size: 20,
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.languageSection,
                    visualDensity: VisualDensity.compact,
                    onPressed: () => _showLanguageDialog(l10n),
                    icon: Icon(
                      Icons.language_rounded,
                      color: LogbookColors.mint,
                      size: 20,
                    ),
                  ),
                  IconButton(
                    tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                    visualDensity: VisualDensity.compact,
                    onPressed: onClose,
                    icon: Icon(
                      Icons.close_rounded,
                      color: LogbookColors.muted,
                      size: 20,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: LogbookGaps.small),
              _userNameCard(l10n),
              const SizedBox(height: LogbookGaps.section),
              _defaultTabCard(l10n),
              const SizedBox(height: LogbookGaps.section),
              _cycleCard(l10n),
              const SizedBox(height: LogbookGaps.section),
              _globalDissociationSettings(l10n),
              const SizedBox(height: LogbookGaps.section),
              _globalCrisisContactsSettings(l10n),
              const SizedBox(height: LogbookGaps.section),
              _backupSection(l10n),
              const SizedBox(height: LogbookGaps.section),
              Container(
                padding: LogbookInsets.cardTight,
                decoration: BoxDecoration(
                  color: LogbookColors.aqua.withValues(alpha: .08),
                  borderRadius: BorderRadius.circular(LogbookRadii.card),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.lock_outline_rounded, color: LogbookColors.aqua),
                    const SizedBox(width: LogbookGaps.small),
                    Expanded(
                      child: Text(
                        '${l10n.privateByDesignTitle}\n${l10n.privateByDesignBody}',
                        style: TextStyle(
                          color: LogbookColors.mint,
                          fontSize: LogbookFontSizes.textSmall,
                          height: 1.35,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: LogbookGaps.small),
              Center(
                child: TextButton.icon(
                  key: const ValueKey('open_changelog_button'),
                  onPressed: () => showChangelogDialog(context),
                  icon: Icon(
                    Icons.history_rounded,
                    size: 18,
                    color: LogbookColors.aqua,
                  ),
                  label: Text(
                    l10n.changelogTitle,
                    style: TextStyle(
                      color: LogbookColors.aqua,
                      fontWeight: FontWeight.w700,
                      fontSize: LogbookFontSizes.textSmall,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _defaultTabCard(AppLocalizations l10n) => Container(
    padding: LogbookInsets.cardTight,
    decoration: BoxDecoration(
      color: LogbookColors.panel,
      borderRadius: BorderRadius.circular(LogbookRadii.card),
      border: Border.all(color: LogbookColors.panelLight),
    ),
    child: Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: LogbookColors.aqua.withValues(alpha: .12),
            borderRadius: BorderRadius.circular(LogbookRadii.medium),
          ),
          child: Icon(
            Icons.home_outlined,
            color: LogbookColors.aqua,
            size: 20,
          ),
        ),
        const SizedBox(width: LogbookGaps.small),
        Expanded(
          child: Text(
            l10n.defaultTabTitle,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: LogbookFontSizes.textMedium,
            ),
          ),
        ),
        DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: config.defaultTab,
            dropdownColor: LogbookColors.deepTeal,
            style: TextStyle(
              color: LogbookColors.mint,
              fontWeight: FontWeight.w700,
              fontSize: LogbookFontSizes.textSmall,
            ),
            items: [
              DropdownMenuItem(value: 'goal', child: Text(l10n.dailyGoalTab)),
              DropdownMenuItem(value: 'curve', child: Text(l10n.navCurve)),
              DropdownMenuItem(value: 'log', child: Text(l10n.navLog)),
              DropdownMenuItem(value: 'review', child: Text(l10n.navReview)),
              DropdownMenuItem(value: 'skills', child: Text(l10n.navSkills)),
            ],
            onChanged: (val) async {
              if (val == null) return;
              _updateState(() => config.defaultTab = val);
              await _saveConfig();
            },
          ),
        ),
      ],
    ),
  );

  bool _reviewBlockHasSettings(String id) => switch (id) {
    ReviewBlockConfig.weeklyGoals => true,
    ReviewBlockConfig.weeklyEvents => true,
    ReviewBlockConfig.daysSinceBehavior => true,
    _ => false,
  };

  (String, IconData) _reviewBlockInfo(String id, AppLocalizations l10n) =>
      switch (id) {
        ReviewBlockConfig.weeklyGoals => (
          l10n.weeklyGoalHeader,
          Icons.track_changes_rounded,
        ),
        ReviewBlockConfig.weeklyEvents => (
          l10n.weeklyEventsSection,
          Icons.stars_rounded,
        ),
        ReviewBlockConfig.weeklyMatrix => (
          l10n.weeklyMatrixSection,
          Icons.grid_on_rounded,
        ),
        ReviewBlockConfig.tensionPatterns => (
          l10n.tensionPatternsSection,
          Icons.analytics_outlined,
        ),
        ReviewBlockConfig.crisisSummary => (
          l10n.reviewCrisisSummaryTitle,
          Icons.warning_amber_rounded,
        ),
        ReviewBlockConfig.dissociationSummary => (
          l10n.reviewDissociationSummaryTitle,
          Icons.blur_on_rounded,
        ),
        ReviewBlockConfig.skillsBehaviorSummary => (
          l10n.reviewSkillsBehaviorTitle,
          Icons.insights_rounded,
        ),
        ReviewBlockConfig.daysSinceBehavior => (
          l10n.reviewDaysSinceTitle,
          Icons.event_available_rounded,
        ),
        ReviewBlockConfig.completenessSummary => (
          l10n.reviewCompletenessTitle,
          Icons.fact_check_outlined,
        ),
        _ => (id, Icons.analytics_outlined),
      };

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

  Widget _backupSection(AppLocalizations l10n) => Container(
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
            Icon(Icons.backup_outlined, color: LogbookColors.aqua),
            const SizedBox(width: LogbookGaps.small),
            Expanded(
              child: Text(
                l10n.backupSectionTitle,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textLarge,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          l10n.backupSectionSubtitle,
          style: TextStyle(
            color: LogbookColors.muted,
            fontSize: LogbookFontSizes.textSmall,
          ),
        ),
        const SizedBox(height: LogbookGaps.medium),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _exportBackup(l10n),
                icon: const Icon(Icons.upload_file_rounded),
                label: Text(
                  l10n.exportBackup,
                  style: const TextStyle(fontSize: LogbookFontSizes.textSmall),
                ),
              ),
            ),
            const SizedBox(width: LogbookGaps.small),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _importBackup(l10n),
                icon: const Icon(Icons.download_rounded),
                label: Text(
                  l10n.restoreBackup,
                  style: const TextStyle(fontSize: LogbookFontSizes.textSmall),
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );

  Future<String?> _backupPassword(AppLocalizations l10n) async {
    final controller = TextEditingController();
    final password = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.backupPasswordTitle),
        content: TextField(
          controller: controller,
          autofocus: true,
          obscureText: true,
          onSubmitted: (_) => Navigator.pop(context, controller.text),
          decoration: InputDecoration(
            hintText: l10n.backupPasswordHint,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: Text(l10n.continueAction),
          ),
        ],
      ),
    );
    controller.dispose();
    return password?.isEmpty == true ? null : password;
  }

  Future<void> _exportBackup(AppLocalizations l10n) async {
    final password = await _backupPassword(l10n);
    if (password == null) return;
    try {
      final path = await LogbookBackupService.exportBackup(
        database: widget.database,
        password: password,
      );
      if (mounted && path != null) {
        showAppSnackBar(context, l10n.backupSaved(path));
      }
    } catch (error) {
      if (mounted) {
        showAppSnackBar(context, l10n.backupFailed(error.toString()));
      }
    }
  }

  Future<void> _importBackup(AppLocalizations l10n) async {
    final password = await _backupPassword(l10n);
    if (password == null) return;
    try {
      await LogbookBackupService.importBackup(
        database: widget.database,
        password: password,
      );
      if (mounted) {
        showAppSnackBar(context, l10n.backupRestored);
      }
    } catch (error) {
      if (mounted) {
        showAppSnackBar(context, l10n.backupRestoreFailed);
      }
    }
  }

  Widget _curveLockSettings(AppLocalizations l10n) => _lockSettingsCard(
    title: l10n.curveLockSection,
    subtitle: l10n.curveLockSubtitle,
    currentMode: config.curveLockMode,
    options: [
      (
        LogbookConfig.curveLockAllOn,
        l10n.curveLockAllOn,
        l10n.curveLockAllOnDesc,
      ),
      (
        LogbookConfig.curveLockOnIfEntry,
        l10n.curveLockOnIfEntry,
        l10n.curveLockOnIfEntryDesc,
      ),
      (
        LogbookConfig.curveLockAllOff,
        l10n.curveLockAllOff,
        l10n.curveLockAllOffDesc,
      ),
    ],
    onSelect: (mode) async {
      _updateState(() => config.curveLockMode = mode);
      await _saveConfig();
    },
  );

  Widget _goalsLockSettings(AppLocalizations l10n) => _lockSettingsCard(
    title: l10n.goalsLockSection,
    subtitle: l10n.goalsLockSubtitle,
    currentMode: config.goalsLockMode,
    options: [
      (
        LogbookConfig.goalsLockStrict,
        l10n.goalsLockStrict,
        l10n.goalsLockStrictDesc,
      ),
      (
        LogbookConfig.goalsLockEmptyUnlocked,
        l10n.goalsLockEmptyUnlocked,
        l10n.goalsLockEmptyUnlockedDesc,
      ),
      (
        LogbookConfig.goalsLockPastWeeksOnly,
        l10n.goalsLockPastWeeksOnly,
        l10n.goalsLockPastWeeksOnlyDesc,
      ),
      (
        LogbookConfig.goalsLockPastWeeksEmptyUnlocked,
        l10n.goalsLockPastWeeksEmptyUnlocked,
        l10n.goalsLockPastWeeksEmptyUnlockedDesc,
      ),
      (
        LogbookConfig.goalsLockAllOff,
        l10n.goalsLockAllOff,
        l10n.goalsLockAllOffDesc,
      ),
    ],
    onSelect: (mode) async {
      _updateState(() => config.goalsLockMode = mode);
      await _saveConfig();
    },
  );

  Widget _logLockSettings(AppLocalizations l10n) => _lockSettingsCard(
    title: l10n.logLockSection,
    subtitle: l10n.logLockSubtitle,
    currentMode: config.logLockMode,
    options: [
      (
        LogbookConfig.logLockPastDays,
        l10n.logLockPastDays,
        l10n.logLockPastDaysDesc,
      ),
      (
        LogbookConfig.logLockAllOff,
        l10n.logLockAllOff,
        l10n.logLockAllOffDesc,
      ),
    ],
    onSelect: (mode) async {
      _updateState(() => config.logLockMode = mode);
      await _saveConfig();
    },
  );

  Widget _lockSettingsCard({
    required String title,
    required String subtitle,
    required String currentMode,
    required List<(String, String, String)> options,
    required Future<void> Function(String mode) onSelect,
  }) => Container(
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
            Icon(Icons.lock_outline_rounded, color: LogbookColors.aqua),
            const SizedBox(width: LogbookGaps.small),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textLarge,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: LogbookGaps.tiny),
        Text(
          subtitle,
          style: TextStyle(
            color: LogbookColors.muted,
            fontSize: LogbookFontSizes.textSmall,
            height: 1.35,
          ),
        ),
        const SizedBox(height: LogbookGaps.small),
        for (int i = 0; i < options.length; i++) ...[
          if (i > 0) const SizedBox(height: LogbookGaps.tiny),
          _curveLockOptionTile(
            title: options[i].$2,
            subtitle: options[i].$3,
            selected: currentMode == options[i].$1,
            onTap: () async {
              if (currentMode == options[i].$1) return;
              await onSelect(options[i].$1);
            },
          ),
        ],
      ],
    ),
  );

  Widget _curveLockOptionTile({
    required String title,
    required String subtitle,
    required bool selected,
    required VoidCallback onTap,
  }) => InkWell(
    borderRadius: BorderRadius.circular(LogbookRadii.medium),
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: selected
            ? LogbookColors.aqua.withValues(alpha: .14)
            : LogbookColors.panel,
        borderRadius: BorderRadius.circular(LogbookRadii.medium),
        border: Border.all(
          color: selected ? LogbookColors.aqua : LogbookColors.panelLight,
        ),
      ),
      child: Row(
        children: [
          Icon(
            selected
                ? Icons.radio_button_checked_rounded
                : Icons.radio_button_off_rounded,
            size: 18,
            color: selected ? LogbookColors.aqua : LogbookColors.muted,
          ),
          const SizedBox(width: LogbookGaps.small),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: LogbookColors.mint,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                    fontSize: LogbookFontSizes.textMedium,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: LogbookColors.muted,
                    fontSize: LogbookFontSizes.textTiny,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );

  Widget _curveSafetySettings(AppLocalizations l10n) => Container(
    padding: LogbookInsets.card,
    decoration: BoxDecoration(
      color: LogbookColors.deepTeal,
      borderRadius: BorderRadius.circular(LogbookRadii.card),
      border: Border.all(color: LogbookColors.panelLight),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.crisisSafetySection,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: LogbookFontSizes.textLarge,
          ),
        ),
        const SizedBox(height: LogbookGaps.small),
        Row(
          children: [
            Icon(Icons.timer_outlined, color: LogbookColors.aqua),
            const SizedBox(width: LogbookGaps.small),
            Expanded(
              child: Text(
                l10n.popupRecencyWindow,
                style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
              ),
            ),
            DropdownButton<int>(
              value: config.crisisPopupWindowMinutes,
              dropdownColor: LogbookColors.panel,
              items: [30, 60, 90, 120, 150, 180]
                  .map(
                    (minutes) => DropdownMenuItem(
                      value: minutes,
                      child: Text(
                        '$minutes ${l10n.minutesUnit}',
                        style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (value) async {
                if (value == null) return;
                _updateState(() => config.crisisPopupWindowMinutes = value);
                await _saveConfig();
              },
            ),
          ],
        ),
      ],
    ),
  );

  Widget _curveDotNumbersSettings(AppLocalizations l10n) => Container(
    padding: LogbookInsets.card,
    decoration: BoxDecoration(
      color: LogbookColors.deepTeal,
      borderRadius: BorderRadius.circular(LogbookRadii.card),
      border: Border.all(color: LogbookColors.panelLight),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.curveMiscSectionTitle,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: LogbookFontSizes.textLarge,
          ),
        ),
        const SizedBox(height: LogbookGaps.small),
        Row(
          key: const ValueKey('toggle_tension_dot_numbers'),
          children: [
            Icon(Icons.pin_outlined, color: LogbookColors.aqua),
            const SizedBox(width: LogbookGaps.small),
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () async {
                  _updateState(
                    () => config.showTensionDotNumbers =
                        !config.showTensionDotNumbers,
                  );
                  await _saveConfig();
                },
                child: Text(
                  l10n.showTensionDotNumbersLabel,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: LogbookFontSizes.textMedium,
                  ),
                ),
              ),
            ),
            Switch(
              value: config.showTensionDotNumbers,
              activeThumbColor: LogbookColors.aqua,
              onChanged: (value) async {
                _updateState(() => config.showTensionDotNumbers = value);
                await _saveConfig();
              },
            ),
          ],
        ),
        Divider(height: LogbookGaps.large, color: LogbookColors.panelLight),
        Row(
          children: [
            Icon(Icons.schedule_rounded, color: LogbookColors.aqua),
            const SizedBox(width: LogbookGaps.small),
            Expanded(
              child: Text(
                l10n.curveIntervalLabel,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textMedium,
                ),
              ),
            ),
            DropdownButton<int>(
              key: const ValueKey('curve_interval_dropdown'),
              value: config.curveIntervalMinutes,
              dropdownColor: LogbookColors.panel,
              items: [
                DropdownMenuItem(
                  value: 30,
                  child: Text(
                    l10n.curveInterval30m,
                    style: const TextStyle(
                      fontSize: LogbookFontSizes.textMedium,
                    ),
                  ),
                ),
                DropdownMenuItem(
                  value: 60,
                  child: Text(
                    l10n.curveInterval1h,
                    style: const TextStyle(
                      fontSize: LogbookFontSizes.textMedium,
                    ),
                  ),
                ),
                DropdownMenuItem(
                  value: 120,
                  child: Text(
                    l10n.curveInterval2h,
                    style: const TextStyle(
                      fontSize: LogbookFontSizes.textMedium,
                    ),
                  ),
                ),
              ],
              onChanged: (value) async {
                if (value == null) return;
                _updateState(() => config.curveIntervalMinutes = value);
                await _saveConfig();
              },
            ),
          ],
        ),
      ],
    ),
  );

  Widget _globalDissociationSettings(AppLocalizations l10n) => Container(
    padding: LogbookInsets.card,
    decoration: BoxDecoration(
      color: LogbookColors.deepTeal,
      borderRadius: BorderRadius.circular(LogbookRadii.card),
      border: Border.all(color: LogbookColors.panelLight),
    ),
    child: Material(
      type: MaterialType.transparency,
      child: SwitchListTile(
        key: const ValueKey('toggle_dissociation_diary'),
        contentPadding: EdgeInsets.zero,
        secondary: Icon(Icons.blur_on_rounded, color: LogbookColors.amber),
        title: Text(
          l10n.showDissociationDiaryLabel,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: LogbookFontSizes.textMedium,
          ),
        ),
        subtitle: Text(
          l10n.showDissociationDiarySubtitle,
          style: TextStyle(
            color: LogbookColors.muted,
            fontSize: LogbookFontSizes.textSmall,
          ),
        ),
        value: config.showDissociationDiary,
        onChanged: (value) async {
          _updateState(() => config.showDissociationDiary = value);
          await _saveConfig();
        },
      ),
    ),
  );

  Widget _globalCrisisContactsSettings(AppLocalizations l10n) => Container(
    padding: LogbookInsets.card,
    decoration: BoxDecoration(
      color: LogbookColors.deepTeal,
      borderRadius: BorderRadius.circular(LogbookRadii.card),
      border: Border.all(color: LogbookColors.panelLight),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.crisisSafetySection,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: LogbookFontSizes.textLarge,
          ),
        ),
        const SizedBox(height: LogbookGaps.small),
        Row(
          children: [
            Icon(Icons.phone_in_talk_outlined, color: LogbookColors.aqua),
            const SizedBox(width: LogbookGaps.small),
            Expanded(
              child: Text(
                l10n.showContactsSwitch,
                style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
              ),
            ),
            Switch(
              value: config.showCrisisContacts,
              activeThumbColor: LogbookColors.aqua,
              onChanged: (value) async {
                _updateState(() => config.showCrisisContacts = value);
                await _saveConfig();
              },
            ),
          ],
        ),
        if (config.showCrisisContacts) ...[
          Divider(color: LogbookColors.panelLight, height: LogbookGaps.large),
          _contactNumberRow(
            icon: Icons.person_outline_rounded,
            label: l10n.trustedContactNumberLabel,
            valueText: config.trustedContactNumber.trim().isNotEmpty
                ? config.trustedContactNumber.trim()
                : l10n.notSetLabel,
            onTap: () => _editContactNumber(
              l10n: l10n,
              title: l10n.trustedContactNumberLabel,
              initialValue: config.trustedContactNumber,
              hintText: l10n.phoneNumberHint,
              onSaved: (value) {
                config.trustedContactNumber = value;
              },
            ),
          ),
          Divider(color: LogbookColors.panelLight, height: LogbookGaps.large),
          _contactNumberRow(
            icon: Icons.support_agent_rounded,
            label: l10n.crisisHotlineNumberLabel,
            valueText: config.crisisHotlineNumber.trim().isNotEmpty
                ? config.crisisHotlineNumber.trim()
                : l10n.defaultNumberHint(
                    LogbookConfig.defaultCrisisHotlineForLanguage(
                      Localizations.localeOf(context).languageCode,
                    ),
                  ),
            onTap: () => _editContactNumber(
              l10n: l10n,
              title: l10n.crisisHotlineNumberLabel,
              initialValue: config.crisisHotlineNumber,
              hintText: l10n.defaultNumberHint(
                LogbookConfig.defaultCrisisHotlineForLanguage(
                  Localizations.localeOf(context).languageCode,
                ),
              ),
              onSaved: (value) {
                config.crisisHotlineNumber = value;
              },
            ),
          ),
        ],
      ],
    ),
  );

  Widget _contactNumberRow({
    required IconData icon,
    required String label,
    required String valueText,
    required VoidCallback onTap,
  }) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(LogbookRadii.medium),
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, color: LogbookColors.aqua),
          const SizedBox(width: LogbookGaps.small),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                ),
                const SizedBox(height: 2),
                Text(
                  valueText,
                  style: TextStyle(
                    color: LogbookColors.muted,
                    fontSize: LogbookFontSizes.textSmall,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.edit_outlined, color: LogbookColors.muted, size: 18),
        ],
      ),
    ),
  );

  Future<void> _editContactNumber({
    required AppLocalizations l10n,
    required String title,
    required String initialValue,
    required String hintText,
    required void Function(String value) onSaved,
  }) async {
    final controller = TextEditingController(text: initialValue);
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: LogbookColors.deepTeal,
        title: Text(title),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.phone,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[\d+\-\s()/]')),
          ],
          autofocus: true,
          decoration: InputDecoration(
            hintText: hintText,
            border: const OutlineInputBorder(),
          ),
        ),
        actions: [
          if (initialValue.trim().isNotEmpty)
            TextButton(
              onPressed: () => Navigator.pop(context, ''),
              child: Text(l10n.clearAction),
            ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () {
              final trimmed = controller.text.trim();
              if (trimmed.isNotEmpty) {
                final digitCount =
                    trimmed.replaceAll(RegExp(r'\D'), '').length;
                if (!RegExp(r'^[\d+\-\s()/]+$').hasMatch(trimmed) ||
                    digitCount < 3) {
                  showAppSnackBar(context, l10n.invalidPhoneNumber);
                  return;
                }
              }
              Navigator.pop(context, trimmed);
            },
            child: Text(l10n.save),
          ),
        ],
      ),
    );
    controller.dispose();
    if (result == null) return;
    _updateState(() => onSaved(result));
    await _saveConfig();
  }

  Widget _setupGroup(
    String title,
    List<String> items,
    bool behavior,
    AppLocalizations l10n,
  ) {
    final archivedList =
        behavior ? config.archivedTargetBehaviors : config.archivedSkills;

    return Container(
      width: double.infinity,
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
                behavior
                    ? Icons.shield_outlined
                    : Icons.auto_awesome_outlined,
                color: LogbookColors.aqua,
                size: 20,
              ),
              const SizedBox(width: LogbookGaps.small),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: LogbookFontSizes.textLarge,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: LogbookGaps.small),
          Wrap(
            spacing: LogbookGaps.small,
            runSpacing: LogbookGaps.small,
            children: [
              ...items.map(
                (item) => InputChip(
                  label: Text(
                    item,
                    style:
                        const TextStyle(fontSize: LogbookFontSizes.textSmall),
                  ),
                  onPressed: () => _editSetupItem(
                    item,
                    items,
                    archivedList,
                    behavior,
                    l10n,
                  ),
                  deleteIcon: const Icon(Icons.archive_outlined, size: 16),
                  deleteIconColor: LogbookColors.muted,
                  deleteButtonTooltipMessage: l10n.archive,
                  onDeleted: () async {
                    _updateState(() {
                      items.remove(item);
                      if (!archivedList.contains(item)) {
                        archivedList.add(item);
                      }
                    });
                    await _saveConfig();
                  },
                  backgroundColor: LogbookColors.panel,
                ),
              ),
              ActionChip(
                label: Text(
                  l10n.add,
                  style: const TextStyle(fontSize: LogbookFontSizes.textSmall),
                ),
                avatar: const Icon(Icons.add, size: 16),
                onPressed: () => _updateState(
                  () =>
                      behavior ? isAddingBehavior = true : isAddingSkill = true,
                ),
              ),
            ],
          ),
          if (archivedList.isNotEmpty) ...[
            const SizedBox(height: LogbookGaps.small),
            InkWell(
              onTap: () {
                _updateState(() {
                  if (behavior) {
                    _hideArchivedBehaviors = !_hideArchivedBehaviors;
                  } else {
                    _hideArchivedSkills = !_hideArchivedSkills;
                  }
                });
              },
              borderRadius: BorderRadius.circular(LogbookRadii.small),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Text(
                      '${l10n.archivedHeader} (${archivedList.length})',
                      style: TextStyle(
                        color: LogbookColors.muted,
                        fontSize: LogbookFontSizes.textSmall,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      (behavior ? _hideArchivedBehaviors : _hideArchivedSkills)
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: LogbookColors.muted,
                      size: 18,
                    ),
                  ],
                ),
              ),
            ),
            if (!(behavior ? _hideArchivedBehaviors : _hideArchivedSkills)) ...[
              const SizedBox(height: LogbookGaps.tiny),
              Wrap(
                spacing: LogbookGaps.small,
                runSpacing: LogbookGaps.small,
                children: [
                  for (final arch in archivedList)
                    InputChip(
                      label: Text(
                        arch,
                        style: TextStyle(
                          fontSize: LogbookFontSizes.textSmall,
                          color: LogbookColors.muted,
                        ),
                      ),
                      onPressed: () => _editSetupItem(
                        arch,
                        archivedList,
                        items,
                        behavior,
                        l10n,
                      ),
                      deleteIcon:
                          const Icon(Icons.unarchive_outlined, size: 16),
                      deleteIconColor: LogbookColors.aqua,
                      deleteButtonTooltipMessage: l10n.unarchive,
                      onDeleted: () async {
                        _updateState(() {
                          archivedList.remove(arch);
                          if (!items.contains(arch)) {
                            items.add(arch);
                          }
                        });
                        await _saveConfig();
                      },
                      backgroundColor: LogbookColors.panel.withValues(alpha: .5),
                    ),
                ],
              ),
            ],
          ],
          if ((behavior && isAddingBehavior) || (!behavior && isAddingSkill))
            Padding(
              padding: const EdgeInsets.only(top: LogbookPaddings.padSmall),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller:
                              behavior ? behaviorController : skillController,
                          autofocus: true,
                          decoration: InputDecoration(
                            hintText:
                                behavior ? l10n.hintBehavior : l10n.hintSkill,
                            hintStyle: TextStyle(
                              color: LogbookColors.muted,
                              fontSize: LogbookFontSizes.textSmall,
                              fontStyle: FontStyle.italic,
                            ),
                            isDense: true,
                            filled: true,
                            fillColor: LogbookColors.ink,
                            border: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.circular(LogbookRadii.medium),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => addItem(behavior: behavior),
                        icon: Icon(
                          Icons.check_rounded,
                          color: LogbookColors.aqua,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: LogbookGaps.tiny),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          behavior
                              ? l10n.allowPartialActionLabel
                              : l10n.allowPartialThoughtLabel,
                          style: const TextStyle(
                            fontSize: LogbookFontSizes.textSmall,
                          ),
                        ),
                      ),
                      Switch(
                        value: behavior
                            ? isAddingBehaviorPartial
                            : isAddingSkillPartial,
                        activeThumbColor: LogbookColors.aqua,
                        onChanged: (val) {
                          _updateState(() {
                            if (behavior) {
                              isAddingBehaviorPartial = val;
                            } else {
                              isAddingSkillPartial = val;
                            }
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
  Future<void> _editSetupItem(
    String item,
    List<String> currentList,
    List<String> otherList,
    bool behavior,
    AppLocalizations l10n,
  ) async {
    final partialSet = behavior
        ? config.partialActionBehaviors
        : config.partialThoughtSkills;
    final initialPartial = partialSet.contains(item);
    var allowPartial = initialPartial;
    final controller = TextEditingController(text: item);
    final result = await showDialog<(String, bool)>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: LogbookColors.panel,
          title: Text(l10n.editItem),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: controller,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: behavior ? l10n.hintBehavior : l10n.hintSkill,
                ),
              ),
              const SizedBox(height: LogbookGaps.small),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                title: Text(
                  behavior
                      ? l10n.allowPartialActionLabel
                      : l10n.allowPartialThoughtLabel,
                  style: const TextStyle(fontSize: LogbookFontSizes.textSmall),
                ),
                value: allowPartial,
                activeThumbColor: LogbookColors.aqua,
                onChanged: (val) => setDialogState(() => allowPartial = val),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () =>
                  Navigator.pop(context, (controller.text.trim(), allowPartial)),
              style: FilledButton.styleFrom(
                backgroundColor: LogbookColors.aqua,
                foregroundColor: LogbookColors.ink,
              ),
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );
    controller.dispose();
    if (result == null) return;
    final (updated, updatedPartial) = result;
    if (updated.isEmpty) return;

    if (updated == item) {
      if (updatedPartial != initialPartial) {
        _updateState(() {
          if (updatedPartial) {
            partialSet.add(item);
          } else {
            partialSet.remove(item);
          }
        });
        await _saveConfig();
      }
      return;
    }

    if (currentList.any((e) => e.toLowerCase() == updated.toLowerCase()) ||
        otherList.any((e) => e.toLowerCase() == updated.toLowerCase())) {
      if (mounted) {
        showAppSnackBar(context, l10n.nameCannotBeBlankOrDuplicate);
      }
      return;
    }

    final idx = currentList.indexOf(item);
    if (idx != -1) {
      _updateState(() {
        currentList[idx] = updated;
        partialSet.remove(item);
        if (updatedPartial) {
          partialSet.add(updated);
        }
      });
      if (behavior) {
        await widget.database.renameTargetBehavior(item, updated);
      } else {
        await widget.database.renameSkill(item, updated);
      }
      await _saveConfig();
    }
  }
}
