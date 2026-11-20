import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/database/logbook_database.dart';
import '../../core/models/log_item_config.dart';
import '../../core/models/logbook_config.dart';
import '../../l10n/app_localizations.dart';
import '../backup/logbook_backup_service.dart';
import '../crisis/emergency_skill_kit.dart';
import '../daily_goal/daily_goal_screen.dart';
import '../daily_protocol/daily_protocol_screen.dart';
import '../notifications/local_check_in_service.dart';
import '../review/review_screen.dart';
import '../shared/app_snackbar.dart';
import '../shared/tab_settings_card.dart';
import '../skills/skills_screen.dart';
import '../tension_curve/tension_curve_screen.dart';

class LogbookHome extends StatefulWidget {
  const LogbookHome({
    super.key,
    required this.database,
    this.onLanguageChanged,
    this.onThemeChanged,
  });

  final LogbookDatabase database;
  final ValueChanged<String?>? onLanguageChanged;
  final ValueChanged<String>? onThemeChanged;

  @override
  State<LogbookHome> createState() => _LogbookHomeState();
}

class _LogbookHomeState extends State<LogbookHome> {
  final LogbookConfig config = LogbookConfig();
  int selectedTab = 1; // Default to Curve (Spannungskurve)
  DateTime selectedDate = DateTime.now();
  bool isLoading = true;
  bool isAddingBehavior = false;
  bool isAddingSkill = false;
  bool isAddingBehaviorPartial = false;
  bool isAddingSkillPartial = false;
  final behaviorController = TextEditingController();
  final skillController = TextEditingController();
  bool _hideArchivedBehaviors = false;
  bool _hideArchivedSkills = false;
  bool _hideArchivedLayout = false;

  int _tabIndexForKey(String? key) {
    switch (key) {
      case 'goal':
        return 0;
      case 'curve':
        return 1;
      case 'log':
        return 2;
      case 'review':
        return 3;
      case 'skills':
        return 4;
      default:
        return 1;
    }
  }

  void _handleNotificationPayload() {
    final payload = LocalCheckInService.instance.pendingTabPayload.value;
    if (payload == null || !mounted) return;
    LocalCheckInService.instance.pendingTabPayload.value = null;
    setState(() {
      selectedTab = _tabIndexForKey(payload);
    });
  }

  @override
  void initState() {
    super.initState();
    LocalCheckInService.instance.pendingTabPayload
        .addListener(_handleNotificationPayload);
    _loadConfig();
  }

  Future<void> _loadConfig() async {
    final saved = await widget.database.loadConfig();
    if (!mounted) return;
    final pendingPayload = LocalCheckInService.instance.pendingTabPayload.value;
    if (pendingPayload != null) {
      LocalCheckInService.instance.pendingTabPayload.value = null;
    }
    setState(() {
      config.cycle.startHour = saved.cycle.startHour;
      config.targetBehaviors
        ..clear()
        ..addAll(saved.targetBehaviors);
      config.archivedTargetBehaviors
        ..clear()
        ..addAll(saved.archivedTargetBehaviors);
      config.skills
        ..clear()
        ..addAll(saved.skills);
      config.archivedSkills
        ..clear()
        ..addAll(saved.archivedSkills);
      config.layoutItems
        ..clear()
        ..addAll(saved.layoutItems);
      config.hydrationTracked = saved.hydrationTracked;
      config.sleepHours = saved.sleepHours;
      config.crisisPopupWindowMinutes = saved.crisisPopupWindowMinutes;
      config.showCrisisContacts = saved.showCrisisContacts;
      config.trustedContactNumber = saved.trustedContactNumber;
      config.crisisHotlineNumber = saved.crisisHotlineNumber;
      config.languageCode = saved.languageCode;
      config.themeMode = saved.themeMode;
      config.skillsLibrary = saved.skillsLibrary;
      config.dailyGoalMorningTimes = List<String>.from(
        saved.dailyGoalMorningTimes,
      );
      config.dailyGoalEveningTimes = List<String>.from(
        saved.dailyGoalEveningTimes,
      );
      config.curveReminderTimes = List<String>.from(
        saved.curveReminderTimes,
      );
      config.defaultTab = saved.defaultTab;
      config.userName = saved.userName;
      config.userNamePrompted = saved.userNamePrompted;
      selectedTab = _tabIndexForKey(pendingPayload ?? saved.defaultTab);
      isLoading = false;
    });
  }

