import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/database/logbook_database.dart';
import '../../core/models/log_item_config.dart';
import '../../core/models/logbook_config.dart';
import '../../l10n/app_localizations.dart';
import '../backup/logbook_backup_service.dart';
import '../crisis/emergency_skill_kit.dart';
import '../daily_protocol/daily_protocol_screen.dart';
import '../notifications/local_check_in_service.dart';
import '../review/review_screen.dart';
import '../tension_curve/tension_curve_screen.dart';

class LogbookHome extends StatefulWidget {
  const LogbookHome({
    super.key,
    required this.database,
    this.onLanguageChanged,
  });

  final LogbookDatabase database;
  final ValueChanged<String?>? onLanguageChanged;

  @override
  State<LogbookHome> createState() => _LogbookHomeState();
}

class _LogbookHomeState extends State<LogbookHome> {
  final LogbookConfig config = LogbookConfig();
  int selectedTab = 0;
  DateTime selectedDate = DateTime.now();
  bool isLoading = true;
  bool isAddingBehavior = false;
  bool isAddingSkill = false;
  final behaviorController = TextEditingController();
  final skillController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadConfig();
  }

  Future<void> _loadConfig() async {
    final saved = await widget.database.loadConfig();
    if (!mounted) return;
    setState(() {
      config.cycle.startHour = saved.cycle.startHour;
      config.targetBehaviors
        ..clear()
        ..addAll(saved.targetBehaviors);
      config.skills
        ..clear()
        ..addAll(saved.skills);
      config.hydrationTracked = saved.hydrationTracked;
      config.sleepHours = saved.sleepHours;
      config.crisisPopupWindowMinutes = saved.crisisPopupWindowMinutes;
      config.showCrisisContacts = saved.showCrisisContacts;
      config.languageCode = saved.languageCode;
      isLoading = false;
    });
  }

  Future<void> _saveConfig() => widget.database.saveConfig(config);

  @override
  void dispose() {
    behaviorController.dispose();
    skillController.dispose();
    super.dispose();
  }

  Future<void> showCycleEditor(AppLocalizations l10n) async {
    var selectedHour = config.cycle.startHour;
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: LogbookColors.deepTeal,
      showDragHandle: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.dayCycleTitle,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.dayCycleSubtitle,
                style: const TextStyle(color: LogbookColors.muted, height: 1.4),
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${selectedHour.toString().padLeft(2, '0')}:00 - ${selectedHour.toString().padLeft(2, '0')}:00',
                    style: const TextStyle(
                      color: LogbookColors.aqua,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Icon(Icons.schedule_rounded, color: LogbookColors.aqua),
                ],
              ),
              Slider(
                value: selectedHour.toDouble(),
                min: 0,
                max: 12,
                divisions: 12,
                activeColor: LogbookColors.aqua,
                inactiveColor: LogbookColors.panelLight,
                onChanged: (value) =>
                    setSheetState(() => selectedHour = value.round()),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () async {
                    config.cycle.startHour = selectedHour;
                    await _saveConfig();
                    if (context.mounted) Navigator.pop(context);
                    if (mounted) setState(() {});
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: LogbookColors.aqua,
                    foregroundColor: LogbookColors.ink,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: Text(
                    l10n.saveDayCycle,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> addItem({required bool behavior}) async {
    final controller = behavior ? behaviorController : skillController;
    final value = controller.text.trim();
    if (value.isEmpty) return;
    setState(() {
      (behavior ? config.targetBehaviors : config.skills).add(value);
      controller.clear();
      if (behavior) {
        isAddingBehavior = false;
      } else {
        isAddingSkill = false;
      }
    });
    await _saveConfig();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: SafeArea(
        child: isLoading
            ? const Center(
                child: CircularProgressIndicator(color: LogbookColors.aqua),
              )
            : IndexedStack(
                index: selectedTab,
                children: [
                  DailyProtocolScreen(
                    config: config,
                    database: widget.database,
                    date: selectedDate,
                    onDateChanged: (date) =>
                        setState(() => selectedDate = date),
                  ),
                  TensionCurveScreen(
                    config: config,
                    database: widget.database,
                    date: selectedDate,
                    onDateChanged: (date) =>
                        setState(() => selectedDate = date),
                  ),
                  ReviewScreen(config: config, database: widget.database),
                  _buildSettings(l10n),
                ],
              ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedTab,
        onDestinationSelected: (index) => setState(() => selectedTab = index),
        backgroundColor: LogbookColors.deepTeal,
        indicatorColor: LogbookColors.panelLight,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.waves_rounded),
            selectedIcon: const Icon(
              Icons.waves_rounded,
              color: LogbookColors.aqua,
            ),
            label: l10n.navLog,
          ),
          NavigationDestination(
            icon: const Icon(Icons.show_chart_rounded),
            selectedIcon: const Icon(
              Icons.show_chart_rounded,
              color: LogbookColors.aqua,
            ),
            label: l10n.navCurve,
          ),
          NavigationDestination(
            icon: const Icon(Icons.analytics_outlined),
            selectedIcon: const Icon(
              Icons.analytics_outlined,
              color: LogbookColors.aqua,
            ),
            label: l10n.navReview,
          ),
          NavigationDestination(
            icon: const Icon(Icons.tune_rounded),
            selectedIcon: const Icon(
              Icons.tune_rounded,
              color: LogbookColors.aqua,
            ),
            label: l10n.navSetup,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showEmergencySkillKit(
          context,
          showContacts: config.showCrisisContacts,
        ),
        backgroundColor: LogbookColors.coral,
        foregroundColor: LogbookColors.ink,
        tooltip: l10n.openEmergencyKit,
        child: const Icon(Icons.favorite_rounded),
      ),
    );
  }

  Widget _cycleCard(AppLocalizations l10n) => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: LogbookColors.panel,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: LogbookColors.panelLight),
    ),
    child: Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: LogbookColors.aqua.withValues(alpha: .12),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(Icons.bedtime_rounded, color: LogbookColors.aqua),
        ),
        const SizedBox(width: 13),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.dayCycleTitle,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 3),
              Text(
                '${config.cycle.startLabel} - ${config.cycle.endLabel}',
                style: const TextStyle(color: LogbookColors.mint, fontSize: 13),
              ),
            ],
          ),
        ),
        TextButton(
          onPressed: () => showCycleEditor(l10n),
          child: Text(l10n.edit),
        ),
      ],
    ),
  );

  Widget _languageCard(AppLocalizations l10n) {
    final currentLanguage = config.languageCode ?? 'system';
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: LogbookColors.panelLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.languageSection,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 5),
          Text(
            l10n.languageSubtitle,
            style: const TextStyle(
              color: LogbookColors.muted,
              fontSize: 12,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              const Icon(Icons.language_rounded, color: LogbookColors.aqua),
              const SizedBox(width: 12),
              Expanded(
                child: DropdownButton<String>(
                  value: currentLanguage,
                  isExpanded: true,
                  dropdownColor: LogbookColors.panel,
                  underline: const SizedBox.shrink(),
                  items: [
                    DropdownMenuItem(
                      value: 'system',
                      child: Text(l10n.languageSystem),
                    ),
                    DropdownMenuItem(
                      value: 'en',
                      child: Text(l10n.languageEn),
                    ),
                    DropdownMenuItem(
                      value: 'de',
                      child: Text(l10n.languageDe),
                    ),
                  ],
                  onChanged: (value) async {
                    if (value == null) return;
                    setState(() {
                      config.languageCode = value == 'system' ? null : value;
                    });
                    await _saveConfig();
                    widget.onLanguageChanged?.call(config.languageCode);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSettings(AppLocalizations l10n) => ListView(
    padding: const EdgeInsets.fromLTRB(20, 28, 20, 30),
    children: [
      Text(
        l10n.setupHeader,
        style: const TextStyle(
          color: LogbookColors.aqua,
          fontSize: 11,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.5,
        ),
      ),
      const SizedBox(height: 8),
      Text(
        l10n.setupTitle,
        style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
      ),
      const SizedBox(height: 8),
      Text(
        l10n.setupSubtitle,
        style: const TextStyle(color: LogbookColors.muted, height: 1.4),
      ),
      const SizedBox(height: 24),
      _languageCard(l10n),
      const SizedBox(height: 14),
      _cycleCard(l10n),
      const SizedBox(height: 18),
      _setupGroup(
        l10n.targetBehaviorsTitle,
        config.targetBehaviors,
        true,
        l10n,
      ),
      const SizedBox(height: 14),
      _setupGroup(l10n.skillsTitle, config.skills, false, l10n),
      const SizedBox(height: 18),
      _layoutCard(l10n),
      const SizedBox(height: 22),
      _safetySettings(l10n),
      const SizedBox(height: 22),
      _weekFourActions(l10n),
      const SizedBox(height: 22),
      Container(
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          color: LogbookColors.aqua.withValues(alpha: .08),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.lock_outline_rounded, color: LogbookColors.aqua),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                '${l10n.privateByDesignTitle}\n${l10n.privateByDesignBody}',
                style: const TextStyle(color: LogbookColors.mint, height: 1.4),
              ),
            ),
          ],
        ),
      ),
    ],
  );

  Widget _layoutCard(AppLocalizations l10n) => Container(
    padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(
      color: LogbookColors.deepTeal,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: LogbookColors.panelLight),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.dashboard_customize_outlined,
              color: LogbookColors.aqua,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                l10n.layoutCustomizationTitle,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        Text(
          l10n.layoutCustomizationSubtitle,
          style: const TextStyle(
            color: LogbookColors.muted,
            fontSize: 12,
            height: 1.35,
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: () => showLayoutCustomizer(l10n),
                icon: const Icon(Icons.tune_rounded, size: 16),
                label: Text(l10n.customizeLayoutButton),
                style: FilledButton.styleFrom(
                  backgroundColor: LogbookColors.panelLight,
                  foregroundColor: LogbookColors.mint,
                ),
              ),
            ),
            const SizedBox(width: 8),
            TextButton.icon(
              onPressed: () => resetLayoutToDefaults(l10n),
              icon: const Icon(Icons.refresh_rounded, size: 16),
              label: Text(l10n.resetLayoutButton),
              style: TextButton.styleFrom(
                foregroundColor: LogbookColors.coral,
              ),
            ),
          ],
        ),
      ],
    ),
  );

  Future<void> showLayoutCustomizer(AppLocalizations l10n) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: LogbookColors.ink,
      showDragHandle: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => DraggableScrollableSheet(
          initialChildSize: .85,
          minChildSize: .5,
          maxChildSize: .95,
          expand: false,
          builder: (context, scrollController) => Padding(
            padding: const EdgeInsets.fromLTRB(20, 6, 20, 24),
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
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    FilledButton.icon(
                      onPressed: () =>
                          showAddCustomFieldDialog(l10n, setSheetState),
                      icon: const Icon(Icons.add, size: 16),
                      label: Text(l10n.addField),
                      style: FilledButton.styleFrom(
                        backgroundColor: LogbookColors.aqua,
                        foregroundColor: LogbookColors.ink,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.layoutCustomizationSubtitle,
                  style: const TextStyle(
                    color: LogbookColors.muted,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView.separated(
                    controller: scrollController,
                    itemCount: config.layoutItems.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final item = config.layoutItems[index];
                      final isCustom = !LogItemConfig.defaultLayout().any(
                        (def) => def.id == item.id,
                      );
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: LogbookColors.panel,
                          borderRadius: BorderRadius.circular(12),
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
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${item.section} • ${item.type.name}',
                                    style: const TextStyle(
                                      color: LogbookColors.muted,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Switch(
                              value: item.enabled,
                              activeThumbColor: LogbookColors.aqua,
                              onChanged: (val) async {
                                setSheetState(() {
                                  config.layoutItems[index] =
                                      item.copyWith(enabled: val);
                                });
                                await _saveConfig();
                                if (mounted) setState(() {});
                              },
                            ),
                            if (isCustom)
                              IconButton(
                                icon: const Icon(
                                  Icons.delete_outline_rounded,
                                  color: LogbookColors.coral,
                                  size: 20,
                                ),
                                onPressed: () async {
                                  setSheetState(() {
                                    config.layoutItems.removeAt(index);
                                  });
                                  await _saveConfig();
                                  if (mounted) setState(() {});
                                },
                              ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> showAddCustomFieldDialog(
    AppLocalizations l10n,
    StateSetter setSheetState,
  ) async {
    final titleController = TextEditingController();
    var selectedType = LogItemType.text;

    await showDialog<void>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: LogbookColors.panel,
          title: Text(l10n.addField),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: titleController,
                autofocus: true,
                decoration: InputDecoration(
                  labelText: l10n.fieldTitle,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.fieldType,
                style: const TextStyle(
                  color: LogbookColors.muted,
                  fontSize: 12,
                ),
              ),
              DropdownButton<LogItemType>(
                value: selectedType,
                isExpanded: true,
                dropdownColor: LogbookColors.panel,
                items: [
                  DropdownMenuItem(
                    value: LogItemType.text,
                    child: Text(l10n.typeText),
                  ),
                  DropdownMenuItem(
                    value: LogItemType.scale,
                    child: Text(l10n.typeScale),
                  ),
                  DropdownMenuItem(
                    value: LogItemType.toggle,
                    child: Text(l10n.typeToggle),
                  ),
                  DropdownMenuItem(
                    value: LogItemType.number,
                    child: Text(l10n.typeNumber),
                  ),
                ],
                onChanged: (val) {
                  if (val != null) {
                    setDialogState(() => selectedType = val);
                  }
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () async {
                final title = titleController.text.trim();
                if (title.isEmpty) return;
                final id =
                    'custom_${DateTime.now().millisecondsSinceEpoch}';
                final newItem = LogItemConfig(
                  id: id,
                  section: 'custom',
                  type: selectedType,
                  customTitle: title,
                  min: 0,
                  max: 5,
                  enabled: true,
                );
                setSheetState(() {
                  config.layoutItems.add(newItem);
                });
                await _saveConfig();
                if (mounted) setState(() {});
                if (context.mounted) Navigator.pop(context);
              },
              child: Text(l10n.add),
            ),
          ],
        ),
      ),
    );
    titleController.dispose();
  }

  Future<void> resetLayoutToDefaults(AppLocalizations l10n) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: LogbookColors.panel,
        title: Text(l10n.resetLayoutButton),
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
            child: Text(l10n.resetLayoutButton),
          ),
        ],
      ),
    );

    if (confirm == true) {
      setState(() {
        config.layoutItems
          ..clear()
          ..addAll(LogItemConfig.defaultLayout());
      });
      await _saveConfig();
    }
  }

  String _itemTitle(LogItemConfig item, AppLocalizations l10n) {
    if (item.customTitle != null && item.customTitle!.isNotEmpty) {
      return item.customTitle!;
    }
    switch (item.titleKey) {
      case 'pleasantEvents':
        return l10n.pleasantEventsLabel;
      case 'difficultEvents':
        return l10n.difficultEventsLabel;
      case 'selfEfficacy':
        return l10n.selfEfficacyLabel;
      case 'distress':
        return l10n.distressLabel;
      case 'selfCompassion':
        return l10n.selfCompassionLabel;
      case 'suicidalIdeation':
        return l10n.suicidalIdeationLabel;
      case 'dissociation':
        return l10n.dissociationLabel;
      case 'sleepQuality':
        return l10n.sleepQualityLabel;
      case 'newWaysGroup':
        return l10n.newWaysHeader;
      case 'skillsApplied':
        return l10n.skillsAppliedLabel;
      case 'therapyTrust':
        return l10n.therapyTrustLabel;
      case 'problemBehaviorsGroup':
        return l10n.problemBehaviorHeader;
      case 'pleasantActivities':
        return l10n.pleasantActivitiesLabel;
      case 'exercise':
        return l10n.exerciseLabel;
      case 'therapyTasks':
        return l10n.therapyTasksLabel;
      case 'fluidIntake':
        return l10n.fluidIntakeLabel;
      case 'menstruation':
        return l10n.menstruationLabel;
      default:
        return item.id;
    }
  }

  Widget _weekFourActions(AppLocalizations l10n) => Container(
    padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(
      color: LogbookColors.deepTeal,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: LogbookColors.panelLight),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.privacyRhythmTitle,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 5),
        Text(
          l10n.privacyRhythmSubtitle,
          style: const TextStyle(
            color: LogbookColors.muted,
            fontSize: 12,
            height: 1.35,
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _exportBackup(l10n),
                icon: const Icon(Icons.upload_file_rounded),
                label: Text(l10n.exportBackup),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _importBackup(l10n),
                icon: const Icon(Icons.download_rounded),
                label: Text(l10n.restoreBackup),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: () => _scheduleCheckIn(l10n),
            icon: const Icon(Icons.notifications_active_outlined),
            label: Text(l10n.scheduleCheckIn),
            style: FilledButton.styleFrom(
              backgroundColor: LogbookColors.panelLight,
              foregroundColor: LogbookColors.mint,
            ),
          ),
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
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.backupSaved(path))),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.backupFailed(error.toString()))),
        );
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
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.backupRestored),
          ),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.backupRestoreFailed),
          ),
        );
      }
    }
  }

  Future<void> _scheduleCheckIn(AppLocalizations l10n) async {
    try {
      await LocalCheckInService.instance.initialize();
      final scheduled = await LocalCheckInService.instance
          .scheduleDailyCheckIn();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            scheduled
                ? l10n.checkInScheduled
                : l10n.notificationsUnavailableLinux,
          ),
        ),
      );
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.notificationsUnavailable),
          ),
        );
      }
    }
  }

  Widget _safetySettings(AppLocalizations l10n) => Container(
    padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(
      color: LogbookColors.deepTeal,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: LogbookColors.panelLight),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.crisisSafetySection,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 5),
        Text(
          l10n.crisisSafetySubtitle,
          style: const TextStyle(
            color: LogbookColors.muted,
            fontSize: 12,
            height: 1.35,
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            const Icon(Icons.timer_outlined, color: LogbookColors.aqua),
            const SizedBox(width: 12),
            Expanded(child: Text(l10n.popupRecencyWindow)),
            DropdownButton<int>(
              value: config.crisisPopupWindowMinutes,
              dropdownColor: LogbookColors.panel,
              items: [30, 60, 90, 120, 150, 180]
                  .map(
                    (minutes) => DropdownMenuItem(
                      value: minutes,
                      child: Text('$minutes ${l10n.minutesUnit}'),
                    ),
                  )
                  .toList(),
              onChanged: (value) async {
                if (value == null) return;
                setState(() => config.crisisPopupWindowMinutes = value);
                await _saveConfig();
              },
            ),
          ],
        ),
        const Divider(color: LogbookColors.panelLight, height: 24),
        Row(
          children: [
            const Icon(Icons.phone_in_talk_outlined, color: LogbookColors.aqua),
            const SizedBox(width: 12),
            Expanded(
              child: Text(l10n.showContactsSwitch),
            ),
            Switch(
              value: config.showCrisisContacts,
              activeThumbColor: LogbookColors.aqua,
              onChanged: (value) async {
                setState(() => config.showCrisisContacts = value);
                await _saveConfig();
              },
            ),
          ],
        ),
      ],
    ),
  );

  Widget _setupGroup(
    String title,
    List<String> items,
    bool behavior,
    AppLocalizations l10n,
  ) => Container(
    padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(
      color: LogbookColors.deepTeal,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: LogbookColors.panelLight),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ...items.map(
              (item) => InputChip(
                label: Text(item),
                onDeleted: items.length > 1
                    ? () async {
                        setState(() => items.remove(item));
                        await _saveConfig();
                      }
                    : null,
                deleteIconColor: LogbookColors.muted,
                backgroundColor: LogbookColors.panel,
              ),
            ),
            ActionChip(
              label: Text(l10n.add),
              avatar: const Icon(Icons.add, size: 16),
              onPressed: () => setState(
                () => behavior ? isAddingBehavior = true : isAddingSkill = true,
              ),
            ),
          ],
        ),
        if ((behavior && isAddingBehavior) || (!behavior && isAddingSkill))
          Padding(
            padding: const EdgeInsets.only(top: 14),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: behavior ? behaviorController : skillController,
                    autofocus: true,
                    decoration: InputDecoration(
                      hintText: behavior ? l10n.hintBehavior : l10n.hintSkill,
                      filled: true,
                      fillColor: LogbookColors.ink,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => addItem(behavior: behavior),
                  icon: const Icon(
                    Icons.check_rounded,
                    color: LogbookColors.aqua,
                  ),
                ),
              ],
            ),
          ),
      ],
    ),
  );
}
