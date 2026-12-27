part of '../logbook_home.dart';

extension _LogbookSetupLocksAndBackupPanel on _LogbookHomeState {
  Widget _backupSection(AppLocalizations l10n) {
    final lastBackupMs = config.lastBackupAtMillis;
    final daysSinceBackup = lastBackupMs != null
        ? DateTime.now()
            .difference(DateTime.fromMillisecondsSinceEpoch(lastBackupMs))
            .inDays
        : null;
    final showReminder = daysSinceBackup == null || daysSinceBackup >= 14;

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
          if (showReminder) ...[
            const SizedBox(height: LogbookGaps.small),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: LogbookColors.amber.withValues(alpha: .12),
                borderRadius: BorderRadius.circular(LogbookRadii.medium),
                border: Border.all(
                  color: LogbookColors.amber.withValues(alpha: .4),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    size: 16,
                    color: LogbookColors.amber,
                  ),
                  const SizedBox(width: LogbookGaps.small),
                  Expanded(
                    child: Text(
                      daysSinceBackup == null
                          ? l10n.backupReminderNever
                          : l10n.backupReminderDays(daysSinceBackup),
                      style: TextStyle(
                        color: LogbookColors.mint,
                        fontSize: LogbookFontSizes.textSmall,
                        height: 1.3,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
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
  }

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
        _updateState(
          () => config.lastBackupAtMillis =
              DateTime.now().millisecondsSinceEpoch,
        );
        await _saveConfig();
        if (mounted) {
          showAppSnackBar(context, l10n.backupSaved(path));
        }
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
