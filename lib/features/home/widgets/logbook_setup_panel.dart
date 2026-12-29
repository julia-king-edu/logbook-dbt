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

  Widget _weekStartCard(AppLocalizations l10n) => Container(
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
            Icons.calendar_view_week_rounded,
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
                l10n.weekStartTitle,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textMedium,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${l10n.formatWeekday(config.weekStartDay)} – ${l10n.formatWeekday(weekEndWeekdayFor(config.weekStartDay))}',
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontSize: LogbookFontSizes.textSmall,
                ),
              ),
            ],
          ),
        ),
        TextButton(
          key: const ValueKey('edit_week_start_button'),
          onPressed: () => _showWeekStartEditor(l10n),
          child: Text(
            l10n.edit,
            style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
          ),
        ),
      ],
    ),
  );

  Future<void> _showWeekStartEditor(AppLocalizations l10n) async {
    final oldDay = config.weekStartDay;
    final newDay = await showDialog<int>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: LogbookColors.deepTeal,
        title: Text(l10n.weekStartDialogTitle),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var d = DateTime.monday; d <= DateTime.sunday; d++)
                ListTile(
                  key: ValueKey('week_start_option_$d'),
                  title: Text(l10n.formatWeekday(d)),
                  trailing: d == oldDay
                      ? Icon(Icons.check_rounded, color: LogbookColors.aqua)
                      : null,
                  onTap: () => Navigator.pop(context, d),
                ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel),
          ),
        ],
      ),
    );
    if (newDay == null || newDay == oldDay || !mounted) return;

    final hasWeekly = await widget.database.hasAnyWeeklyReviews();
    if (!mounted) return;

    if (hasWeekly) {
      final (:backwardDays, :forwardDays) = weekShiftOffsets(oldDay, newDay);
      final startName = l10n.formatWeekday(newDay);
      final endName = l10n.formatWeekday(weekEndWeekdayFor(newDay));
      final chosenShift = await showDialog<int>(
        context: context,
        builder: (context) => AlertDialog(
          key: const ValueKey('week_start_shift_dialog'),
          backgroundColor: LogbookColors.deepTeal,
          title: Text(l10n.weekStartShiftTitle),
          content: Text(l10n.weekStartShiftBody(startName, endName)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancel),
            ),
            OutlinedButton(
              key: const ValueKey('week_start_shift_backward'),
              onPressed: () => Navigator.pop(context, backwardDays),
              child: Text(l10n.weekStartShiftBackward(backwardDays.abs())),
            ),
            FilledButton(
              key: const ValueKey('week_start_shift_forward'),
              onPressed: () => Navigator.pop(context, forwardDays),
              child: Text(l10n.weekStartShiftForward(forwardDays)),
            ),
          ],
        ),
      );
      if (chosenShift == null || !mounted) return;
      await widget.database.migrateWeekStartDay(
        oldWeekStartDay: oldDay,
        newWeekStartDay: newDay,
        shiftDays: chosenShift,
      );
    }

    if (!mounted) return;
    _updateState(() => config.weekStartDay = newDay);
    await _saveConfig();
  }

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
              _weekStartCard(l10n),
              const SizedBox(height: LogbookGaps.section),
              _globalDissociationSettings(l10n),
              const SizedBox(height: LogbookGaps.section),
              _globalCrisisContactsSettings(l10n),
              const SizedBox(height: LogbookGaps.section),
              _backupSection(l10n),
              const SizedBox(height: LogbookGaps.section),
              Container(
                key: const ValueKey('privacy_notice_card'),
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.privateByDesignTitle,
                            style: TextStyle(
                              color: LogbookColors.mint,
                              fontWeight: FontWeight.w700,
                              fontSize: LogbookFontSizes.textSmall,
                              height: 1.35,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            l10n.privateByDesignBody,
                            style: TextStyle(
                              color: LogbookColors.mint,
                              fontSize: LogbookFontSizes.textSmall,
                              height: 1.35,
                            ),
                          ),
                          const SizedBox(height: LogbookGaps.small),
                          InkWell(
                            key: const ValueKey('privacy_policy_link'),
                            onTap: () => showPrivacyPolicyDialog(context),
                            borderRadius: BorderRadius.circular(
                              LogbookRadii.small,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 2),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.description_outlined,
                                    size: 15,
                                    color: LogbookColors.aqua,
                                  ),
                                  const SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      l10n.privacyPolicyLinkLabel,
                                      style: TextStyle(
                                        color: LogbookColors.aqua,
                                        fontWeight: FontWeight.w700,
                                        fontSize: LogbookFontSizes.textSmall,
                                        decoration: TextDecoration.underline,
                                        decorationColor: LogbookColors.aqua,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: LogbookGaps.section),
              const MedicalDisclaimerCard(
                key: ValueKey('medical_disclaimer_card'),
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

}