  Future<void> _editUserName(AppLocalizations l10n) async {
    final controller = TextEditingController(text: config.userName);
    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: LogbookColors.deepTeal,
        title: Text(l10n.userNameLabel),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: InputDecoration(
            hintText: l10n.userNameHint,
            border: const OutlineInputBorder(),
          ),
        ),
        actions: [
          if (config.userName.trim().isNotEmpty)
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, ''),
              child: Text(l10n.clearAction),
            ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, controller.text.trim()),
            child: Text(l10n.save),
          ),
        ],
      ),
    );
    controller.dispose();
    if (result == null || !mounted) return;
    setState(() {
      config.userName = result.trim();
      config.userNamePrompted = true;
    });
    await _saveConfig();
  }

  Widget _userNameCard(AppLocalizations l10n) {
    final trimmed = config.userName.trim();
    return Container(
      padding: LogbookInsets.card,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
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
              Icons.person_outline_rounded,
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
                  l10n.userNameLabel,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: LogbookFontSizes.textMedium,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  trimmed.isNotEmpty ? trimmed : l10n.notSetLabel,
                  style: TextStyle(
                    color: trimmed.isNotEmpty
                        ? LogbookColors.mint
                        : LogbookColors.muted,
                    fontSize: LogbookFontSizes.textSmall,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () => _editUserName(l10n),
            child: Text(
              l10n.edit,
              style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _saveConfig() async {
    await widget.database.saveConfig(config);
  }

  @override
  void dispose() {
    LocalCheckInService.instance.pendingTabPayload
        .removeListener(_handleNotificationPayload);
    behaviorController.dispose();
    skillController.dispose();
    super.dispose();
  }

  Future<void> showCycleEditor(AppLocalizations l10n) async {
    var selectedHour = config.cycle.startHour;
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      backgroundColor: LogbookColors.deepTeal,
      showDragHandle: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: LogbookInsets.dialog,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.dayCycleTitle,
                style: const TextStyle(
                  fontSize: LogbookFontSizes.textTitle,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: LogbookGaps.small),
              Text(
                l10n.dayCycleSubtitle,
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: LogbookFontSizes.textSmall,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: LogbookGaps.large),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${selectedHour.toString().padLeft(2, '0')}:00 - ${selectedHour.toString().padLeft(2, '0')}:00',
                    style: TextStyle(
                      color: LogbookColors.aqua,
                      fontSize: LogbookFontSizes.textHuge,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Icon(Icons.schedule_rounded, color: LogbookColors.aqua),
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
              const SizedBox(height: LogbookGaps.small),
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
                    padding: LogbookInsets.cardTight,
                  ),
                  child: Text(
                    l10n.saveDayCycle,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: LogbookFontSizes.textMedium,
                    ),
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
    final l10n = AppLocalizations.of(context);
    final controller = behavior ? behaviorController : skillController;
    final value = controller.text.trim();
    if (value.isEmpty) {
      showAppSnackBar(context, l10n.nameCannotBeBlankOrDuplicate);
      return;
    }

    final existingActive = behavior ? config.targetBehaviors : config.skills;
    final existingArchived =
        behavior ? config.archivedTargetBehaviors : config.archivedSkills;

    if (existingActive.any(
      (e) => e.trim().toLowerCase() == value.toLowerCase(),
    )) {
      showAppSnackBar(context, l10n.nameCannotBeBlankOrDuplicate);
      return;
    }

    final archivedIndex = existingArchived.indexWhere(
      (e) => e.trim().toLowerCase() == value.toLowerCase(),
    );

    setState(() {
      final String targetName;
      if (archivedIndex != -1) {
        final restored = existingArchived.removeAt(archivedIndex);
        existingActive.add(restored);
        targetName = restored;
      } else {
        existingActive.add(value);
        targetName = value;
      }
      final partialSet = behavior
          ? config.partialActionBehaviors
          : config.partialThoughtSkills;
      final allowPartial =
          behavior ? isAddingBehaviorPartial : isAddingSkillPartial;
      if (allowPartial) {
        partialSet.add(targetName);
      } else {
        partialSet.remove(targetName);
      }
      controller.clear();
      if (behavior) {
        isAddingBehavior = false;
        isAddingBehaviorPartial = false;
      } else {
        isAddingSkill = false;
        isAddingSkillPartial = false;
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
            ? Center(
                child: CircularProgressIndicator(color: LogbookColors.aqua),
              )
            : IndexedStack(
                index: selectedTab,
                children: [
                  DailyGoalScreen(
                    config: config,
                    database: widget.database,
                    date: selectedDate,
                    onDateChanged: (date) =>
                        setState(() => selectedDate = date),
                    isActive: selectedTab == 0,
                    settingsBuilder: (expanded, onClose) =>
                        _buildInlineSettings(l10n, 'goal', expanded, onClose),
                  ),
                  TensionCurveScreen(
                    config: config,
                    database: widget.database,
                    date: selectedDate,
                    onDateChanged: (date) =>
                        setState(() => selectedDate = date),
                    isActive: selectedTab == 1,
                    settingsBuilder: (expanded, onClose) =>
                        _buildInlineSettings(l10n, 'curve', expanded, onClose),
                  ),
                  DailyProtocolScreen(
                    config: config,
                    database: widget.database,
                    date: selectedDate,
                    onDateChanged: (date) =>
                        setState(() => selectedDate = date),
                    isActive: selectedTab == 2,
                    settingsBuilder: (expanded, onClose) =>
                        _buildInlineSettings(l10n, 'log', expanded, onClose),
                  ),
                  ReviewScreen(
                    config: config,
                    database: widget.database,
                    isActive: selectedTab == 3,
                    settingsBuilder: (expanded, onClose) =>
                        _buildInlineSettings(l10n, 'review', expanded, onClose),
                  ),
                  SkillsScreen(
                    config: config,
                    database: widget.database,
                  ),
                ],
              ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: NavigationBar(
          selectedIndex: selectedTab,
          onDestinationSelected: (index) => setState(() => selectedTab = index),
          backgroundColor: LogbookColors.deepTeal,
          indicatorColor: LogbookColors.panelLight,
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.flag_outlined),
              selectedIcon: Icon(
                Icons.flag_rounded,
                color: LogbookColors.aqua,
              ),
              label: l10n.dailyGoalTab,
            ),
            NavigationDestination(
              icon: const Icon(Icons.show_chart_rounded),
              selectedIcon: Icon(
                Icons.show_chart_rounded,
                color: LogbookColors.aqua,
              ),
              label: l10n.navCurve,
            ),
            NavigationDestination(
              icon: const Icon(Icons.waves_rounded),
              selectedIcon: Icon(
                Icons.waves_rounded,
                color: LogbookColors.aqua,
              ),
              label: l10n.navLog,
            ),
            NavigationDestination(
              icon: const Icon(Icons.analytics_outlined),
              selectedIcon: Icon(
                Icons.analytics_outlined,
                color: LogbookColors.aqua,
              ),
              label: l10n.navReview,
            ),
            NavigationDestination(
              icon: const Icon(Icons.psychology_alt_outlined),
              selectedIcon: Icon(
                Icons.psychology_alt_rounded,
                color: LogbookColors.aqua,
              ),
              label: l10n.navSkills,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showEmergencySkillKit(
          context,
          showContacts: config.showCrisisContacts,
          config: config,
          database: widget.database,
        ),
        backgroundColor: LogbookColors.coral,
        foregroundColor: LogbookColors.ink,
        tooltip: l10n.openEmergencyKit,
        child: const Icon(Icons.favorite_rounded),
      ),
    );
  }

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
    setState(() => config.themeMode = nextValue);
    await _saveConfig();
    widget.onThemeChanged?.call(nextValue);
  }

  Future<void> _toggleMaterialYou() async {
    final parts = _themeParts();
    final nextValue = _storageThemeValue(parts.mode, !parts.materialYou);
    setState(() => config.themeMode = nextValue);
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
    setState(() {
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
    final parts = _themeParts();
    final brightnessIcon = switch (parts.mode) {
      'light' => Icons.light_mode_rounded,
      'system' => Icons.brightness_auto_rounded,
      _ => Icons.dark_mode_rounded,
    };

    final localWidgets = switch (tabKey) {
      'curve' => <Widget>[_curveSafetySettings(l10n)],
      'log' => <Widget>[
          _layoutCard(l10n),
          const SizedBox(height: LogbookGaps.section),
          _setupGroup(
            l10n.problemBehaviorHeader,
            config.targetBehaviors,
            true,
            l10n,
          ),
          const SizedBox(height: LogbookGaps.section),
          _setupGroup(l10n.newWaysHeader, config.skills, false, l10n),
        ],
      _ => const <Widget>[],
    };

    final localTitle = switch (tabKey) {
      'curve' => l10n.tabSettingsTitle(l10n.navCurve),
      'log' => l10n.tabSettingsTitle(l10n.navLog),
      _ => '',
    };
    final localIcon = switch (tabKey) {
      'curve' => Icons.show_chart_rounded,
      'log' => Icons.waves_rounded,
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
              setState(() => config.defaultTab = val);
              await _saveConfig();
            },
          ),
        ),
      ],
    ),
  );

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
      ],
    ),
  );

  Future<void> showLayoutCustomizer(AppLocalizations l10n) async {
    const sectionKeys = [
      'whatHappened',
      'symptoms',
      'newWays',
      'problemBehavior',
      'dailyProtocol',
    ];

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
          builder: (context, scrollController) => Padding(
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
          for (var i = 0; i < activeItems.length; i++) ...[
            _buildCustomizerItemRow(
              item: activeItems[i],
              indexInSection: i,
              totalInSection: activeItems.length,
              secKey: secKey,
              l10n: l10n,
              setSheetState: setSheetState,
            ),
            const SizedBox(height: LogbookGaps.tiny),
          ],
        if (archivedItems.isNotEmpty) ...[
          const SizedBox(height: LogbookGaps.small),
          InkWell(
            onTap: () {
              setSheetState(() {
                _hideArchivedLayout = !_hideArchivedLayout;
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
                    _hideArchivedLayout
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: LogbookColors.muted,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
          if (!_hideArchivedLayout) ...[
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
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              InkWell(
                onTap: indexInSection > 0
                    ? () => _moveItemInSection(secKey, item, -1, setSheetState)
                    : null,
                child: Icon(
                  Icons.arrow_drop_up_rounded,
                  size: 20,
                  color:
                      indexInSection > 0
                          ? LogbookColors.aqua
                          : LogbookColors.muted.withValues(alpha: .3),
                ),
              ),
              InkWell(
                onTap: indexInSection < totalInSection - 1
                    ? () => _moveItemInSection(secKey, item, 1, setSheetState)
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
          Switch(
            value: item.enabled,
            activeThumbColor: LogbookColors.aqua,
            onChanged: (val) async {
              setSheetState(() {
                config.layoutItems[globalIndex] = item.copyWith(enabled: val);
              });
              await _saveConfig();
              if (mounted) setState(() {});
            },
          ),
          if (isCustom) ...[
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
                  builder: (context) => _AddCustomItemWizardDialog(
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
                  if (mounted) setState(() {});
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
                if (mounted) setState(() {});
              },
            ),
          ],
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
                  builder: (context) => _AddCustomItemWizardDialog(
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
                  if (mounted) setState(() {});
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
                    item.copyWith(archived: false);
              });
              await _saveConfig();
              if (mounted) setState(() {});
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
    if (mounted) setState(() {});
  }

  Future<void> _addCustomItemToSection(
    String section,
    AppLocalizations l10n,
    StateSetter setSheetState,
  ) async {
    final newItem = await showDialog<LogItemConfig>(
      context: context,
      builder: (context) => _AddCustomItemWizardDialog(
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
    if (mounted) setState(() {});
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
      setState(() {
        config.layoutItems
          ..clear()
          ..addAll(LogItemConfig.defaultLayout());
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
                setState(() => config.crisisPopupWindowMinutes = value);
                await _saveConfig();
              },
            ),
          ],
        ),
      ],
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
                setState(() => config.showCrisisContacts = value);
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
    setState(() => onSaved(result));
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
                    setState(() {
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
                onPressed: () => setState(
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
                setState(() {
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
                        setState(() {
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
                          setState(() {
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
        setState(() {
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
      setState(() {
        currentList[idx] = updated;
        partialSet.remove(item);
        if (updatedPartial) {
          partialSet.add(updated);
        }
      });
      await _saveConfig();
    }
  }
}

class _AddCustomItemWizardDialog extends StatefulWidget {
  const _AddCustomItemWizardDialog({
    required this.section,
    required this.existingItems,
    required this.l10n,
    this.initialItem,
  });

  final String section;
  final List<LogItemConfig> existingItems;
  final AppLocalizations l10n;
  final LogItemConfig? initialItem;

  @override
  State<_AddCustomItemWizardDialog> createState() =>
      _AddCustomItemWizardDialogState();
}

class _AddCustomItemWizardDialogState
    extends State<_AddCustomItemWizardDialog> {
  int _step = 0; // 0: Title & Type, 1: Min/Max/Interpretation, 2: Values & Meanings

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _unitController = TextEditingController();
  final TextEditingController _numberMinController = TextEditingController();
  final TextEditingController _numberMaxController = TextEditingController();
  final TextEditingController _numberStepsController = TextEditingController();
  final TextEditingController _hintController = TextEditingController();
  LogItemType _selectedType = LogItemType.scale;

  int _min = 0;
  int _max = 5;
  String _interpretation = 'negative'; // 'positive', 'negative', 'neutral', 'custom'
  bool _unitPrefix = false;
  bool _allowPartial = false;

  final Map<int, TextEditingController> _meaningControllers = {};
  final Map<int, String> _valueColors = {};

  @override
  void initState() {
    super.initState();
    if (widget.initialItem != null) {
      final it = widget.initialItem!;
      _titleController.text = it.customTitle ?? it.localizedTitle(widget.l10n);
      _selectedType = it.type;
      _min = it.min;
      _max = it.max;
      _interpretation = it.interpretation;
      _allowPartial = it.allowPartial;
      _unitController.text = it.unit;
      _unitPrefix = it.unitPrefix;
      if (it.numberMin != null) {
        _numberMinController.text = '${it.numberMin}';
      }
      if (it.numberMax != null) {
        _numberMaxController.text = '${it.numberMax}';
      }
      if (it.numberSteps.isNotEmpty) {
        _numberStepsController.text = it.numberSteps.join(', ');
      }
      _hintController.text = it.hintText;
      for (final e in it.valueLabels.entries) {
        _meaningControllers[e.key] = TextEditingController(text: e.value);
      }
      for (final e in it.valueColors.entries) {
        _valueColors[e.key] = e.value;
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _unitController.dispose();
    _numberMinController.dispose();
    _numberMaxController.dispose();
    _numberStepsController.dispose();
    _hintController.dispose();
    for (final c in _meaningControllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  bool _isTitleInvalid() {
    final title = _titleController.text.trim();
    if (title.isEmpty) return true;
    final lower = title.toLowerCase();
    return widget.existingItems.any((item) {
      if (widget.initialItem != null && item.id == widget.initialItem!.id) {
        return false;
      }
      final t = (item.customTitle ?? item.localizedTitle(widget.l10n))
          .trim()
          .toLowerCase();
      return t == lower;
    });
  }

  void _initValuesStep() {
    for (var v = _min; v <= _max; v++) {
      _meaningControllers[v] ??= TextEditingController();
      _valueColors[v] ??= LogItemConfig.plannedColorName(
        interpretation: _interpretation,
        value: v,
        min: _min,
        max: _max,
      );
    }
  }

  void _finish() {
    final title = _titleController.text.trim();
    if (title.isEmpty || _isTitleInvalid()) return;

    final id = widget.initialItem?.id ??
        'custom_${DateTime.now().millisecondsSinceEpoch}';
    final labels = <int, String>{};
    for (var v = _min; v <= _max; v++) {
      final t = _meaningControllers[v]?.text.trim();
      if (t != null && t.isNotEmpty) {
        labels[v] = t;
      }
    }

    final item = LogItemConfig(
      id: id,
      section: widget.initialItem?.section ?? widget.section,
      type: _selectedType,
      customTitle: title,
      min: _selectedType == LogItemType.scale ? _min : 0,
      max: _selectedType == LogItemType.scale ? _max : 5,
      interpretation:
          (_selectedType == LogItemType.scale ||
                  _selectedType == LogItemType.toggle)
              ? _interpretation
              : 'neutral',
      allowPartial:
          _selectedType == LogItemType.toggle ? _allowPartial : false,
      valueLabels: labels,
      valueColors: _selectedType == LogItemType.scale ? _valueColors : const {},
      unit: _selectedType == LogItemType.number
          ? _unitController.text.trim()
          : (widget.initialItem?.unit ?? ''),
      unitPrefix: _selectedType == LogItemType.number
          ? _unitPrefix
          : (widget.initialItem?.unitPrefix ?? false),
      numberMin: _selectedType == LogItemType.number
          ? int.tryParse(_numberMinController.text.trim())
          : widget.initialItem?.numberMin,
      numberMax: _selectedType == LogItemType.number
          ? int.tryParse(_numberMaxController.text.trim())
          : widget.initialItem?.numberMax,
      numberSteps: _selectedType == LogItemType.number
          ? _numberStepsController.text
              .split(RegExp(r'[,\s]+'))
              .map((s) => int.tryParse(s.trim()))
              .whereType<int>()
              .where((v) => v != 0)
              .toList()
          : (widget.initialItem?.numberSteps ?? const []),
      hintText: _selectedType == LogItemType.text
          ? _hintController.text.trim()
          : (widget.initialItem?.hintText ?? ''),
      enabled: widget.initialItem?.enabled ?? true,
      archived: widget.initialItem?.archived ?? false,
    );
    Navigator.pop(context, item);
  }

  Future<void> _pickColorForValue(int value) async {
    final options = [
      (
        'positiveGreen',
        widget.l10n.colorPositiveGreen,
        LogbookColors.positiveGreen,
      ),
      ('default', widget.l10n.colorDefault, LogbookColors.aqua),
      ('amber', widget.l10n.colorAmber, LogbookColors.amber),
      ('coral', widget.l10n.colorCoral, LogbookColors.coral),
    ];

    final chosen = await showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        backgroundColor: LogbookColors.panel,
        title: Text('${widget.l10n.interpretationLabel}: $value'),
        children: [
          for (final (key, label, color) in options)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, key),
              child: Row(
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Text(
                    label,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
        ],
      ),
    );

    if (chosen != null) {
      setState(() {
        _valueColors[value] = chosen;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    switch (_step) {
      case 1:
        return switch (_selectedType) {
          LogItemType.scale => _buildStep1ScaleParams(),
          LogItemType.toggle => _buildStep1ToggleParams(),
          LogItemType.number => _buildStep1NumberParams(),
          LogItemType.text => _buildStep1TextParams(),
          LogItemType.entityGroup => _buildStep0TitleAndType(),
        };
      case 2:
        return _buildStep2Values();
      case 0:
      default:
        return _buildStep0TitleAndType();
    }
  }

  Widget _buildStep0TitleAndType() {
    return AlertDialog(
      backgroundColor: LogbookColors.panel,
      title: Text(
        widget.initialItem != null
            ? widget.l10n.editItem
            : widget.l10n.addField,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: LogbookFontSizes.textLarge,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _titleController,
            autofocus: true,
            decoration: InputDecoration(
              labelText: widget.l10n.fieldTitle,
            ),
          ),
          const SizedBox(height: LogbookGaps.medium),
          Text(
            widget.l10n.fieldType,
            style: TextStyle(
              color: LogbookColors.muted,
              fontSize: LogbookFontSizes.textSmall,
            ),
          ),
          DropdownButton<LogItemType>(
            value: _selectedType,
            isExpanded: true,
            dropdownColor: LogbookColors.panel,
            items: [
              DropdownMenuItem(
                value: LogItemType.scale,
                child: Text(
                  widget.l10n.typeScale,
                  style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                ),
              ),
              DropdownMenuItem(
                value: LogItemType.toggle,
                child: Text(
                  widget.l10n.typeToggle,
                  style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                ),
              ),
              DropdownMenuItem(
                value: LogItemType.number,
                child: Text(
                  widget.l10n.typeNumber,
                  style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                ),
              ),
              DropdownMenuItem(
                value: LogItemType.text,
                child: Text(
                  widget.l10n.typeText,
                  style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                ),
              ),
            ],
            onChanged: (val) {
              if (val != null) {
                setState(() {
                  _selectedType = val;
                  if (widget.initialItem == null && val == LogItemType.toggle) {
                    _interpretation = 'positive';
                  }
                });
              }
            },
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(widget.l10n.cancel),
        ),
        FilledButton(
          onPressed: () {
            final title = _titleController.text.trim();
            if (title.isEmpty || _isTitleInvalid()) {
              showAppSnackBar(context, widget.l10n.nameCannotBeBlankOrDuplicate);
              return;
            }
            setState(() => _step = 1);
          },
          child: Text(widget.l10n.nextStep),
        ),
      ],
    );
  }

  Widget _buildStep1ToggleParams() {
    return AlertDialog(
      backgroundColor: LogbookColors.panel,
      title: Text(
        '${_titleController.text.trim()} – ${widget.l10n.typeToggle}',
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: LogbookFontSizes.textLarge,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.l10n.interpretationLabel,
            style: TextStyle(
              color: LogbookColors.muted,
              fontSize: LogbookFontSizes.textSmall,
            ),
          ),
          DropdownButton<String>(
            value: (_interpretation == 'positive' ||
                    _interpretation == 'negative' ||
                    _interpretation == 'neutral')
                ? _interpretation
                : 'neutral',
            isExpanded: true,
            dropdownColor: LogbookColors.panel,
            items: [
              DropdownMenuItem(
                value: 'positive',
                child: Text(
                  widget.l10n.interpretationPositive,
                  style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                ),
              ),
              DropdownMenuItem(
                value: 'negative',
                child: Text(
                  widget.l10n.interpretationNegative,
                  style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                ),
              ),
              DropdownMenuItem(
                value: 'neutral',
                child: Text(
                  widget.l10n.interpretationNeutral,
                  style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                ),
              ),
            ],
            onChanged: (val) {
              if (val != null) {
                setState(() => _interpretation = val);
              }
            },
          ),
          const SizedBox(height: LogbookGaps.small),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            title: Text(
              widget.l10n.allowPartialToggleLabel,
              style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
            ),
            value: _allowPartial,
            activeThumbColor: LogbookColors.aqua,
            onChanged: (val) => setState(() => _allowPartial = val),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => setState(() => _step = 0),
          child: Text(widget.l10n.back),
        ),
        FilledButton(
          onPressed: _finish,
          child: Text(
            widget.initialItem != null ? widget.l10n.save : widget.l10n.add,
          ),
        ),
      ],
    );
  }

  bool _validateNumberParams() {
    final minText = _numberMinController.text.trim();
    final maxText = _numberMaxController.text.trim();
    final minVal = minText.isEmpty ? null : int.tryParse(minText);
    final maxVal = maxText.isEmpty ? null : int.tryParse(maxText);
    if ((minText.isNotEmpty && minVal == null) ||
        (maxText.isNotEmpty && maxVal == null) ||
        (minVal != null && maxVal != null && minVal >= maxVal)) {
      showAppSnackBar(context, widget.l10n.invalidNumberRange);
      return false;
    }

    final stepsText = _numberStepsController.text.trim();
    if (stepsText.isNotEmpty) {
      final parts = stepsText.split(',').map((s) => s.trim()).toList();
      final valid = parts.every((p) {
        final v = int.tryParse(p);
        return p.isNotEmpty && v != null && v != 0;
      });
      if (!valid) {
        showAppSnackBar(context, widget.l10n.invalidNumberSteps);
        return false;
      }
    }
    return true;
  }

  Widget _buildStep1NumberParams() {
    return AlertDialog(
      backgroundColor: LogbookColors.panel,
      title: Text(
        '${_titleController.text.trim()} – ${widget.l10n.typeNumber}',
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: LogbookFontSizes.textLarge,
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: TextField(
                    controller: _unitController,
                    decoration: InputDecoration(
                      labelText: widget.l10n.unitLabel,
                      hintText: widget.l10n.unitHint,
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: LogbookGaps.small),
                Text(
                  widget.l10n.unitPreLabel,
                  style: TextStyle(
                    color: _unitPrefix
                        ? LogbookColors.aqua
                        : LogbookColors.muted,
                    fontSize: LogbookFontSizes.textSmall,
                    fontWeight:
                        _unitPrefix ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
                Switch(
                  value: !_unitPrefix,
                  activeThumbColor: LogbookColors.aqua,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  onChanged: (isPost) => setState(() => _unitPrefix = !isPost),
                ),
                Text(
                  widget.l10n.unitPostLabel,
                  style: TextStyle(
                    color: !_unitPrefix
                        ? LogbookColors.aqua
                        : LogbookColors.muted,
                    fontSize: LogbookFontSizes.textSmall,
                    fontWeight:
                        !_unitPrefix ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: LogbookGaps.medium),
            Text(
              widget.l10n.numberRangeLabel,
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textSmall,
              ),
            ),
            const SizedBox(height: LogbookGaps.small),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _numberMinController,
                    keyboardType: const TextInputType.numberWithOptions(
                      signed: true,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[-\d]')),
                    ],
                    decoration: InputDecoration(
                      hintText: widget.l10n.numberMinLabel,
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: LogbookGaps.medium),
                Expanded(
                  child: TextField(
                    controller: _numberMaxController,
                    keyboardType: const TextInputType.numberWithOptions(
                      signed: true,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[-\d]')),
                    ],
                    decoration: InputDecoration(
                      hintText: widget.l10n.numberMaxLabel,
                      isDense: true,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: LogbookGaps.medium),
            TextField(
              controller: _numberStepsController,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[\d,\s-]')),
              ],
              decoration: InputDecoration(
                labelText: widget.l10n.numberStepsLabel,
                hintText: widget.l10n.numberStepsHint,
                isDense: true,
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => setState(() => _step = 0),
          child: Text(widget.l10n.back),
        ),
        FilledButton(
          onPressed: () {
            if (_validateNumberParams()) {
              _finish();
            }
          },
          child: Text(
            widget.initialItem != null ? widget.l10n.save : widget.l10n.add,
          ),
        ),
      ],
    );
  }

  Widget _buildStep1TextParams() {
    return AlertDialog(
      backgroundColor: LogbookColors.panel,
      title: Text(
        '${_titleController.text.trim()} – ${widget.l10n.typeText}',
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: LogbookFontSizes.textLarge,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _hintController,
            decoration: InputDecoration(
              labelText: widget.l10n.placeholderTextLabel,
              hintText: widget.l10n.placeholderTextHint,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => setState(() => _step = 0),
          child: Text(widget.l10n.back),
        ),
        FilledButton(
          onPressed: _finish,
          child: Text(
            widget.initialItem != null ? widget.l10n.save : widget.l10n.add,
          ),
        ),
      ],
    );
  }

  Widget _buildStep1ScaleParams() {
    return AlertDialog(
      backgroundColor: LogbookColors.panel,
      title: Text(
        '${_titleController.text.trim()} – ${widget.l10n.typeScale}',
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: LogbookFontSizes.textLarge,
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.l10n.scaleMinLabel,
                        style: TextStyle(
                          color: LogbookColors.muted,
                          fontSize: LogbookFontSizes.textSmall,
                        ),
                      ),
                      DropdownButton<int>(
                        value: _min,
                        isExpanded: true,
                        dropdownColor: LogbookColors.panel,
                        items: [
                          for (var i = 0; i <= 5; i++)
                            DropdownMenuItem(
                              value: i,
                              child: Text('$i'),
                            ),
                        ],
                        onChanged: (val) {
                          if (val != null) {
                            setState(() {
                              _min = val;
                              if (_max <= _min) {
                                _max = (_min + 1).clamp(0, 6);
                              }
                            });
                          }
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: LogbookGaps.medium),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.l10n.scaleMaxLabel,
                        style: TextStyle(
                          color: LogbookColors.muted,
                          fontSize: LogbookFontSizes.textSmall,
                        ),
                      ),
                      DropdownButton<int>(
                        value: _max,
                        isExpanded: true,
                        dropdownColor: LogbookColors.panel,
                        items: [
                          for (var i = _min + 1; i <= 6; i++)
                            DropdownMenuItem(
                              value: i,
                              child: Text('$i'),
                            ),
                        ],
                        onChanged: (val) {
                          if (val != null) {
                            setState(() => _max = val);
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: LogbookGaps.medium),
            Text(
              widget.l10n.interpretationLabel,
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textSmall,
              ),
            ),
            DropdownButton<String>(
              value: _interpretation,
              isExpanded: true,
              dropdownColor: LogbookColors.panel,
              items: [
                DropdownMenuItem(
                  value: 'positive',
                  child: Text(
                    widget.l10n.interpretationPositive,
                    style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                  ),
                ),
                DropdownMenuItem(
                  value: 'negative',
                  child: Text(
                    widget.l10n.interpretationNegative,
                    style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                  ),
                ),
                DropdownMenuItem(
                  value: 'neutral',
                  child: Text(
                    widget.l10n.interpretationNeutral,
                    style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                  ),
                ),
                DropdownMenuItem(
                  value: 'custom',
                  child: Text(
                    widget.l10n.interpretationCustom,
                    style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                  ),
                ),
              ],
              onChanged: (val) {
                if (val != null) {
                  setState(() => _interpretation = val);
                }
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => setState(() => _step = 0),
          child: Text(widget.l10n.back),
        ),
        FilledButton(
          onPressed: () {
            _initValuesStep();
            setState(() => _step = 2);
          },
          child: Text(widget.l10n.nextStep),
        ),
      ],
    );
  }

  Widget _buildStep2Values() {
    return AlertDialog(
      backgroundColor: LogbookColors.panel,
      title: Text(
        widget.l10n.scaleStepValuesTitle,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: LogbookFontSizes.textLarge,
        ),
      ),
      content: SizedBox(
        width: double.maxFinite,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.l10n.scaleStepValuesSubtitle,
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: LogbookFontSizes.textSmall,
                ),
              ),
              const SizedBox(height: LogbookGaps.medium),
              for (var v = _min; v <= _max; v++) ...[
                Row(
                  children: [
                    Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: LogItemConfig.resolveColor(
                          _valueColors[v] ?? 'default',
                        ),
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '$v',
                        style: TextStyle(
                          color: LogbookColors.ink,
                          fontWeight: FontWeight.w800,
                          fontSize: LogbookFontSizes.textSmall,
                        ),
                      ),
                    ),
                    const SizedBox(width: LogbookGaps.small),
                    Expanded(
                      child: TextField(
                        controller: _meaningControllers[v],
                        decoration: InputDecoration(
                          hintText: '$v: ${widget.l10n.substantiveMeaningHint}',
                          hintStyle: TextStyle(
                            color: LogbookColors.muted,
                            fontSize: LogbookFontSizes.textSmall,
                            fontStyle: FontStyle.italic,
                          ),
                          isDense: true,
                          filled: true,
                          fillColor: LogbookColors.ink.withValues(alpha: .3),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(LogbookRadii.medium),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    if (_interpretation == 'custom') ...[
                      const SizedBox(width: LogbookGaps.small),
                      InkWell(
                        borderRadius: BorderRadius.circular(LogbookRadii.pill),
                        onTap: () => _pickColorForValue(v),
                        child: Container(
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: LogbookColors.panelLight,
                              width: 2,
                            ),
                          ),
                          child: Container(
                            width: 22,
                            height: 22,
                            decoration: BoxDecoration(
                              color: LogItemConfig.resolveColor(
                                _valueColors[v] ?? 'default',
                              ),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: LogbookGaps.small),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => setState(() => _step = 1),
          child: Text(widget.l10n.back),
        ),
        FilledButton(
          onPressed: _finish,
          child: Text(widget.l10n.add),
        ),
      ],
    );
  }
}
